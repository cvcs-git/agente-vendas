"""Gráficos do estudo piloto.

Gera duas figuras em docs/figuras/, na identidade visual do projeto
(fundo bege, Space Grotesk e Inter, logotipos dos modelos):
  1. piloto_versoes_prompt.png: acertos por modelo nas versões do prompt
     (v1, v2, v2-views, v3, todas com temperatura 0), nos seis modelos locais.
     Números da tabela da seção 6 do docs/avaliacao.md.
  2. piloto_temperatura.png: temperatura 0 contra a temperatura recomendada
     pelo fabricante (três seeds), nos modelos com raciocínio. Calculado
     a partir de resultados/teste_manual_v3.csv.

A figura docs/figuras/fluxo_como_funciona.png é estática e não é gerada aqui.
Fontes e logotipos ficam em docs/figuras/assets/.

Uso:
    python graficos_piloto.py
"""
from pathlib import Path
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib import font_manager as fm
from matplotlib.lines import Line2D
from matplotlib.offsetbox import OffsetImage, AnnotationBbox
from matplotlib.transforms import blended_transform_factory
from PIL import Image
import numpy as np

SAIDA = Path("docs/figuras")
ASSETS = SAIDA / "assets"
CSV_V3 = Path("resultados/teste_manual_v3.csv")
for arq in sorted((ASSETS / "fontes").glob("*.*tf")):
    fm.fontManager.addfont(str(arq))

BEGE, PRETO, CINZA, LINHA = "#F7F6F2", "#000000", "#5C5A55", "#D8D5CC"
AMARELO, VERDE = "#FFB800", "#267D39"
plt.rcParams.update({"font.family": "Inter", "font.size": 11, "text.color": PRETO,
                     "xtick.color": CINZA, "axes.labelcolor": CINZA})
LOGOS = {k: np.asarray(Image.open(ASSETS / "logos" / f"{k}.png").convert("RGBA").resize((96, 96), Image.LANCZOS))
         for k in ("gpt", "gemma", "qwen")}
ZOOM = {"gpt": 0.19, "gemma": 0.245, "qwen": 0.19}  # o logotipo do Gemma, de traço fino, um pouco maior


def nomes_com_logo(fig, ax, linhas, x_logo, x_nome):
    tr = blended_transform_factory(fig.transFigure, ax.transData)
    for i, (nome, fam) in enumerate(linhas):
        y = len(linhas) - 1 - i
        fig.add_artist(AnnotationBbox(OffsetImage(LOGOS[fam], zoom=ZOOM[fam]), (x_logo, y), xycoords=tr, frameon=False))
        fig.text(x_nome, y, nome, transform=tr, va="center", ha="left", fontsize=12, fontweight="medium")


def figura_versoes():
    # (nome, família do logo, desenv v1..v3, valid v1..v3); None = não rodado
    DADOS = [
        ("gpt-oss:20b", "gpt", (16, 22, 24, 25), (5, 6, 7, 9)),
        ("gemma4:12b, com raciocínio", "gemma", (19, 22, 23, 23), (5, 5, 6, 9)),
        ("gemma4:12b, sem raciocínio", "gemma", (18, 18, 19, 20), (4, 4, 5, 5)),
        ("qwen3.5:9b, com raciocínio", "qwen", (14, 17, 17, 17), (4, 3, 4, 7)),
        ("qwen3.5:9b, sem raciocínio", "qwen", (9, 15, 16, 16), (2, 4, 5, 7)),
        ("qwen2.5-coder:7b", "qwen", (12, 14, 14, 15), (4, 3, 4, 7)),
    ]
    VERSOES = ["v1", "v2", "v2-views", "v3"]
    ESTILO = [  # marcador, preenchimento, borda
        ("o", BEGE, CINZA), ("s", AMARELO, PRETO), ("D", VERDE, VERDE), ("o", PRETO, PRETO)]

    fig = plt.figure(figsize=(12, 6.2), dpi=160, facecolor=BEGE)
    eixos = [fig.add_axes([0.33, 0.16, 0.42, 0.63]), fig.add_axes([0.79, 0.16, 0.17, 0.63])]
    n = len(DADOS)
    for p, (ax, maximo, titulo) in enumerate(zip(eixos, (30, 10), ("Desenvolvimento (30 perguntas)", "Validação (10 perguntas)"))):
        ax.set_facecolor(BEGE)
        for i, (nome, fam, dev, val) in enumerate(DADOS):
            y = n - 1 - i
            valores = dev if p == 0 else val
            for k, v in enumerate(valores):
                if v is None: continue
                m, fc, ec = ESTILO[k]
                ax.scatter(v, y + (k - 1.5) * 0.13, s=58, marker=m, facecolor=fc, edgecolor=ec, linewidth=1.4, zorder=3)
            v3 = valores[3]
            ax.text(maximo + 0.06 * maximo, y, "–" if v3 is None else str(v3), va="center", ha="left",
                    fontsize=11.5, fontweight="semibold", color=PRETO if v3 is not None else CINZA)
        ax.set_xlim(-0.03 * maximo, maximo * 1.03); ax.set_ylim(-0.7, n - 0.3)
        ax.set_yticks([]); ax.grid(axis="x", color=LINHA, linewidth=0.8); ax.set_axisbelow(True)
        for lado in ("top", "right", "left"): ax.spines[lado].set_visible(False)
        ax.spines["bottom"].set_color(PRETO); ax.spines["bottom"].set_linewidth(0.8)
        ax.set_title(titulo, loc="left", fontsize=12, fontweight="medium", pad=10)
        ax.set_xlabel("acertos", fontsize=10)
    nomes_com_logo(fig, eixos[0], [(d[0], d[1]) for d in DADOS], 0.045, 0.068)
    # cabeçalho
    fig.text(0.03, 0.955, "Acertos por modelo e versão do prompt", fontsize=21, family="Space Grotesk", fontweight="medium", va="top")
    fig.text(0.03, 0.885, "Temperatura 0, uma rodada por versão. Número à direita: v3.", fontsize=11, color=CINZA, va="top")
    legenda = [Line2D([], [], marker=ESTILO[k][0], markerfacecolor=ESTILO[k][1], markeredgecolor=ESTILO[k][2],
                      markeredgewidth=1.4, linestyle="", markersize=8, label=v) for k, v in enumerate(VERSOES)]
    fig.legend(handles=legenda, loc="upper right", ncol=4, frameon=False, bbox_to_anchor=(0.97, 0.965), fontsize=11,
               handletextpad=0.3, columnspacing=1.2)
    fig.add_artist(Line2D([0.03, 0.97], [0.845, 0.845], transform=fig.transFigure, color=PRETO, linewidth=0.8))
    fig.text(0.03, 0.02, "O v2 tem a pergunta P16 contaminada no desenvolvimento. Base sintética.",
             fontsize=9.5, color=CINZA)
    fig.savefig(SAIDA / "piloto_versoes_prompt.png", dpi=160, facecolor=BEGE)
    plt.close(fig)


def figura_temperatura():
    # lê as correções do v3 (a observação pode conter ';')
    tab = {}
    for l in CSV_V3.read_text(encoding="utf-8").splitlines()[1:]:
        c = l.split(";", 6)
        it = tab.setdefault(c[1], {"P": 0, "V": 0, "cortadas": 0})
        it[c[3][0]] += c[5] == "sim"; it["cortadas"] += "cortada" in c[6].lower()

    COND = [("gpt-oss:20b, raciocínio medium", "gpt", "gpt-oss:20b (ollama)", "gpt-oss:20b (ollama, temperatura 1, semente {})"),
            ("gemma4:12b, com raciocínio", "gemma", "gemma4:12b (ollama, raciocínio)", "gemma4:12b (ollama, raciocínio, temperatura 1, semente {})"),
            ("qwen3.5:9b, com raciocínio", "qwen", "qwen3.5:9b (ollama, raciocínio)", "qwen3.5:9b (ollama, raciocínio, temperatura 0.6, semente {})")]

    fig = plt.figure(figsize=(13.5, 4.9), dpi=160, facecolor=BEGE)
    eixos = [fig.add_axes([0.285, 0.15, 0.235, 0.56]), fig.add_axes([0.565, 0.15, 0.10, 0.56]), fig.add_axes([0.705, 0.15, 0.095, 0.56])]
    PAINEIS = [("P", 30, "Desenvolvimento (30)"), ("V", 10, "Validação (10)"), ("cortadas", 12, "Respostas cortadas (40)")]
    n = len(COND)
    for ax, (chave, maximo, titulo) in zip(eixos, PAINEIS):
        ax.set_facecolor(BEGE)
        for i, (nome, fam, r0, rs) in enumerate(COND):
            y = n - 1 - i
            v0 = tab[r0][chave]; sem = [tab[rs.format(s)][chave] for s in (1, 2, 3)]; media = sum(sem) / 3
            ax.scatter(v0, y + 0.16, s=62, marker="o", facecolor=BEGE, edgecolor=CINZA, linewidth=1.5, zorder=3)
            for j, v in enumerate(sem):
                ax.scatter(v, y - 0.16 + (j - 1) * 0.07, s=26, marker="s", facecolor=AMARELO, edgecolor=PRETO, linewidth=0.8, zorder=2)
            ax.scatter(media, y - 0.16, s=70, marker="o", facecolor=PRETO, edgecolor=PRETO, zorder=4)
            dx = 0.07 * maximo
            ax.text(maximo + dx, y + 0.16, f"{v0}", va="center", fontsize=10.5, color=CINZA)
            ax.text(maximo + dx, y - 0.16, f"{media:.1f}".replace(".", ","), va="center", fontsize=10.5, fontweight="semibold")
        ax.set_xlim(-0.04 * maximo, maximo * 1.04); ax.set_ylim(-0.6, n - 0.4)
        ax.set_yticks([]); ax.grid(axis="x", color=LINHA, linewidth=0.8); ax.set_axisbelow(True)
        for lado in ("top", "right", "left"): ax.spines[lado].set_visible(False)
        ax.spines["bottom"].set_color(PRETO); ax.spines["bottom"].set_linewidth(0.8)
        ax.set_title(titulo, loc="left", fontsize=12, fontweight="medium", pad=10)
    nomes_com_logo(fig, eixos[0], [(c[0], c[1]) for c in COND], 0.04, 0.06)
    fig.text(0.03, 0.95, "Temperatura 0 x temperatura do fabricante", fontsize=21, family="Space Grotesk", fontweight="medium", va="top")
    fig.text(0.03, 0.865, "Prompt v3. Fabricante: temperatura 1 no gpt-oss e no gemma4, 0,6 no qwen3.5, com três seeds.",
             fontsize=11, color=CINZA, va="top")
    fig.add_artist(Line2D([0.03, 0.97], [0.815, 0.815], transform=fig.transFigure, color=PRETO, linewidth=0.8))
    legenda = [Line2D([], [], marker="o", markerfacecolor=BEGE, markeredgecolor=CINZA, markeredgewidth=1.5, linestyle="", markersize=8, label="temperatura 0"),
               Line2D([], [], marker="s", markerfacecolor=AMARELO, markeredgecolor=PRETO, markeredgewidth=0.8, linestyle="", markersize=6, label="fabricante, cada seed"),
               Line2D([], [], marker="o", color=PRETO, linestyle="", markersize=8, label="fabricante, média")]
    fig.legend(handles=legenda, loc="center left", ncol=1, frameon=False, bbox_to_anchor=(0.835, 0.43), fontsize=10.5,
               handletextpad=0.4, labelspacing=1.1)
    fig.text(0.03, 0.03, "Números à direita de cada painel: temperatura 0 (cinza) e média (preto). Base sintética.", fontsize=9.5, color=CINZA)
    fig.savefig(SAIDA / "piloto_temperatura.png", dpi=160, facecolor=BEGE)
    plt.close(fig)


if __name__ == "__main__":
    SAIDA.mkdir(parents=True, exist_ok=True)
    figura_versoes()
    figura_temperatura()
    print(f"Figuras salvas em {SAIDA}/")
