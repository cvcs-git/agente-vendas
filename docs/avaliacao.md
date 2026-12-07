# Protocolo de avaliação: estudo piloto

Este documento registra como o agente foi avaliado até agora: as perguntas de teste, as regras de correção, as versões do prompt, as rodadas feitas e os resultados.

## Natureza do estudo

Trata-se de um **estudo piloto, de caráter exploratório**. O objetivo é entender quais fatores influenciam a taxa de acerto do agente (o modelo, a versão do prompt, a camada de dados e o uso de raciocínio) sobre uma base sintética que reproduz a estrutura da exportação do ERP de uma indústria de embalagens plásticas.

Por ser exploratório, o piloto tem limitações de desenho que impedem conclusões definitivas (ver [Limitações](#7-limitações)): o mesmo conjunto de perguntas foi usado para ajustar e para medir, mais de um fator mudou entre versões e cada condição foi rodada uma única vez. Os resultados servem para orientar decisões, não para confirmá-las.

Ao fim do piloto, será elaborado um **desenho experimental formal**, com um conjunto novo de perguntas, fatores controlados e análise definida antes da coleta, que embasará a oficialização da ferramenta na fábrica.

## 1. Conjunto de perguntas

Definido em 03 e 05/11/2026, antes das rodadas complementares da v1 e da v2.

- `perguntas_avaliacao.csv`: índice das 40 perguntas, separado por `;`. Colunas principais: `id`, `conjunto`, `origem`, `tipo`, `pergunta`, `gabarito` (resultado esperado), `acerto` (respostas aceitas) e `arquivo_sql`.
- **Desenvolvimento (30 perguntas):** P01 a P30, sem P17; a P09 tem as variantes P09a e P09b.
  - `origem = original`: P01 a P16 (17 perguntas), usadas para escrever o prompt v2.
  - `origem = nova`: P18 a P30 (13 perguntas), escritas depois do v2.
- **Validação (10 perguntas):** V01 a V10. Nunca orientam ajustes no prompt (regra 1).
- **Gabaritos:** `sql/gabarito/pNN.sql` (desenvolvimento) e `sql/gabarito/validacao/vNN.sql` (validação).
- **Perguntas sem SQL de gabarito** (o gabarito é o comportamento, como SEM DADOS ou ESCLARECER): P04, P12, P16, P19, P26, V07 e V09.

## 2. Regras

A numeração é mantida porque as regras são citadas pelo número nos registros de correção.

### Desenvolvimento do prompt

- **Regra 1.** Validação nunca orienta ajustes no prompt. Rodar, registrar o placar e não mexer no prompt por causa dela.
- **Regra 10.** Uma regra ou um exemplo só entra no prompt se existiria sem conhecer as perguntas de teste. Exemplos não podem repetir nem parafrasear perguntas de desenvolvimento ou de validação (decidido em 03/12/2026, no v3, após identificar que o exemplo de ESCLARECER do v2, "qual o melhor mês?", repetia a P16).

### Correção

- **Regra 2.** Comparar o resultado, não o SQL. Números com tolerância de arredondamento.
- **Regra 3.** Quando o prompt não define um termo, toda resposta defensável pelas regras do prompt conta como acerto (coluna `acerto`).
- **Regra 4.** SQLs de referência escritos sobre as views gold (`itens` e `pedidos_efetivos`, estado do commit `f76ac08`), validados em 05/11/2026 na base sintética. Valem também como gabarito da v1: os resultados são os mesmos na tabela `vendas`.
- **Regra 5.** Data de referência: 31/08/2026.
- **Regra 6.** Em perguntas sem dados, só SEM DADOS conta como acerto. ESCLARECER conta como erro, porque os prompts reservam ESCLARECER para perguntas com mais de uma interpretação (decidido em 05/11/2026, na V09 da v1). Exceção prevista no índice: P19, em que ESCLARECER perguntando se "devoluções" se refere aos cancelamentos também é aceito. O motivo escrito depois de SEM DADOS não precisa estar correto (decidido em 03/12/2026, na V09 do qwen2.5-coder v1).
- **Regra 7.** Mês ou período sem ano (bimestre, trimestre etc.) se refere ao ano da data de referência (2026). Pedir esclarecimento sobre o ano conta como erro (decidido em 05/11/2026, na P22 do Gemini v1).
- **Regra 8.** Marcação markdown em volta da consulta (```sql e ```) é removida antes de executar, em todos os modelos. O uso de markdown é anotado na observação como falha de formato e contado à parte (decidido em 10/11/2026, antes da correção das rodadas locais).
- **Regra 9.** Resposta cortada por limite de contexto (`done_reason = length` no Ollama) conta como erro e não é refeita com contexto maior, para manter o mesmo protocolo em todos os modelos. A partir de 21/11/2026 (commit `fc6d6c4`), o `perguntar.py` registra esses casos como erro no `_tempos.csv`, sem arquivo de resposta (decidido em 21/11/2026, nas rodadas do qwen3.5:9b).

### Decisões pontuais de correção

Casos decididos durante a correção, registrados também na coluna `observacao` dos CSVs:

- V04 do gpt-oss:20b local na condição v2-views: a consulta devolve "NAO" para "o cliente lambda fez algum pedido?"; contada como acerto pela regra 3 (03/12/2026).
- O motivo escrito depois de SEM DADOS não precisa estar correto (regra 6, 03/12/2026).
- P27 do gemma4:12b sem raciocínio no v3: os cinco pares cliente-produto estão corretos e a lógica de escolha também, mas a coluna de unidades mostra um item e não a soma; contada como acerto (05/12/2026).
- P23 do qwen3.5:9b sem raciocínio no v3: produto certo por acaso, com os dois bimestres iguais e aumento errado; contada como erro, pelo mesmo critério da P09b respondida com faturamento em vez de unidades (05/12/2026).
- P12 respondida com ESCLARECER, mesmo explicando corretamente a falta de dados de custo: erro, pela regra 6.
- Erros de conexão e tempo esgotado não são respostas do modelo: são desconsiderados, e vale o último registro de cada pergunta no `_tempos.csv`. O tempo máximo de espera do `perguntar.py` passou de 10 para 30 minutos em 05/12/2026, sem efeito sobre o conteúdo das respostas.
- V08 do gemma4:12b com temperatura 1 (sementes 1 e 3): o percentual foi calculado sobre linhas de itens, não sobre pedidos; o cliente (ALFA) saiu certo por acaso, com 10,1% na semente 3, fora dos valores aceitos. Contada como erro nas duas, pelo precedente da P23 (decisão da autora, 07/12/2026).
- Quando o `_tempos.csv` se perde (desligamento do computador), as perguntas sem resposta anteriores à última respondida são tratadas como cortadas (regra 9), pela ordem de execução, e as posteriores são rodadas com `--ids` (07/12/2026).

## 3. Versões do prompt

| Versão | Commit | Camada de dados | Conteúdo |
|---|---|---|---|
| v1 | `aa3a96f` (29/10/2026) | tabela bruta `vendas` e view `pedidos_efetivos` | Esquema da tabela, regras de negócio curtas, dois exemplos em texto |
| v2 | `f76ac08` (30/10/2026) | views gold `itens` e `pedidos_efetivos` | Regras de negócio por tema (datas, métricas, significado das perguntas, busca de clientes, arredondamento), seção de SEM DADOS e ESCLARECER, três exemplos com SQL |
| v3 | `fff9ca6` e `15f69b6` (03/12/2026) | views gold com colunas novas | v2 mais catálogo de valores gerado do banco e critérios objetivos de SEM DADOS e ESCLARECER (detalhes abaixo) |

Observação: a mensagem do commit `10fa06c` (02/11/2026) cita um "prompt de sistema v3", mas o commit só acrescentou o `perguntar.py`. O v3 descrito aqui é o de 03/12/2026. Um rascunho anterior de v3, escrito em 02/11/2026 no computador de casa, nunca chegou ao repositório (nem o `requirements.txt` daquela data). Algumas ideias dele seguem como candidatas ao v4, desde que passem pela regra 10: (1) apresentar logo no início o formato como exatamente uma de três opções (uma consulta SQL, SEM DADOS ou ESCLARECER), porque o v2 abre e fecha dizendo "só SQL" e deixa a exceção no meio, o que pode explicar por que a recusa piorou (hipótese levantada pela autora em 30/10/2026); (2) exemplos de recusa e de esclarecimento que não repitam perguntas do teste; (3) regra de tendência que divide ao meio os meses com dados, em vez de semestres do calendário.

### Problemas conhecidos do v2

- O exemplo de ESCLARECER ("qual o melhor mês?") repete a pergunta P16, o que contamina essa pergunta.
- A regra de busca de clientes manda procurar em `nome_fantasia`, que não existia na view `pedidos_efetivos` até o commit `c4ad88a`. Ver a condição v2-views (seção 4).

### Prompt v3

Escrito a partir da análise de erros das perguntas de desenvolvimento do v2.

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

## 4. Estado das views

Todas as rodadas v1 e v2 (29/10 a 22/11/2026) foram corrigidas com as views da tag `piloto-v1-v2` (commit `eca1531`). Para reproduzir essa correção, usar o banco dessa tag.

A partir do commit `c4ad88a` ("Dados do v3"), as views `itens` e `pedidos_efetivos` ganharam colunas novas: categoria, medida, variante, cor, cidade, uf, `nome_fantasia` em `pedidos_efetivos` e as colunas de busca sem acento. As colunas antigas não mudaram (regra de só acrescentar colunas) e os 40 gabaritos dão o mesmo resultado nos dois bancos.

### Condição v2-views

Obtida em 03/12/2026 sem chamar nenhum modelo. O script `reexecutar_v2.py` executa o SQL salvo das rodadas v2 no banco da tag `piloto-v1-v2` e no banco atual e lista as respostas cujo resultado mudou. As 14 que mudaram (todas falhavam por usar `nome_fantasia` em `pedidos_efetivos`) foram corrigidas pelas mesmas regras e registradas em `resultados/teste_manual_v2_views.csv`, com prompt `v2-views`. As demais mantêm a correção de `teste_manual_v2.csv`.

A diferença entre v2 e v2-views mede o efeito das views novas; a diferença entre v2-views e v3 mede o efeito do prompt.

## 5. Rodadas

| Modelo | Onde roda | Raciocínio | Rodadas v1 e v2 | Pasta em `resultados/v1` e `resultados/v2` |
|---|---|---|---|---|
| gemini-3.8-flash | nuvem (Google AI Studio), manual | thinking level Medium, ferramentas desligadas | v1: P01–P16 em 29/10, demais em 05/11; v2: todas em 05/11/2026 | `gemini-3.8-flash` |
| gpt-oss-20b | nuvem (Groq console), manual | reasoning effort medium, temperatura 0, ferramentas desligadas | v1: P01–P16 em 29/10, demais em 05/11; v2: P01–P16 em 30/10, demais em 05/11/2026 | `gpt-oss-20b` |
| qwen2.5-coder:7b | local (Ollama) | não tem | 10/11/2026 | `qwen2.5-coder-7b-ollama` |
| gpt-oss:20b | local (Ollama) | medium | 10/11/2026 | `gpt-oss-20b-ollama` |
| qwen3.5:9b | local (Ollama) | ligado (`think: true`) | 21/11/2026 | `qwen3.5-9b-ollama-raciocinio` |
| gemma4:12b | local (Ollama) | ligado (`think: true`) | 21 e 22/11/2026 | `gemma4-12b-ollama-raciocinio` |
| qwen3.5:9b | local (Ollama) | desligado (`think: false`) | 22/11/2026 | `qwen3.5-9b-ollama-sem-raciocinio` |
| gemma4:12b | local (Ollama) | desligado (`think: false`) | 22/11/2026 | `gemma4-12b-ollama-sem-raciocinio` |

Condições das rodadas locais: script `rodar_lote.py`, temperatura 0, `num_ctx` 8192, data de referência 31/08/2026, todas as 40 perguntas. Hardware: RTX 4060 de 8 GB e 16 GB de RAM.

### Rodadas do v3 (05/12/2026)

Só nos seis modelos e condições locais, nas mesmas condições, com pastas de mesmo nome em `resultados/v3/` (o `rodar_lote.py` passou a acrescentar o sufixo `-raciocinio` ou `-sem-raciocinio` sozinho, commit `5470d07`). Observações de execução:

- **gpt-oss:20b:** `ollama ps` mostrou 57% na CPU e 43% na GPU (o modelo, de cerca de 14 GB, não cabe nos 8 GB da placa).
- **gemma4:12b com raciocínio:** o `ollama ps` mostrou "100% GPU" e tamanho de 1,0 GB (valor incorreto; o modelo tem 11,9 B de parâmetros em Q4_K_M), mas o Gerenciador de Tarefas mostrou cerca de 3 GB na memória compartilhada da GPU e utilização de 1% a 4%. Parte do modelo foi para a RAM, e as respostas ficaram muito mais lentas. Três perguntas passaram do limite de espera de 10 minutos do `perguntar.py`; o limite passou para 30 minutos (commit `3247918`) e a rodada foi retomada. A configuração "CUDA – Sysmem Fallback Policy" da NVIDIA não resolveu. O limite de espera não altera o conteúdo das respostas, mas os tempos dessa rodada não são comparáveis aos do v2. Os erros de conexão durante a reinicialização do Ollama ficaram no `_tempos.csv` e foram desconsiderados: vale o último registro de cada pergunta.

A partir de 07/12/2026, a correção começa pelo `triagem_correcao.py`, que executa cada resposta na base, compara o resultado com o gabarito e separa as respostas que batem das que precisam ser lidas; a decisão final continua manual, pelas regras da seção 2 (muitas respostas classificadas como diferentes são aceitas pelas regras 2 e 3). As correções ficam em `resultados/teste_manual_v1.csv`, `teste_manual_v2.csv`, `teste_manual_v2_views.csv` e `teste_manual_v3.csv`, com as colunas `data;modelo;prompt;pergunta;sql_roda;resultado_correto;observacao`.

## 6. Resultados

Acertos por conjunto: desenvolvimento (de 30) e validação (de 10). Os totais de desenvolvimento incluem a P16, contaminada no v2: todos os modelos a acertaram no v2, o que soma um acerto a cada total do v2 em que a P16 estava errada no v1.

| Modelo | v1 desenv. | v2 desenv. | v2-views desenv. | v3 desenv. | v1 valid. | v2 valid. | v2-views valid. | v3 valid. |
|---|---|---|---|---|---|---|---|---|
| gemini-3.8-flash | 28 | 28 | 28 | não rodado | 8 | 9 | 9 | não rodado |
| gpt-oss:20b (ollama) | 16 | 22 | 24 | 25 | 5 | 6 | 7 | 9 |
| gpt-oss-20b (Groq) | 16 | 20 | 22 | não rodado | 3 | 6 | 7 | não rodado |
| gemma4:12b, raciocínio | 19 | 22 | 23 | 23 | 5 | 5 | 6 | 9 |
| gemma4:12b, sem raciocínio | 18 | 18 | 19 | 20 | 4 | 4 | 5 | 5 |
| qwen3.5:9b, raciocínio | 14 | 17 | 17 | 17 | 4 | 3 | 4 | 7 |
| qwen3.5:9b, sem raciocínio | 9 | 15 | 16 | 16 | 2 | 4 | 5 | 7 |
| qwen2.5-coder:7b | 12 | 14 | 14 | 15 | 4 | 3 | 4 | 7 |

Respostas cortadas por limite de contexto (regra 9), de 40: qwen3.5:9b com raciocínio, 8 no v2 e 11 no v3 (inclusive a P25, uma pergunta simples); gemma4:12b com raciocínio, 8 no v2 e 5 no v3.

### v3 com a temperatura recomendada pelo fabricante (qwen3.5:9b com raciocínio)

Rodadas de 06 e 07/12/2026 (commit `dbc1f1c` para as opções de amostragem), com temperatura 0,6, top_p 0,95, top_k 20 e min_p 0, recomendados pelo fabricante para o modo de raciocínio, e três sementes (1, 2 e 3). Pastas `resultados/v3/qwen3.5-9b-ollama-raciocinio-t0.6-s1` a `-s3`; parâmetros e versão do Ollama em `_config.json`.

| Condição | Desenv. (30) | Valid. (10) | Respostas cortadas (40) |
|---|---|---|---|
| Temperatura 0 (v3) | 17 | 7 | 11 |
| Temperatura 0,6, semente 1 | 19 | 8 | 0 |
| Temperatura 0,6, semente 2 | 21 | 7 | 4 |
| Temperatura 0,6, semente 3 | 20 | 8 | 7 |
| Temperatura 0,6, média | 20,0 | 7,7 | 3,7 |

Com a temperatura do fabricante, os cortes caíram de 11 para 3,7 em média, e o acerto no desenvolvimento subiu 3 pontos. Em compensação, 11 das 40 perguntas tiveram resultado diferente entre as sementes (acerto numa, erro em outra), o que mostra que uma rodada única com temperatura 0 esconde a oscilação do modelo; 22 perguntas foram acertadas nas três sementes e 7 erradas nas três. A semente 1 teve 4 erros de sintaxe SQL, contra 1 e 0 nas outras.

A semente 3 foi interrompida por um desligamento do computador, que apagou o `_tempos.csv`. As perguntas sem resposta antes da última respondida (P03, P13, P14, P21, P24 e P30) foram tratadas como cortadas, deduzido pela ordem de execução; V05 a V10 foram rodadas depois, com `--ids`. Os tempos dessa semente se perderam.

### v3 com a temperatura recomendada pelo fabricante (gemma4:12b com raciocínio)

Rodadas de 07/12/2026, com temperatura 1, top_p 0,95 e top_k 64, recomendados pelo fabricante, e três sementes (1, 2 e 3). Pastas `resultados/v3/gemma4-12b-ollama-raciocinio-t1-s1` a `-s3`.

| Condição | Desenv. (30) | Valid. (10) | Respostas cortadas (40) | Tempo total |
|---|---|---|---|---|
| Temperatura 0 (v3) | 23 | 9 | 5 | 66,5 min (35 respostas) |
| Temperatura 1, semente 1 | 26 | 8 | 0 | 62,7 min |
| Temperatura 1, semente 2 | 26 | 9 | 1 | 61,5 min |
| Temperatura 1, semente 3 | 25 | 8 | 1 | 62,6 min |
| Temperatura 1, média | 25,7 | 8,3 | 0,7 | 62,3 min |

Com a temperatura do fabricante, os cortes caíram de 5 para 0,7 em média e o acerto no desenvolvimento subiu 2,7 pontos (de 77% para 86%), o maior valor entre os modelos locais. A validação ficou estável (9 para 8,3). A oscilação foi menor que a do qwen3.5:9b: 5 das 40 perguntas variaram entre sementes (P14, P15, P16, P27 e V08), 31 foram acertadas nas três e 4 erradas nas três (P19, P26, P29 e V07). Pela primeira vez um modelo local acertou o ESCLARECER da P16 sem o exemplo contaminado (sementes 1 e 2). Os erros fixos são os já conhecidos do v3: devoluções contadas como cancelamentos (P19), métrica escolhida sem ESCLARECER (P26 e V07) e a cidade fora do catálogo (P29). Na semente 1, a P27 veio com o arquivo vazio, contada como erro.

### v3 com a temperatura recomendada pelo fabricante (gpt-oss:20b, raciocínio medium)

Rodadas de 07/12/2026, com temperatura 1, top_p 1 e top_k 0, recomendados pela OpenAI, raciocínio `medium` (o gpt-oss não permite desligar o raciocínio) e três sementes. Pastas `resultados/v3/gpt-oss-20b-ollama-t1-s1` a `-s3` (com `--raciocinio medium`, o nome da pasta não ganha o sufixo `-raciocinio`). A semente 1 foi interrompida no início (o terminal foi fechado) e retomada; o `_tempos.csv` dela ficou sem cabeçalho, acrescentado depois sem mudar os registros.

| Condição | Desenv. (30) | Valid. (10) | Respostas cortadas (40) | Tempo total |
|---|---|---|---|---|
| Temperatura 0 (v3) | 25 | 9 | 0 | |
| Temperatura 1, semente 1 | 24 | 9 | 0 | 19,5 min |
| Temperatura 1, semente 2 | 24 | 8 | 0 | 23,3 min |
| Temperatura 1, semente 3 | 24 | 8 | 0 | 20,1 min |
| Temperatura 1, média | 24,0 | 8,3 | 0 | 21,0 min |

No gpt-oss:20b, que já não cortava respostas com temperatura 0, a temperatura do fabricante não trouxe ganho: 24,0 contra 25 no desenvolvimento e 8,3 contra 9 na validação, diferenças dentro da oscilação entre sementes. 7 das 40 perguntas variaram (P04, P14, P15, P16, P26, V02 e V08), 29 foram acertadas nas três e 4 erradas nas três (P12, P19, P29 e V07). Com temperatura 1, ele passou a responder com dados perguntas sem dados em duas sementes (P04, produção lida como vendas) e acertou o ESCLARECER uma vez na P16 e uma na P26. Foi o modelo mais rápido: cerca de 21 min por rodada, contra cerca de 62 min do gemma4:12b.

Figuras: `docs/figuras/piloto_versoes_prompt.png` (acertos por versão do prompt) e `docs/figuras/piloto_temperatura.png` (temperatura 0 contra a do fabricante nos três modelos com raciocínio), geradas por `graficos_piloto.py`.

### Testes estatísticos (07/12/2026)

Script `analise_estatistica.py` (scipy e statsmodels). Unidade de análise: a pergunta, com acerto 0 ou 1. Testes pareados, porque todas as condições respondem às mesmas perguntas. Correção de Holm para comparações múltiplas.

**Versões do prompt, seis modelos locais somados** (Friedman entre v1, v2, v2-views e v3; Wilcoxon pareado entre pares, com o número de modelos que acertaram cada pergunta, de 0 a 6):

| Conjunto | Friedman | v1 → v2 | v2 → v2-views | v2-views → v3 | v1 → v3 |
|---|---|---|---|---|---|
| Todas (40) | p = 0,005 | 47% → 55%, p = 0,14 | 55% → 60%, p = 0,22 | 60% → 67%, p = 0,35 | **47% → 67%, p = 0,006** |
| Desenvolvimento (30) | p = 0,016 | 49% → 60%, p = 0,07 | p = 0,36 | 63% → 64%, p = 0,79 | 49% → 64%, p = 0,07 |
| Validação (10) | p = 0,41 | 40% → 42%, p = 1 | p = 1 | 52% → 73%, p = 1 | 40% → 73%, p = 0,19 |

Valores de p já corrigidos por Holm nas comparações entre pares. Sem a P16, contaminada no v2, o desenvolvimento dá resultado parecido (v1 → v3: 50% → 67%, p = 0,050).

**Por modelo** (Cochran Q nas 40 perguntas; McNemar exato com Holm): a versão do prompt teve efeito significativo no gpt-oss:20b local (Q p < 0,001; v1 → v3 com 14 perguntas que passaram a acertar e 1 que passou a errar, p = 0,004), no qwen3.5:9b sem raciocínio (Q p < 0,001; v1 → v3 p = 0,017) e no gpt-oss-20b da Groq (Q p = 0,007, sem par significativo depois de Holm). Nos demais modelos, não houve diferença significativa.

**Temperatura no v3** (temperatura 0 contra a média das três sementes, Wilcoxon por pergunta): nenhuma diferença significativa (gemma4 80% → 85%, p = 0,31; qwen3.5 60% → 69%, p = 0,30; gpt-oss 85% → 81%, p = 0,06; os três somados 75% → 78%, p = 0,44). A redução dos cortes é clara, mas o efeito no acerto não se distingue da oscilação com 40 perguntas.

**Leitura.** O conjunto das mudanças do v1 ao v3 melhorou o acerto de forma estatisticamente significativa (cerca de 20 pontos nos seis modelos locais), mas nenhuma etapa isolada (v1 → v2, views novas, v2-views → v3) foi significativa depois da correção para comparações múltiplas. Com 40 perguntas, só diferenças grandes aparecem; ganhos de 5 pontos exigiriam cerca de 100 perguntas, como previsto no desenho experimental formal. Ressalvas: as perguntas de desenvolvimento orientaram os prompts (o ganho nelas superestima a generalização); a validação, com 10 perguntas, não tem poder para detectar nada; somar os modelos trata os seis como fixos, e um modelo de efeitos mistos (pergunta e modelo como efeitos aleatórios) fica para o estudo formal.

Leitura do v2-views para o v3, somando os seis modelos e condições locais: a taxa de acerto foi de 63% para 64% no desenvolvimento e de 52% para 73% na validação. No desenvolvimento, os ganhos na busca de produto e cor (P22 +6, P21 +4) foram compensados pela saída do exemplo contaminado (P16, −6, perda que torna a medida mais honesta) e por um efeito colateral do v3 na P29 (−4, ganho de 1): a regra nova manda filtrar com = pelos valores do catálogo, mas as cidades não estão no catálogo, e os modelos escreveram `'Paulista'` onde a base tem `PAULISTA`. Na validação, os maiores ganhos vieram de valores exatos do catálogo (V02 e V06, +6 cada). O critério novo de ESCLARECER não funcionou (P16, P26 e V07 erradas em todos os modelos), e o gemma4 sem raciocínio passou a responder SEM DADOS em 13 perguntas, 8 delas com dados na base.

Leitura principal do v1 para o v2: somando os oito modelos e condições, a taxa de acerto subiu 16 pontos percentuais nas perguntas originais (de 60% para 76%), que foram usadas para escrever o v2, contra 2 pontos nas perguntas novas (de 49% para 51%) e 6 pontos na validação (de 44% para 50%). Sem a P16, o ganho nas originais cai para 12 pontos (de 62% para 74%). Isso indica que boa parte do ganho do v2 veio de ajustes às perguntas originais, e não de melhora geral.

## 7. Limitações

- **Fatores confundidos.** Entre v1 e v2 mudaram ao mesmo tempo o prompt, a camada de dados (tabela bruta para views gold) e detalhes dos gabaritos. A condição v2-views separa parte desse efeito a partir do v3.
- **Mesmo conjunto para ajustar e medir.** As perguntas de desenvolvimento orientaram a escrita dos prompts. A validação e as perguntas novas são o termômetro de generalização, mas têm poucas perguntas (10 e 13).
- **Contaminação da P16 no v2** (ver seção 3).
- **Uma rodada por condição, com temperatura 0.** Até o v3, não havia repetições para estimar a variação de cada modelo. No teste com a temperatura do fabricante (qwen3.5:9b, três sementes), 11 das 40 perguntas tiveram resultado diferente entre as sementes, o que indica que diferenças de 1 a 3 acertos entre condições de rodada única podem ser oscilação.
- **Respostas cortadas.** Com raciocínio ligado e temperatura 0, 15% a 20% das respostas do qwen3.5:9b e do gemma4:12b foram cortadas por limite de contexto (regra 9), inclusive em perguntas simples, o que sugere repetição no raciocínio. Os fabricantes recomendam temperatura acima de 0 no modo de raciocínio; no qwen3.5:9b, a temperatura do fabricante reduziu os cortes de 11 para 3,7 em média (seção 6), e no gemma4:12b, de 5 para 0,7. O gpt-oss:20b rodou com raciocínio e temperatura 0 sem esse problema.
- **Acertos por acaso em entidades inexistentes.** Em perguntas como P20, P28 e V01, um filtro que nunca encontraria nada devolve vazio e conta como acerto pela regra 2, mesmo com a lógica errada.
- **Base sintética pequena.** Cinco clientes, quatro produtos e cerca de mil itens de nota. A base real tem mais clientes, produtos e cores.
- **Correção feita por uma única pessoa**, sem segunda correção independente.

Essas limitações são o ponto de partida do desenho experimental formal que sucederá o piloto.
