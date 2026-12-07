# Agente de vendas: perguntas em português, respostas a partir do ERP

Agente de IA que responde a perguntas sobre vendas, feitas em português, escrevendo e executando consultas SQL sobre os dados exportados do ERP de uma indústria de embalagens plásticas. Exemplos de perguntas: "qual o produto mais vendido este mês?", "quanto a Comercial Alfa faturou no primeiro trimestre?", "em quais meses a Delta comprou dosadora?".

> **Situação atual: estudo piloto.** O projeto está em fase exploratória, para entender quais fatores influenciam a taxa de acerto do agente: o modelo de linguagem, a versão do prompt, a forma como os dados são preparados e o uso de raciocínio. Ao fim do piloto, será feito um desenho experimental formal, com perguntas novas e fatores controlados, para embasar a oficialização da ferramenta na fábrica.

## Por que

Hoje, cada pergunta sobre vendas depende de alguém montar um relatório à mão a partir da exportação do ERP. O agente permite que qualquer pessoa da equipe pergunte em linguagem natural e receba a resposta calculada diretamente dos dados.

## Privacidade

- **Modelos locais.** O agente roda com modelos abertos no próprio computador, via [Ollama](https://ollama.com). Os dados da empresa não são enviados para serviços externos.
- **Dados sintéticos no repositório.** A base publicada aqui (`data/vendas_sintetico.db`) é fictícia e reproduz apenas a estrutura da exportação real. Dados reais ficam em `data/real/`, que o git ignora.

## Como funciona

```mermaid
flowchart LR
    A[Exportação do ERP] --> B[Camada silver<br>construir_camadas.py]
    B --> C[Views gold<br>itens e pedidos_efetivos]
    C --> D[Catálogo de valores<br>gerar_catalogo.py]
    D --> E[Prompt do sistema]
    F[Pergunta em português] --> G[Modelo local<br>Ollama]
    E --> G
    G --> H[Consulta SQL]
    H --> C
    C --> I[Resposta]
```

1. **Silver:** limpa a exportação do ERP, padroniza os nomes das colunas e separa a descrição do produto em produto, categoria, medida, variante e cor.
2. **Gold:** duas views prontas para análise. `itens` tem uma linha por item de nota fiscal e `pedidos_efetivos` tem um pedido por linha, já sem cancelamentos.
3. **Catálogo:** lista os valores que existem na base (produtos, cores, vendedores) e entra no prompt, para o modelo não inventar nomes.
4. **Modelo:** recebe o prompt e a pergunta e devolve uma consulta SQL, ou `SEM DADOS` quando a base não tem a informação, ou `ESCLARECER` quando falta um critério na pergunta.

## Resultados do piloto

Acertos nas 30 perguntas de desenvolvimento e nas 10 de validação, do prompt v2 (com as views atuais, condição v2-views) para o prompt v3:

| Modelo | Onde roda | Desenvolvimento | Validação |
|---|---|---|---|
| gemini-3.8-flash (v2) | nuvem | 28/30 | 9/10 |
| gpt-oss:20b | local | 24 → 25 | 7 → 9 |
| gemma4:12b, com raciocínio | local | 23 → 23 | 6 → 9 |
| gemma4:12b, sem raciocínio | local | 19 → 20 | 5 → 5 |
| qwen3.5:9b, com raciocínio | local | 17 → 17 | 4 → 7 |
| qwen3.5:9b, sem raciocínio | local | 16 → 16 | 5 → 7 |
| qwen2.5-coder:7b | local | 14 → 15 | 4 → 7 |

Os totais de desenvolvimento do v2 incluem a pergunta P16, que ficou contaminada no prompt v2 (o exemplo do prompt era a própria pergunta) e foi corrigida no v3. O modelo em nuvem serve de referência de teto. Com a temperatura recomendada pelo fabricante e três sementes, os modelos com raciocínio cortam menos respostas e acertam mais: gemma4:12b com 25,7 no desenvolvimento e 8,3 na validação (média), qwen3.5:9b com 20,0 e 7,7. No gpt-oss:20b, que não cortava respostas, a mudança não trouxe ganho (24,0 e 8,3).

![Acertos por modelo e versão do prompt](docs/figuras/piloto_versoes_prompt.png)

![Temperatura 0 x temperatura do fabricante](docs/figuras/piloto_temperatura.png) Os resultados completos, as regras de correção e as limitações do piloto estão em [docs/avaliacao.md](docs/avaliacao.md).

## Estrutura do repositório

| Caminho | Conteúdo |
|---|---|
| `construir_camadas.py` | Camada silver, a partir da tabela `vendas` |
| `sql/views/` | Views gold (`itens.sql` e `pedidos_efetivos.sql`) |
| `criar_views.py` | Cria ou recria uma view no banco |
| `gerar_catalogo.py` | Gera o catálogo de valores e o prompt final a partir da base do prompt |
| `prompts/` | Prompts do sistema, versões v1, v2 e v3 |
| `perguntar.py` | Faz uma pergunta a um modelo do Ollama |
| `rodar_lote.py` | Roda todas as perguntas de avaliação em um modelo |
| `consulta.py` | Executa um arquivo SQL na base |
| `reexecutar_v2.py` | Reexecuta as respostas salvas do v2 nas views atuais |
| `triagem_correcao.py` | Executa as respostas de uma rodada e as compara com os gabaritos, separando o que precisa de correção manual |
| `graficos_piloto.py` | Gera as figuras do piloto em `docs/figuras/` |
| `analise_estatistica.py` | Testes estatísticos do piloto (Cochran Q, McNemar, Friedman, Wilcoxon) |
| `perguntas_avaliacao.csv` e `sql/gabarito/` | Perguntas de avaliação e gabaritos |
| `resultados/` | Respostas dos modelos e correções |
| `tests/` | Testes automáticos (pytest) |
| `docs/avaliacao.md` | Protocolo de avaliação do piloto |

## Como rodar

Requisitos: Python 3, [Ollama](https://ollama.com) e um modelo baixado (por exemplo, `ollama pull gpt-oss:20b`).

```bash
python -m venv venv
# Windows (PowerShell): .\venv\Scripts\Activate.ps1
# Linux ou macOS: source venv/bin/activate
pip install -r requirements.txt

# preparar os dados e o prompt
python construir_camadas.py
python criar_views.py sql/views/itens.sql
python criar_views.py sql/views/pedidos_efetivos.sql
python gerar_catalogo.py

# fazer uma pergunta
python perguntar.py gpt-oss:20b prompts/sistema_v3.md resposta.sql "Qual o produto mais vendido em 2026?" --raciocinio medium

# rodar a avaliação completa
python rodar_lote.py gpt-oss:20b v3 --raciocinio medium

# testes
python -m pytest -q
```

## Próximos passos

1. Decidir a temperatura das próximas rodadas (o teste com a temperatura do fabricante, em três sementes, foi feito nos três modelos com raciocínio).
2. Escolher os modelos que seguem e decidir se o raciocínio entra como fator.
3. Prompt v4 com mudanças gerais: cidades no catálogo, ajuste da regra de SEM DADOS e do critério de ESCLARECER.
4. Resolver o transbordo de memória do gemma4:12b na GPU de 8 GB (parâmetro `num_gpu`).
5. Elaborar o desenho experimental formal, com um conjunto novo de perguntas, e validar a ferramenta com os dados reais da fábrica.
