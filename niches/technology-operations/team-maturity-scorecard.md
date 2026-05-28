# Technology Operations - Team Maturity Scorecard

## Objetivo

Criar comparabilidade objetiva entre rodadas. Este scorecard nao mede perfeicao; mede se cada time ja saiu da descricao e entrou em desenho operacional coerente.

## Escala

- `0`: inexistente ou puramente aspiracional
- `1`: papel descrito, mas sem regra operacional suficiente
- `2`: desenho operacional consistente, mas ainda sem calibracao de empresa real
- `3`: calibrado por empresa, com evidencias operacionais reais

## Times Base

| Time | Ownership | Handoff | Cobertura | Evidencia/Controle | Calibracao Real | Nota Atual | Justificativa |
|---|---|---|---|---|---|---|---|
| Technology Control Tower | 2 | 2 | 1 | 1 | 0 | 1.2 | desenho forte, mas sem owners reais de empresa |
| Cloud and Platform Operations | 2 | 2 | 2 | 1 | 0 | 1.4 | cobertura e responsabilidades bem modeladas; stack real ausente |
| Release and Delivery Engineering | 2 | 2 | 1 | 2 | 0 | 1.4 | gates e rollback claros; sem dados de release real |
| Reliability and Major Incident | 2 | 2 | 2 | 2 | 0 | 1.6 | e o time mais amadurecido no modelo, mas ainda sem incidente real |
| Security Operations | 2 | 2 | 2 | 2 | 0 | 1.6 | triagem, containment e risco bem definidos; sem superficie real |
| Data and Database Reliability | 2 | 2 | 1 | 2 | 0 | 1.4 | restore e schema estao bem cobertos, mas sem bancos reais |
| Business Systems and Revenue Operations | 2 | 2 | 1 | 1 | 0 | 1.2 | dominio claro, mas CRM e processos ainda genericos |
| Service Management Office | 2 | 2 | 2 | 1 | 0 | 1.4 | intake e severidade bem desenhados; sem fila real ainda |
| Controls and Audit Assurance | 2 | 2 | 1 | 2 | 0 | 1.4 | evidencia e excecao fortes; pressao regulatoria real ainda ausente |
| Workforce and Operating Model | 2 | 1 | 1 | 1 | 0 | 1.0 | bom raciocinio de desenho, mas altamente dependente de contexto real |

## Especializacoes

| Especializacao | Readiness de desenho | Gatilho operacional | Cobertura prevista | Calibracao Real | Nota Atual | Justificativa |
|---|---|---|---|---|---|---|
| `finops` | 2 | 1 | 1 | 0 | 1.0 | bem definido quando especializar, sem custo real ou margem observada |
| `iam-operations` | 2 | 2 | 1 | 0 | 1.2 | gatilhos fortes e `RACI` claro, sem ciclo de acesso real observado |
| `dataops` | 2 | 1 | 1 | 0 | 1.0 | papel bem descrito, sem pipelines ou datasets reais |
| `fraud-ops` | 2 | 2 | 2 | 0 | 1.4 | cobertura e gatilhos fortes em fintech, sem volume ou perda real |
| `hr-systems-ops` | 2 | 1 | 1 | 0 | 1.0 | desenho consistente, sem HRIS ou janelas criticas reais |

## Leitura Critica

- os times base estao majoritariamente entre `1.2` e `1.6`, o que e bom para desenho, mas ainda insuficiente para afirmar maturidade operacional real
- os times especializados ainda sao readiness de estrutura, nao estrutura ativada
- `RMI` e `SEC` estao mais maduros no modelo porque o usuario explicitamente exigiu `24/7`, resposta forte e postura critica
- `WOM` e `BSR` continuam mais fracos porque dependem muito de organizacao real, stack e jornada do negocio

## Proxima Subida De Maturidade

Para um time sair de `2` para `3`, a proxima rodada precisa trazer pelo menos:

1. uma jornada critica real
2. um sistema real ou categoria de sistemas com owner atual
3. um exemplo de incidente, fila, excecao ou processo recente

Para uma especializacao sair de readiness para ativacao, usar [specialization-activation-matrix.md](specialization-activation-matrix.md).

## Melhoria Sobre A Rodada Anterior

- antes havia comparacao qualitativa; agora existe comparabilidade minima entre times
- antes qualquer rodada podia alegar profundidade; agora e possivel mostrar onde a maturidade ainda nao saiu do desenho
