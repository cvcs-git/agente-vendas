"""Gera o catálogo de valores reais da base para o prompt v3.

Lê os valores distintos de algumas colunas da view itens
e monta um bloco de texto em Markdown.
Etapa 1: só mostra o catálogo na tela.
"""
import sqlite3

BANCO = "data/vendas_sintetico.db"
MODELO = "prompts/sistema_v3_base.md"   # editado à mão
SAIDA = "prompts/sistema_v3.md"         # gerado, não editar
MARCADOR = "{{CATALOGO}}"

# coluna da view itens -> título que aparece no prompt
COLUNAS = {
    "categoria": "Categorias de produto",
    "produto_base": "Produtos",
    "medida": "Medidas",
    "variante": "Variantes",
    "cor": "Cores",
    "vendedor": "Vendedores",
}


def valores_distintos(conexao, coluna):
    sql = (f"SELECT DISTINCT {coluna} FROM itens "
           f"WHERE {coluna} IS NOT NULL ORDER BY {coluna}")
    return [linha[0] for linha in conexao.execute(sql)]


def cores_por_produto(conexao):
    sql = ("SELECT produto_base, GROUP_CONCAT(DISTINCT cor) FROM itens "
           "WHERE produto_base IS NOT NULL AND cor IS NOT NULL "
           "GROUP BY produto_base ORDER BY produto_base")
    return conexao.execute(sql).fetchall()


def montar_catalogo(conexao):
    linhas = ["## Valores existentes na base", ""]
    for coluna, titulo in COLUNAS.items():
        valores = valores_distintos(conexao, coluna)
        lista = ", ".join(f"'{v}'" for v in valores)
        linhas.append(f"- {titulo} (coluna `{coluna}`): {lista}")
        linhas += ["", "### Cores disponíveis por produto", ""]
    for produto, cores in cores_por_produto(conexao):
        cores_ordenadas = ", ".join(sorted(cores.split(",")))
        linhas.append(f"- '{produto}': {cores_ordenadas}")
    return "\n".join(linhas)


def gerar_prompt(catalogo):
    with open(MODELO, encoding="utf-8") as arquivo:
        modelo = arquivo.read()
    if modelo.count(MARCADOR) != 1:
        raise ValueError(f"{MODELO} precisa ter o marcador {MARCADOR} uma única vez")
    with open(SAIDA, "w", encoding="utf-8", newline="\n") as arquivo:
        arquivo.write(modelo.replace(MARCADOR, catalogo))


if __name__ == "__main__":
    conexao = sqlite3.connect(BANCO)
    catalogo = montar_catalogo(conexao)
    conexao.close()
    gerar_prompt(catalogo)
    print(catalogo)
    print(f"\nPrompt gerado em {SAIDA}")