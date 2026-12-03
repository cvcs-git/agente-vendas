# Perguntas de avaliação

Definidas em 03 e 05/11/2026, antes das rodadas complementares da v1 e da v2.

- `perguntas_avaliacao.csv`: índice das 40 perguntas (30 de desenvolvimento, 10 de validação), separado por `;`.
- `sql/gabarito/p18.sql` a `p30.sql`: SQLs de referência das perguntas novas de desenvolvimento.
- `sql/gabarito/validacao/v01.sql` a `v10.sql`: SQLs de referência da validação.
- Coluna `origem`: `original` (P01–P16, usadas para escrever a v2), `nova` (P18–P30) ou `validação`.
- Perguntas sem SQL (o gabarito é o comportamento): P04, P12, P16, P19, P26, V07, V09.

## Regras

1. Validação nunca orienta ajustes no prompt. Rodar, registrar o placar e não mexer no prompt por causa dela.
2. Comparar o resultado, não o SQL. Números com tolerância de arredondamento.
3. Quando o prompt não define um termo, toda resposta defensável pelas regras do prompt conta como acerto (coluna `acerto`).
4. SQLs de referência escritos sobre as views gold (`itens` e `pedidos_efetivos`, estado do commit `f76ac08`), validados em 05/11/2026 na base sintética. Valem também como gabarito da v1: os resultados são os mesmos na tabela `vendas`.
5. Data de referência: 31/08/2026.
6. Em perguntas sem dados, só SEM DADOS conta como acerto. ESCLARECER conta como erro, porque os prompts reservam ESCLARECER para perguntas com mais de uma interpretação (decidido em 05/11/2026, na V09 da v1).
7. Mês ou período sem ano (bimestre, trimestre etc.) se refere ao ano da data de referência (2026). Pedir esclarecimento sobre o ano conta como erro (decidido em 05/11/2026, na P22 do Gemini v1).
8. Marcação markdown em volta da consulta (```sql e ```) é removida antes de executar, em todos os modelos. O uso de markdown é anotado na observação como falha de formato e contado à parte (decidido em 10/11/2026, antes da correção das rodadas locais).
9. Resposta cortada por limite de contexto (`done_reason = length` no Ollama) conta como erro e não é refeita com contexto maior, para manter o mesmo protocolo em todos os modelos. A partir de 21/11/2026 (commit `fc6d6c4`), o `perguntar.py` registra esses casos como erro no `_tempos.csv`, sem arquivo de resposta (decidido em 21/11/2026, nas rodadas do qwen3.5:9b).
10. Uma regra ou um exemplo só entra no prompt se existiria sem conhecer as perguntas de teste. Exemplos não podem repetir nem parafrasear perguntas de desenvolvimento ou de validação (decidido em 03/12/2026, no v3, após identificar que o exemplo de ESCLARECER do v2, "qual o melhor mês?", repetia a P16).

## Rodadas complementares (só perguntas novas, salvo indicação)

| Modelo | Versão | Perguntas |
|---|---|---|
| gpt-oss-20b (Groq) | v1 (`aa3a96f`) | P18–P30 e V01–V10 |
| gpt-oss-20b (Groq) | v2 (`f76ac08`) | P18–P30 e V01–V10 |
| gemini-3.8-flash | v1 | P18–P30 e V01–V10 |
| gemini-3.8-flash | v2 | todas as 40 |

Rodar antes de acrescentar `nome_fantasia` à view `pedidos_efetivos`. Placar sempre separado por conjunto.


## Rodadas locais (Ollama, todas as 40 perguntas)

Condições comuns: script `rodar_lote.py`, temperatura 0, `num_ctx` 8192, data de referência 31/08/2026. As pastas em `resultados/v1` e `resultados/v2` têm o sufixo da condição de raciocínio.

| Modelo | Raciocínio | Data | Pastas |
|---|---|---|---|
| qwen2.5-coder:7b | não tem | 10/11/2026 | `qwen2.5-coder-7b-ollama` |
| gpt-oss:20b | medium | 10/11/2026 | `gpt-oss-20b-ollama` |
| qwen3.5:9b | ligado (`think: true`) | 21/11/2026 | `qwen3.5-9b-ollama-raciocinio` |
| gemma4:12b | ligado (`think: true`) | 21 e 22/11/2026 | `gemma4-12b-ollama-raciocinio` |
| qwen3.5:9b | desligado (`think: false`) | 22/11/2026 | `qwen3.5-9b-ollama-sem-raciocinio` |
| gemma4:12b | desligado (`think: false`) | 22/11/2026 | `gemma4-12b-ollama-sem-raciocinio` |

Limitações: com raciocínio ligado e temperatura 0, 15% a 20% das respostas do qwen3.5:9b e do gemma4:12b foram cortadas por limite de contexto (regra 9), inclusive em perguntas simples, o que sugere repetição no raciocínio. Os fabricantes recomendam temperatura acima de 0 no modo de raciocínio; essa condição não foi testada. O gpt-oss:20b rodou com raciocínio e temperatura 0 sem esse problema.

### Estado das views usado na correção do piloto

Todas as rodadas v1 e v2 (29/10 a 22/11/2026) foram corrigidas com as views da tag `piloto-v1-v2` (commit `eca1531`). A partir do commit "Dados do v3", as views `itens` e `pedidos_efetivos` ganharam colunas novas (categoria, medida, variante, cor, cidade, uf, nome_fantasia em `pedidos_efetivos` e colunas de busca sem acento). Nenhuma coluna antiga mudou e os 40 gabaritos dão o mesmo resultado, mas 14 respostas antigas que falhavam por usar `nome_fantasia` em `pedidos_efetivos` passam a executar no banco novo. Para reproduzir a correção do piloto, usar o banco da tag `piloto-v1-v2`.

### Condição v2-views

Obtida em 03/12/2026 sem chamar nenhum modelo. O script `reexecutar_v2.py` executa o SQL salvo das rodadas v2 no banco da tag `piloto-v1-v2` e no banco atual e lista as respostas cujo resultado mudou. As 14 que mudaram (todas falhavam por usar `nome_fantasia` em `pedidos_efetivos`) foram corrigidas pelas mesmas regras e registradas em `resultados/teste_manual_v2_views.csv`, com prompt `v2-views`. As demais mantêm a correção de `teste_manual_v2.csv`.

A diferença entre v2 e v2-views mede o efeito das views novas; a diferença entre v2-views e v3 mede o efeito do prompt.

| Modelo | v2 desenv. | v2-views desenv. | v2 valid. | v2-views valid. |
|---|---|---|---|---|
| gemini-3.8-flash | 28 | 28 | 9 | 9 |
| gpt-oss:20b (ollama) | 22 | 24 | 6 | 7 |
| gpt-oss-20b (Groq) | 20 | 22 | 6 | 7 |
| gemma4:12b, raciocínio | 22 | 23 | 5 | 6 |
| gemma4:12b, sem raciocínio | 18 | 19 | 4 | 5 |
| qwen3.5:9b, raciocínio | 17 | 17 | 3 | 4 |
| qwen3.5:9b, sem raciocínio | 15 | 16 | 4 | 5 |
| qwen2.5-coder:7b | 14 | 14 | 3 | 4 |

## Prompt v3

Escrito em 03/12/2026 (commits `fff9ca6` e `15f69b6`), a partir da análise de erros das perguntas de desenvolvimento do v2.

- `prompts/sistema_v3_base.md`: texto editado à mão, com o marcador `{{CATALOGO}}`.
- `prompts/sistema_v3.md`: gerado por `python gerar_catalogo.py`, que troca o marcador pelos valores distintos lidos do banco (categoria, produto_base, medida, variante, cor, vendedor e cores por produto). É o arquivo enviado aos modelos e não deve ser editado à mão. Com os dados reais do ERP, basta rodar o script de novo.

Mudanças em relação ao v2:

1. Seção de tabelas com as colunas novas das views, sem valores reais nas descrições (os valores vêm só do catálogo).
2. Catálogo de valores existentes na base, incluindo as cores disponíveis por produto.
3. Busca de clientes com LIKE nas colunas sem acento (`cliente_busca` e `nome_fantasia_busca`).
4. Busca de produtos com = nos valores do catálogo. Produto, cor ou combinação fora do catálogo leva a SEM DADOS.
5. SEM DADOS definido pelo que a base contém (notas fiscais de venda e de cancelamento), mantida a lista de exemplos do v2.
6. ESCLARECER só quando a resposta depender de uma métrica que a pergunta não informa e que não está definida em "Significado das perguntas". Saiu o exemplo "qual o melhor mês?", que repetia a P16.
7. Exemplo da Gama trocado por um cliente inexistente (Padaria São Bento), mantidas a pergunta e a estrutura.

Ficaram de fora, pela regra 10, termos que só aparecem nas perguntas de teste (como participação, boletos e devoluções). Não foram atacadas as categorias de erro de métricas complexas, respostas cortadas e SQL inválido variado.