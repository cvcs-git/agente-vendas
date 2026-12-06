"""Roda as perguntas do índice num modelo local do Ollama e salva as respostas brutas.
 
Uso:
    python rodar_lote.py <modelo> <versao> [--raciocinio medium] [--ids P01 V03 ...] [--refazer]
 
Exemplos:
    python rodar_lote.py qwen2.5-coder:7b v1
    python rodar_lote.py gpt-oss:20b v2 --raciocinio medium
    python rodar_lote.py qwen3.5:9b v3 --raciocinio true --temperatura 0.6 --top-p 0.95 --top-k 20 --min-p 0 --seed 1
 
As respostas vão para resultados/<versao>/<modelo>-ollama/<id>.sql (ou .txt para
SEM DADOS e ESCLARECER), sem nenhuma alteração no texto devolvido pelo modelo.
Perguntas que já têm resposta salva são puladas, a menos que se use --refazer;
assim, se o lote for interrompido, basta rodar o mesmo comando de novo.
Os tempos e eventuais erros ficam em _tempos.csv, na mesma pasta.

Sem --temperatura, vale temperatura 0 (todas as rodadas até o v3). Com --temperatura e
--seed, a pasta ganha os sufixos -t<temperatura> e -s<semente>, e os parâmetros de
amostragem, com a versão do Ollama, ficam registrados em _config.json.
"""
import argparse
import csv
import json
import os
from datetime import datetime

import requests
 
from perguntar import perguntar
 
INDICE = "perguntas_avaliacao.csv"
CONTEXTO = 8192  # mesmo valor usado no perguntar.py
 
 
def ler_perguntas(ids=None):
    with open(INDICE, encoding="utf-8-sig", newline="") as arquivo:
        linhas = list(csv.DictReader(arquivo, delimiter=";"))
    if ids:
        procurados = {i.upper() for i in ids}
        linhas = [l for l in linhas if l["id"].upper() in procurados]
    return [(l["id"], l["pergunta"]) for l in linhas]
 
 
def extensao(texto):
    inicio = texto.lstrip().upper()
    if inicio.startswith("SEM DADOS") or inicio.startswith("ESCLARECER"):
        return ".txt"
    return ".sql"
 
 
def ja_respondida(pasta, id_pergunta):
    base = os.path.join(pasta, id_pergunta.lower())
    return os.path.exists(base + ".sql") or os.path.exists(base + ".txt")
 
 
def versao_ollama():
    try:
        return requests.get("http://localhost:11434/api/version", timeout=10).json().get("version", "")
    except Exception:
        return ""


def registrar_config(pasta, args, amostragem):
    """Grava em _config.json os parâmetros de cada execução (uma entrada por vez que o lote roda)."""
    arquivo = os.path.join(pasta, "_config.json")
    execucoes = []
    if os.path.exists(arquivo):
        with open(arquivo, encoding="utf-8") as f:
            execucoes = json.load(f)
    execucoes.append({
        "data": datetime.now().strftime("%d/%m/%Y %H:%M"),
        "modelo": args.modelo,
        "versao_prompt": args.versao,
        "raciocinio": args.raciocinio or "",
        "num_ctx": CONTEXTO,
        "amostragem": amostragem or {"temperature": 0},
        "versao_ollama": versao_ollama(),
    })
    with open(arquivo, "w", encoding="utf-8", newline="\n") as f:
        json.dump(execucoes, f, ensure_ascii=False, indent=2)


def main():
    parser = argparse.ArgumentParser(description="Roda as perguntas do índice num modelo do Ollama")
    parser.add_argument("modelo", help="ex.: qwen2.5-coder:7b")
    parser.add_argument("versao", help="versão do prompt, ex.: v1")
    parser.add_argument("--raciocinio", help="ex.: medium (só para gpt-oss)")
    parser.add_argument("--ids", nargs="+", help="rodar só estas perguntas, ex.: P01 V03")
    parser.add_argument("--refazer", action="store_true", help="refaz perguntas já respondidas")
    parser.add_argument("--temperatura", type=float, help="ex.: 0.6 (sem esta opção, vale 0)")
    parser.add_argument("--top-p", type=float, help="ex.: 0.95")
    parser.add_argument("--top-k", type=int, help="ex.: 20")
    parser.add_argument("--min-p", type=float, help="ex.: 0")
    parser.add_argument("--seed", type=int, help="semente do sorteio, ex.: 1")
    args = parser.parse_args()
 
    arquivo_prompt = os.path.join("prompts", f"sistema_{args.versao}.md")
    with open(arquivo_prompt, encoding="utf-8") as arquivo:
        prompt_sistema = arquivo.read()
 
    # raciocínio true/false ganha sufixo na pasta, para as duas condições não se misturarem
    sufixo = {"true": "-raciocinio", "false": "-sem-raciocinio"}.get((args.raciocinio or "").lower(), "")
    amostragem = {chave: valor for chave, valor in [
        ("temperature", args.temperatura), ("top_p", args.top_p), ("top_k", args.top_k),
        ("min_p", args.min_p), ("seed", args.seed)] if valor is not None}
    if args.temperatura is not None:
        sufixo += f"-t{args.temperatura:g}"
    if args.seed is not None:
        sufixo += f"-s{args.seed}"
    pasta = os.path.join("resultados", args.versao, args.modelo.replace(":", "-") + "-ollama" + sufixo)
    os.makedirs(pasta, exist_ok=True)
    arquivo_tempos = os.path.join(pasta, "_tempos.csv")
    novo_log = not os.path.exists(arquivo_tempos)
 
    registrar_config(pasta, args, amostragem)

    perguntas = ler_perguntas(args.ids)
    print(f"{len(perguntas)} perguntas | modelo {args.modelo} | prompt {arquivo_prompt} | saída {pasta}")
 
    with open(arquivo_tempos, "a", encoding="utf-8", newline="") as log:
        escritor = csv.writer(log, delimiter=";")
        if novo_log:
            escritor.writerow(["data", "modelo", "versao", "raciocinio", "num_ctx", "id", "segundos", "arquivo", "erro"])
 
        for n, (id_pergunta, pergunta) in enumerate(perguntas, start=1):
            if ja_respondida(pasta, id_pergunta) and not args.refazer:
                print(f"[{n}/{len(perguntas)}] {id_pergunta}: já respondida, pulando")
                continue
 
            data = datetime.now().strftime("%d/%m/%Y %H:%M")
            try:
                texto, segundos = perguntar(args.modelo, prompt_sistema, pergunta, args.raciocinio, CONTEXTO,
                                            amostragem or None)
            except Exception as erro:  # registra e segue para a próxima pergunta
                print(f"[{n}/{len(perguntas)}] {id_pergunta}: ERRO {erro}")
                escritor.writerow([data, args.modelo, args.versao, args.raciocinio or "", CONTEXTO,
                                   id_pergunta, "", "", str(erro)])
                log.flush()
                continue
 
            saida = os.path.join(pasta, id_pergunta.lower() + extensao(texto))
            with open(saida, "w", encoding="utf-8") as arquivo:
                arquivo.write(texto + "\n")
 
            escritor.writerow([data, args.modelo, args.versao, args.raciocinio or "", CONTEXTO,
                               id_pergunta, f"{segundos:.1f}", saida, ""])
            log.flush()
            print(f"[{n}/{len(perguntas)}] {id_pergunta}: {segundos:.1f} s -> {saida}")
 
 
if __name__ == "__main__":
    main()