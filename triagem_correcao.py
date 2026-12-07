"""Triagem das respostas de uma rodada, antes da correção manual.

Executa cada resposta salva na base (somente leitura), compara o resultado
com o do SQL de referência e classifica cada pergunta. A triagem não decide
o acerto: ela separa o que bate com o gabarito do que precisa ser lido.
A decisão final segue as regras de docs/avaliacao.md e vai para o CSV de
correção (resultados/teste_manual_vN.csv).

Uso:
    python triagem_correcao.py v3/gemma4-12b-ollama-raciocinio-t1-s1 [outras pastas]

Situações:
    BATE_TOTAL      todas as colunas do gabarito aparecem na resposta
    BATE_1A_LINHA   só a primeira linha bate (conferir se a pergunta pede ranking)
    DIFERE          o resultado não bate com o gabarito
    SQL_ERRO        a consulta não executa
    TEXTO           resposta SEM DADOS ou ESCLARECER (comparar com o esperado)
    SQL_SEM_GABARITO consulta para pergunta cujo gabarito é um comportamento
    CORTADA         resposta cortada por limite de contexto (regra 9)
    VAZIA           arquivo de resposta sem conteúdo
    SEM_ARQUIVO     sem resposta e sem registro de corte (conferir o _tempos.csv)
"""

import csv
import re
import sqlite3
import sys
from collections import Counter
from pathlib import Path

BANCO = "data/vendas_sintetico.db"
INDICE = "perguntas_avaliacao.csv"
TOLERANCIA = 0.11  # regra 2: arredondamento


def executar(sql):
    conexao = sqlite3.connect(f"file:{BANCO}?mode=ro", uri=True)
    try:
        cursor = conexao.execute(sql)
        colunas = [c[0] for c in cursor.description] if cursor.description else []
        return colunas, cursor.fetchall(), None
    except Exception as erro:
        return None, None, str(erro)
    finally:
        conexao.close()


def tirar_markdown(texto):
    """Regra 8: remove ```sql e ``` e informa se havia marcação."""
    tinha = "```" in texto
    texto = re.sub(r"```[a-zA-Z]*", "", texto).replace("```", "")
    return texto.strip(), tinha


def normalizar(valor):
    if valor is None:
        return None
    if isinstance(valor, (int, float)):
        return round(float(valor), 1)
    texto = str(valor).strip().upper()
    try:
        return round(float(texto.replace(",", ".")), 1)
    except ValueError:
        return texto


def iguais(a, b):
    if isinstance(a, float) and isinstance(b, float):
        return abs(a - b) <= TOLERANCIA
    return a == b


def coluna(linhas, i):
    return [normalizar(linha[i]) for linha in linhas]


def contem_colunas(gabarito, resposta):
    """Regras 2 e 3: cada coluna do gabarito precisa existir na resposta,
    na mesma ordem ou com os mesmos valores em outra ordem."""
    g_colunas, g_linhas = gabarito
    r_colunas, r_linhas = resposta
    if len(g_linhas) != len(r_linhas):
        return False
    for i in range(len(g_colunas)):
        esperado = coluna(g_linhas, i)
        achou = False
        for j in range(len(r_colunas)):
            obtido = coluna(r_linhas, j)
            if all(iguais(a, b) for a, b in zip(esperado, obtido)):
                achou = True
                break
            if sorted(map(str, esperado)) == sorted(map(str, obtido)):
                achou = True
                break
        if not achou:
            return False
    return True


def primeira_linha_bate(gabarito, resposta):
    g_linhas, r_linhas = gabarito[1], resposta[1]
    if not g_linhas or not r_linhas:
        return False
    obtidos = [normalizar(v) for v in r_linhas[0]]
    return all(any(iguais(normalizar(g), o) for o in obtidos) for g in g_linhas[0])


def cortadas(pasta):
    """Vale o último registro de cada pergunta no _tempos.csv."""
    arquivo = pasta / "_tempos.csv"
    if not arquivo.exists():
        return set()
    ultimo = {}
    with open(arquivo, encoding="utf-8") as f:
        for linha in csv.DictReader(f, delimiter=";"):
            ultimo[linha["id"]] = linha["erro"] or ""
    return {i for i, erro in ultimo.items() if "limite de contexto" in erro}


def triar(pasta, indice):
    cortes = cortadas(pasta)
    resultado = []
    for pid, info in indice.items():
        base = pasta / pid.lower()
        arquivo = next((base.with_suffix(s) for s in (".sql", ".txt") if base.with_suffix(s).exists()), None)
        item = {"id": pid, "info": info}
        if arquivo is None:
            item["situacao"] = "CORTADA" if pid in cortes else "SEM_ARQUIVO"
            resultado.append(item)
            continue
        texto, item["markdown"] = tirar_markdown(arquivo.read_text(encoding="utf-8"))
        if not texto.strip():
            item["situacao"] = "VAZIA"
            resultado.append(item)
            continue
        inicio = texto.lstrip().upper()
        if inicio.startswith("SEM DADOS") or inicio.startswith("ESCLARECER"):
            item["situacao"] = "TEXTO"
            item["texto"] = texto[:200].replace("\n", " ")
            resultado.append(item)
            continue
        colunas, linhas, erro = executar(texto)
        if erro:
            item["situacao"], item["erro"] = "SQL_ERRO", erro
            resultado.append(item)
            continue
        item["resposta"] = (colunas, linhas)
        gabarito_sql = info["arquivo_sql"].strip()
        if not gabarito_sql:
            item["situacao"] = "SQL_SEM_GABARITO"
        else:
            g_colunas, g_linhas, _ = executar(Path(gabarito_sql).read_text(encoding="utf-8"))
            item["gabarito"] = (g_colunas, g_linhas)
            if contem_colunas(item["gabarito"], item["resposta"]):
                item["situacao"] = "BATE_TOTAL"
            elif primeira_linha_bate(item["gabarito"], item["resposta"]):
                item["situacao"] = "BATE_1A_LINHA"
            else:
                item["situacao"] = "DIFERE"
        resultado.append(item)
    return resultado


def mostrar(nome, resultado):
    print(f"\n=== {nome}: {dict(Counter(i['situacao'] for i in resultado))}")
    for item in resultado:
        if item["situacao"] in ("BATE_TOTAL", "CORTADA"):
            continue
        info = item["info"]
        md = " [markdown]" if item.get("markdown") else ""
        print(f"\n{item['id']} [{item['situacao']}]{md} {info['pergunta']}")
        print(f"   esperado: {info['gabarito'][:100]} | aceita: {info['acerto'][:100]}")
        if "texto" in item:
            print(f"   resposta: {item['texto']}")
        if "erro" in item:
            print(f"   erro: {item['erro'][:150]}")
        if "resposta" in item:
            colunas, linhas = item["resposta"]
            print(f"   resposta: {colunas} {linhas[:4]} ({len(linhas)} linhas)")
        if "gabarito" in item:
            colunas, linhas = item["gabarito"]
            print(f"   gabarito: {colunas} {linhas[:4]} ({len(linhas)} linhas)")


def main():
    with open(INDICE, encoding="utf-8-sig") as f:
        indice = {linha["id"]: linha for linha in csv.DictReader(f, delimiter=";")}
    for nome in sys.argv[1:]:
        mostrar(nome, triar(Path("resultados") / nome, indice))


if __name__ == "__main__":
    main()
