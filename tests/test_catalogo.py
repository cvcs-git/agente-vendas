import sqlite3

import pytest

import gerar_catalogo
from gerar_catalogo import montar_catalogo, gerar_prompt


def banco_exemplo():
    """Banco em memória com uma view itens mínima, independente da base sintética."""
    conexao = sqlite3.connect(":memory:")
    conexao.execute("CREATE TABLE itens (categoria, produto_base, medida, variante, cor, vendedor)")
    conexao.executemany("INSERT INTO itens VALUES (?, ?, ?, ?, ?, ?)", [
        ("TAMPA", "TAMPA 26MM", "26MM", "NORMAL", "PRETO", "VENDEDOR B"),
        ("TAMPA", "TAMPA 26MM", "26MM", "NORMAL", "AZUL", "VENDEDOR A"),
        ("TAMPA", "TAMPA 26MM", "26MM", "NORMAL", "PRETO", "VENDEDOR A"),
        ("FRASCO", "FRASCO 500ML", "500ML", "PET", None, "VENDEDOR A"),
    ])
    return conexao


def test_lista_valores_distintos_em_ordem_e_sem_vazios():
    catalogo = montar_catalogo(banco_exemplo())
    assert "- Cores (coluna `cor`): 'AZUL', 'PRETO'" in catalogo
    assert "- Vendedores (coluna `vendedor`): 'VENDEDOR A', 'VENDEDOR B'" in catalogo


def test_cores_por_produto_em_ordem():
    catalogo = montar_catalogo(banco_exemplo())
    assert "- 'TAMPA 26MM': AZUL, PRETO" in catalogo
    assert "FRASCO 500ML':" not in catalogo   # produto sem cor não entra


def test_gerar_prompt_troca_o_marcador(tmp_path, monkeypatch):
    base = tmp_path / "base.md"
    saida = tmp_path / "saida.md"
    base.write_text("antes\n{{CATALOGO}}\ndepois\n", encoding="utf-8")
    monkeypatch.setattr(gerar_catalogo, "MODELO", str(base))
    monkeypatch.setattr(gerar_catalogo, "SAIDA", str(saida))
    gerar_prompt("CATALOGO DE TESTE")
    assert saida.read_text(encoding="utf-8") == "antes\nCATALOGO DE TESTE\ndepois\n"


def test_gerar_prompt_sem_marcador_da_erro(tmp_path, monkeypatch):
    base = tmp_path / "base.md"
    base.write_text("prompt sem marcador\n", encoding="utf-8")
    monkeypatch.setattr(gerar_catalogo, "MODELO", str(base))
    monkeypatch.setattr(gerar_catalogo, "SAIDA", str(tmp_path / "saida.md"))
    with pytest.raises(ValueError):
        gerar_prompt("CATALOGO DE TESTE")


def test_prompt_v3_salvo_esta_em_dia_com_o_banco():
    conexao = sqlite3.connect(gerar_catalogo.BANCO)
    catalogo = montar_catalogo(conexao)
    conexao.close()
    with open(gerar_catalogo.SAIDA, encoding="utf-8") as arquivo:
        assert catalogo in arquivo.read()
