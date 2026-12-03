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
