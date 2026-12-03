import pandas as pd

from construir_camadas import construir_silver


def vendas_exemplo():
    return pd.DataFrame({
        "Nota": ["NFe 1", "NFe 1", "NFe 2", "NFe 3"],
        "Venda": [10, 10, 11, 12],
        "Emissão": ["2026-07-01 08:00:00", "2026-07-01 08:00:00",
                    "2026-07-02 09:00:00", "2026-08-05 10:00:00"],
        "#": [97, 439, 97, 439],
        "Descrição": ["TAMPA", "FRASCO", "TAMPA", "FRASCO"],
        "produto_base": ["TAMPA", "FRASCO", "TAMPA", "FRASCO"],
        "Razão Social": ["CLIENTE A", "CLIENTE A", "CLIENTE A", "CLIENTE B"],
        "Nome Fantasia": ["A", "A", "A", None],
        "Cidade/UF": ["RECIFE/PE"] * 4,
        "Vendedor": ["VENDEDOR A", "VENDEDOR A", "VENDEDOR A", "VENDEDOR B"],
        "Prazo": ["28"] * 4,
        "Qnt": [1000.0, 500.0, -1000.0, 0.0387],
        "Total": [68.0, 425.0, -68.0, 32895.0],
        "Total NF": [71.4, 425.0, -71.4, 32895.0],
    })


def test_preserva_linhas_e_faturamento():
    vendas = vendas_exemplo()
    silver = construir_silver(vendas)
    assert len(silver) == len(vendas)
    assert silver["faturamento"].sum() == vendas["Total"].sum()


def test_renomeia_colunas_e_remove_as_nao_usadas():
    silver = construir_silver(vendas_exemplo())
    assert "codigo_produto" in silver.columns
    assert "cliente" in silver.columns
    assert "Prazo" not in silver.columns
    assert "#" not in silver.columns


def test_mes_e_tipo():
    silver = construir_silver(vendas_exemplo())
    assert list(silver["mes"]) == ["2026-07", "2026-07", "2026-07", "2026-08"]
    assert list(silver["tipo"]) == ["venda", "venda", "cancelamento", "venda"]


def test_marca_quantidade_fracionaria_sem_alterar_o_valor():
    silver = construir_silver(vendas_exemplo())
    assert list(silver["quantidade_suspeita"]) == [0, 0, 0, 1]
    assert silver["quantidade"].iloc[3] == 0.0387

# --- Partes do produto extraídas da Descrição (v3) ---

from construir_camadas import normalizar, separar_descricao


def test_separa_descricao_nos_padroes_do_erp():
    assert separar_descricao("TAMPA PCO 26MM - NORMAL :: PRETO") == {
        "produto_base": "TAMPA PCO 26MM", "categoria": "TAMPA",
        "medida": "26MM", "variante": "NORMAL", "cor": "PRETO",
    }
    assert separar_descricao("FRASCO 500ML - PET :: TRANSPARENTE")["medida"] == "500ML"
    assert separar_descricao("DOSADORA R2 28/43 - PADRAO :: AZUL")["medida"] == "28/43"
    lacre = separar_descricao("TAMPA PCO 38MM COM LACRE - NORMAL :: BRANCO")
    assert lacre["produto_base"] == "TAMPA PCO 38MM COM LACRE"
    assert lacre["medida"] == "38MM"


def test_descricao_incompleta_deixa_partes_vazias():
    assert separar_descricao("TAMPA PCO 26MM") == {
        "produto_base": "TAMPA PCO 26MM", "categoria": "TAMPA",
        "medida": "26MM", "variante": None, "cor": None,
    }
    assert separar_descricao("ALCA PLASTICA :: PRETO")["medida"] is None
    assert separar_descricao(None)["produto_base"] is None


def test_descricao_com_espacos_e_minusculas():
    partes = separar_descricao("  tampa pco  26mm -  normal ::  preto ")
    assert partes["produto_base"] == "TAMPA PCO 26MM"
    assert partes["cor"] == "PRETO"


def test_normaliza_para_busca_sem_acento():
    assert normalizar("INDÚSTRIA SÃO JOÃO LTDA") == "industria sao joao ltda"
    assert normalizar(None) is None


def test_silver_ganha_colunas_novas_sem_perder_as_antigas():
    silver = construir_silver(vendas_exemplo())
    for coluna in ["produto_base", "cidade_uf", "nome_fantasia"]:
        assert coluna in silver.columns
    assert list(silver["cidade"]) == ["RECIFE"] * 4
    assert list(silver["uf"]) == ["PE"] * 4
    assert pd.isna(silver["nome_fantasia_busca"].iloc[3])  # vira NULL no banco


def test_produto_base_extraido_igual_ao_da_base_sintetica():
    """A base sintética tem produto_base pronto; a extração precisa reproduzi-lo."""
    import sqlite3
    vendas = pd.read_sql_query(
        'SELECT DISTINCT "Descrição", produto_base FROM vendas',
        sqlite3.connect("data/vendas_sintetico.db"),
    )
    extraido = vendas["Descrição"].map(lambda d: separar_descricao(d)["produto_base"])
    assert list(extraido) == list(vendas["produto_base"])
