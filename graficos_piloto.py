"""Gráficos do estudo piloto.

Gera duas figuras em docs/figuras/:
  1. piloto_versoes_prompt.png: acertos por modelo nas versões do prompt
     (v1, v2, v2-views, v3, todas com temperatura 0). Números da tabela da
     seção 6 do docs/avaliacao.md.
  2. piloto_temperatura.png: temperatura 0 contra a temperatura recomendada
     pelo fabricante (três sementes), nos modelos com raciocínio. Calculado
     a partir de resultados/teste_manual_v3.csv.

Uso:
    python graficos_piloto.py
"""
from pathlib import Path

import matplotlib.pyplot as plt
from matplotlib.lines import Line2D

SAIDA = Path("docs/figuras")
CSV_V3 = Path("resultados/teste_manual_v3.csv")

# Paleta categórica validada (ordem fixa) e tintas de texto
CORES = ["#257de0", "#f47230", "#00b894", "#f2a600"]
MARCADORES = ["o", "s", "D", "^"]
TEXTO, TEXTO_2, GRADE = "#191919", "#666666", "#e6e6e6"

plt.rcParams.update({
    "font.size": 10, "axes.edgecolor": GRADE, "axes.labelcolor": TEXTO_2,
    "xtick.color": TEXTO_2, "ytick.color": TEXTO, "axes.titlecolor": TEXTO,
    "axes.titlesize": 11, "axes.titleweight": "bold",
})

# Seção 6 do docs/avaliacao.md: (desenv. v1, v2, v2-views, v3, valid. v1, v2, v2-views, v3)
# None = não rodado
HISTORICO = {
    "gemini-3.8-flash (nuvem)": (28, 28, 28, None, 8, 9, 9, None),
    "gpt-oss:20b (Groq)": (16, 20, 22, None, 3, 6, 7, None),
    "gpt-oss:20b": (16, 22, 24, 25, 5, 6, 7, 9),
    "gemma4:12b, raciocínio": (19, 22, 23, 23, 5, 5, 6, 9),
    "gemma4:12b, sem raciocínio": (18, 18, 19, 20, 4, 4, 5, 5),
    "qwen3.5:9b, raciocínio": (14, 17, 17, 17, 4, 3, 4, 7),
    "qwen3.5:9b, sem raciocínio": (9, 15, 16, 16, 2, 4, 5, 7),
    "qwen2.5-coder:7b": (12, 14, 14, 15, 4, 3, 4, 7),
}
VERSOES = ["v1", "v2", "v2-views", "v3"]

# Rótulos do CSV do v3 para a figura de temperatura
CONDICOES = [
    ("gpt-oss:20b (raciocínio medium)", "gpt-oss:20b (ollama)",
     "gpt-oss:20b (ollama, temperatura 1, semente {})", "temperatura 1"),
    ("gemma4:12b (raciocínio)", "gemma4:12b (ollama, raciocínio)",
     "gemma4:12b (ollama, raciocínio, temperatura 1, semente {})", "temperatura 1"),
    ("qwen3.5:9b (raciocínio)", "qwen3.5:9b (ollama, raciocínio)",
     "qwen3.5:9b (ollama, raciocínio, temperatura 0.6, semente {})", "temperatura 0,6"),
]


def limpar(ax, maximo):
    ax.set_xlim(-0.5, maximo + 0.5)
    ax.grid(axis="x", color=GRADE, linewidth=0.8)
    ax.set_axisbelow(True)
    for lado in ("top", "right", "left"):
        ax.spines[lado].set_visible(False)
    ax.tick_params(axis="y", length=0)


def figura_versoes():
    nomes = list(HISTORICO)
    fig, eixos = plt.subplots(1, 2, figsize=(11, 4.8), sharey=True,
                              gridspec_kw={"width_ratios": [3, 1.4]})
    for painel, (ax, maximo, titulo) in enumerate(zip(
            eixos, (30, 10), ("Desenvolvimento (30 perguntas)", "Validação (10 perguntas)"))):
        for linha, nome in enumerate(nomes):
            y = len(nomes) - 1 - linha
            valores = HISTORICO[nome][painel * 4:(painel + 1) * 4]
            existentes = [v for v in valores if v is not None]
            ax.plot([min(existentes), max(existentes)], [y, y], color=GRADE, lw=2, zorder=1)
            for i, v in enumerate(valores):
                if v is None:
                    continue
                desvio = (i - 1.5) * 0.12  # separa pontos coincidentes
                ax.scatter(v, y + desvio, s=46, marker=MARCADORES[i], color=CORES[i],
                           edgecolor="white", linewidth=1, zorder=3)
            v3 = valores[3]
            if v3 is not None:
                ax.text(maximo + 0.4, y, f"{v3}", va="center", ha="left",
                        color=TEXTO, fontsize=9, fontweight="bold")
        limpar(ax, maximo)
        ax.set_title(titulo, loc="left")
        ax.set_xlabel("acertos")
    eixos[0].set_yticks(range(len(nomes)))
    eixos[0].set_yticklabels(list(reversed(nomes)))
    legenda = [Line2D([], [], marker=MARCADORES[i], color=CORES[i], linestyle="",
                      markersize=7, label=v) for i, v in enumerate(VERSOES)]
    fig.legend(handles=legenda, loc="upper right", ncol=4, frameon=False,
               bbox_to_anchor=(0.99, 1.0), title="versão do prompt (temperatura 0)",
               title_fontsize=9)
    fig.suptitle("Acertos por modelo e versão do prompt", x=0.01, ha="left",
                 fontsize=13, fontweight="bold", color=TEXTO)
    fig.text(0.01, 0.005, "Número à direita: v3. Gemini e Groq não rodaram o v3. "
             "O v2 tem a P16 contaminada no desenvolvimento.", fontsize=8, color=TEXTO_2)
    fig.tight_layout(rect=(0, 0.03, 1, 0.9))
    fig.savefig(SAIDA / "piloto_versoes_prompt.png", dpi=160)
    plt.close(fig)


def ler_v3():
    """Retorna {rótulo: {"P": acertos, "V": acertos, "cortadas": n}}."""
    tabela = {}
    linhas = CSV_V3.read_text(encoding="utf-8").splitlines()[1:]
    for linha in linhas:
        campos = linha.split(";", 6)  # a observação pode conter ';'
        modelo, pergunta, correto, obs = campos[1], campos[3], campos[5], campos[6]
        item = tabela.setdefault(modelo, {"P": 0, "V": 0, "cortadas": 0})
        item[pergunta[0]] += correto == "sim"
        item["cortadas"] += "cortada" in obs.lower()
    return tabela


def figura_temperatura():
    tabela = ler_v3()
    paineis = [("P", 30, "Desenvolvimento (30)"), ("V", 10, "Validação (10)"),
               ("cortadas", 12, "Respostas cortadas (de 40)")]
    fig, eixos = plt.subplots(1, 3, figsize=(11, 3.6), sharey=True,
                              gridspec_kw={"width_ratios": [3, 1.4, 1.6]})
    for ax, (chave, maximo, titulo) in zip(eixos, paineis):
        for linha, (nome, rot0, rot_sem, _) in enumerate(CONDICOES):
            y = len(CONDICOES) - 1 - linha
            v0 = tabela[rot0][chave]
            sementes = [tabela[rot_sem.format(s)][chave] for s in (1, 2, 3)]
            media = sum(sementes) / 3
            ax.plot([min([v0, *sementes]), max([v0, *sementes])], [y, y],
                    color=GRADE, lw=2, zorder=1)
            ax.scatter(v0, y + 0.18, s=60, marker="o", facecolor="white",
                       edgecolor=CORES[0], linewidth=2, zorder=3)
            for j, v in enumerate(sementes):
                ax.scatter(v, y - 0.18 + (j - 1) * 0.07, s=22, marker="s",
                           color=CORES[1], alpha=0.55, linewidth=0, zorder=2)
            ax.scatter(media, y - 0.18, s=90, marker="D", color=CORES[1],
                       edgecolor="white", linewidth=1.2, zorder=4)
            ax.text(maximo + 0.4, y + 0.18, f"{v0}", va="center", fontsize=9, color=TEXTO_2)
            ax.text(maximo + 0.4, y - 0.18, f"{media:.1f}".replace(".", ","), va="center",
                    fontsize=9, color=TEXTO, fontweight="bold")
        limpar(ax, maximo)
        ax.set_title(titulo, loc="left")
    eixos[0].set_yticks(range(len(CONDICOES)))
    eixos[0].set_yticklabels([c[0] for c in reversed(CONDICOES)])
    eixos[0].set_ylim(-0.6, len(CONDICOES) - 0.4)
    legenda = [
        Line2D([], [], marker="o", markerfacecolor="white", markeredgecolor=CORES[0],
               markeredgewidth=2, linestyle="", markersize=8, label="temperatura 0 (1 rodada)"),
        Line2D([], [], marker="s", color=CORES[1], alpha=0.55, linestyle="", markersize=5,
               label="temperatura do fabricante, cada semente"),
        Line2D([], [], marker="D", color=CORES[1], linestyle="", markersize=8,
               label="temperatura do fabricante, média de 3 sementes"),
    ]
    fig.legend(handles=legenda, loc="upper left", ncol=3, frameon=False,
               bbox_to_anchor=(0.0, 0.93), fontsize=9)
    fig.suptitle("Prompt v3: temperatura 0 x temperatura do fabricante", x=0.01,
                 ha="left", fontsize=13, fontweight="bold", color=TEXTO)
    fig.text(0.01, 0.01, "Fabricante: gpt-oss e gemma4 com temperatura 1; qwen3.5 com 0,6. "
             "Números à direita: temperatura 0 (cinza) e média (preto).",
             fontsize=8, color=TEXTO_2)
    fig.tight_layout(rect=(0, 0.04, 1, 0.84))
    fig.savefig(SAIDA / "piloto_temperatura.png", dpi=160)
    plt.close(fig)


if __name__ == "__main__":
    SAIDA.mkdir(parents=True, exist_ok=True)
    figura_versoes()
    figura_temperatura()
    print(f"Figuras salvas em {SAIDA}/")
