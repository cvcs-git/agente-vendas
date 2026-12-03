import re
import sqlite3
import sys
import unicodedata

import pandas as pd

CAMINHO_DB = "data/vendas_sintetico.db"

# A exportação real do ERP só traz a Descrição. Produto base, categoria,
# medida, variante e cor são extraídos dela (ver separar_descricao).
RENOMEAR = {
    "Nota" : "nota",
    "Venda" : "pedido",
    "Emissão" : "emissao",
    "#" : "codigo_produto",
    "Descrição" : "descricao",
    "Razão Social" : "cliente",
    "Nome Fantasia" : "nome_fantasia",
    "Cidade/UF" : "cidade_uf",
    "Vendedor" : "vendedor",
    "Qnt" : "quantidade",
    "Total" : "faturamento",
    "Total NF" : "valor_com_impostos",
}


# Medida: número com unidade (26MM, 500ML, 5L, 20G) ou par de números (28/43).
PADRAO_MEDIDA = re.compile(r"\b(\d+(?:[.,]\d+)?\s?(?:MM|ML|L|G)|\d+/\d+)\b")


def separar_descricao(descricao):
    """Separa a descrição do ERP, no padrão 'PRODUTO BASE - VARIANTE :: COR'.

    'TAMPA PCO 26MM - NORMAL :: PRETO' vira produto_base 'TAMPA PCO 26MM',
    categoria 'TAMPA', medida '26MM', variante 'NORMAL' e cor 'PRETO'.
    A parte que não existir na descrição fica vazia (None).
    """
    texto = " ".join(str(descricao or "").upper().split())
    base_variante, _, cor = texto.partition("::")
    base, _, variante = base_variante.partition(" - ")
    base = base.strip()
    medida = PADRAO_MEDIDA.search(base)
    return {
        "produto_base": base or None,
        "categoria": base.split()[0] if base else None,
        "medida": medida.group(1).replace(" ", "") if medida else None,
        "variante": variante.strip() or None,
        "cor": cor.strip() or None,
    }


def normalizar(texto):
    """Minúsculas e sem acento, para buscas por trecho ('São João' -> 'sao joao')."""
    if texto is None or pd.isna(texto):
        return None
    sem_acento = unicodedata.normalize("NFKD", str(texto))
    sem_acento = "".join(c for c in sem_acento if not unicodedata.combining(c))
    return " ".join(sem_acento.lower().split())


def construir_silver(vendas):
    silver = vendas[list(RENOMEAR)].rename(columns=RENOMEAR)

    # PARTES DO PRODUTO, EXTRAÍDAS DA DESCRIÇÃO
    partes = pd.DataFrame(
        [separar_descricao(d) for d in silver["descricao"]], index=silver.index
    )
    silver.insert(silver.columns.get_loc("descricao") + 1, "produto_base", partes["produto_base"])
    for coluna in ["categoria", "medida", "variante", "cor"]:
        silver[coluna] = partes[coluna]

    # CIDADE E UF SEPARADAS (cidade_uf continua existindo)
    cidade_uf = silver["cidade_uf"].fillna("").str.partition("/")
    silver["cidade"] = cidade_uf[0].str.strip().replace("", None)
    silver["uf"] = cidade_uf[2].str.strip().replace("", None)

    # COLUNAS DE BUSCA: MINÚSCULAS E SEM ACENTO
    silver["cliente_busca"] = silver["cliente"].map(normalizar)
    silver["nome_fantasia_busca"] = silver["nome_fantasia"].map(normalizar)

    emissao = pd.to_datetime(silver["emissao"])
    silver["mes"] = emissao.dt.strftime("%Y-%m")
    silver["tipo"] = silver["faturamento"].apply(
        lambda valor: "cancelamento" if valor < 0 else "venda"
    )

    #QUANTIDADE FRACIONARIA EM PRODUTO VENDIDO POR UNIDADE INDICA ERRO DE ESCALA DO ERP
    silver["quantidade_suspeita"] = (silver["quantidade"] % 1!= 0).astype(int)

    return silver

if __name__ == "__main__":
    caminho_db = sys.argv[1] if len(sys.argv) > 1 else CAMINHO_DB
    conexao = sqlite3.connect(caminho_db)

    vendas = pd.read_sql_query("SELECT * FROM vendas", conexao)
    silver = construir_silver(vendas)
    silver.to_sql("silver_itens", conexao, if_exists="replace", index=False)

    conexao.close()
    print(f"silver_itens:{len(silver)} linhas gravadas")