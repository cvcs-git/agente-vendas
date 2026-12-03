"""Reexecuta nas views atuais o SQL salvo das rodadas do v2.

Compara cada resposta executada no banco do piloto (commit eca1531,
tag piloto-v1-v2) com a mesma resposta executada no banco atual e
lista só as que mudaram de resultado, ao lado do resultado do gabarito.
Nenhum modelo é chamado: o SQL é o mesmo que os modelos escreveram.
"""
import csv
import glob
import os
import re
import sqlite3
import subprocess
import tempfile

BANCO_ATUAL = "data/vendas_sintetico.db"
COMMIT_PILOTO = "eca1531"
PERGUNTAS = "perguntas_avaliacao.csv"


def banco_do_piloto():
    """Extrai do git o banco como estava no piloto e grava num arquivo temporário."""
    conteudo = subprocess.run(
        ["git", "show", f"{COMMIT_PILOTO}:{BANCO_ATUAL}"],
        capture_output=True, check=True).stdout
    temporario = tempfile.NamedTemporaryFile(suffix=".db", delete=False)
    temporario.write(conteudo)
    temporario.close()
    return temporario.name


def executar(banco, sql):
    sql = re.sub(r"```[a-zA-Z]*", "", sql)   # regra 8: tira a marcação markdown
    conexao = sqlite3.connect(f"file:{banco}?mode=ro", uri=True)
    try:
        return conexao.execute(sql).fetchall()
    except Exception as erro:
        return f"ERRO: {erro}"
    finally:
        conexao.close()


def gabaritos():
    with open(PERGUNTAS, encoding="utf-8-sig") as arquivo:
        return {linha["id"].lower(): linha["arquivo_sql"]
                for linha in csv.DictReader(arquivo, delimiter=";")}


def resumo(resultado, limite=5):
    if isinstance(resultado, str):
        return resultado
    if not resultado:
        return "(vazio)"
    texto = "; ".join(str(linha) for linha in resultado[:limite])
    return texto + (f" ... ({len(resultado)} linhas)" if len(resultado) > limite else "")


if __name__ == "__main__":
    banco_antigo = banco_do_piloto()
    arquivos_gabarito = gabaritos()
    mudaram = 0
    for caminho in sorted(glob.glob("resultados/v2/*/*.sql")):
        with open(caminho, encoding="utf-8") as arquivo:
            sql = arquivo.read()
        antes = executar(banco_antigo, sql)
        depois = executar(BANCO_ATUAL, sql)
        if antes == depois:
            continue
        mudaram += 1
        pergunta = os.path.splitext(os.path.basename(caminho))[0]
        arquivo_gabarito = arquivos_gabarito.get(pergunta)
        if arquivo_gabarito:
            with open(arquivo_gabarito, encoding="utf-8") as arquivo:
                gabarito = executar(BANCO_ATUAL, arquivo.read())
        else:
            gabarito = "sem SQL de gabarito (ver coluna gabarito do CSV)"
        print(f"\n{caminho}")
        print(f"  antes:    {resumo(antes)}")
        print(f"  depois:   {resumo(depois)}")
        print(f"  gabarito: {resumo(gabarito)}")
    os.remove(banco_antigo)
    print(f"\n{mudaram} respostas mudaram de resultado.")