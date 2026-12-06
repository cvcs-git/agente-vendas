import argparse
import os
import time

import requests

URL_OLLAMA = "http://localhost:11434/api/chat"


def perguntar(modelo, prompt_sistema, pergunta, raciocinio=None, contexto=8192, amostragem=None):
    """amostragem: dicionário opcional com temperature, top_p, top_k, min_p e seed.
    Sem ele, vale temperatura 0, como em todas as rodadas até o v3."""
    corpo = {
        "model": modelo,
        "messages": [
            {"role": "system", "content": prompt_sistema},
            {"role": "user", "content": pergunta},
        ],
        "stream": False,
        "options": {"temperature": 0, "num_ctx": contexto},
    }
    if amostragem:
        corpo["options"].update(amostragem)
    if raciocinio:
        # gpt-oss aceita "low"/"medium"/"high"; Qwen3.5 e Gemma 4 aceitam true/false
        if raciocinio.lower() in ("true", "false"):
            corpo["think"] = raciocinio.lower() == "true"
        else:
            corpo["think"] = raciocinio

    inicio = time.time()
    # 30 min: em 05/12/2026 o gemma4 com raciocínio passou de 10 min por resposta
    # quando parte do modelo transbordou para a memória compartilhada da GPU
    resposta = requests.post(URL_OLLAMA, json=corpo, timeout=1800)
    resposta.raise_for_status()
    segundos = time.time() - inicio

    dados = resposta.json()
    if dados.get("done_reason") == "length":
        raise RuntimeError("resposta cortada: atingiu o limite de contexto (num_ctx)")

    return dados["message"]["content"].strip(), segundos


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Faz uma pergunta a um modelo local do Ollama")
    parser.add_argument("modelo", help="ex.: qwen2.5-coder:7b")
    parser.add_argument("prompt", help="arquivo do prompt de sistema, ex.: prompts/sistema_v3.md")
    parser.add_argument("saida", help="arquivo onde salvar a resposta, ex.: resultados/v3/qwen2.5-coder-7b/p05.sql")
    parser.add_argument("pergunta", help="a pergunta, entre aspas")
    parser.add_argument("--raciocinio", help="nível de raciocínio, ex.: medium (só para modelos com raciocínio)")
    args = parser.parse_args()

    with open(args.prompt, encoding="utf-8") as arquivo:
        prompt_sistema = arquivo.read()

    texto, segundos = perguntar(args.modelo, prompt_sistema, args.pergunta, args.raciocinio)

    os.makedirs(os.path.dirname(args.saida), exist_ok=True)
    with open(args.saida, "w", encoding="utf-8") as arquivo:
        arquivo.write(texto + "\n")

    print(texto)
    print(f"\n[{args.modelo} | {segundos:.1f} s | salvo em {args.saida}]")