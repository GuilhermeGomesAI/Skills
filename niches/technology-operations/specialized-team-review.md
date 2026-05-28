# Technology Operations - Specialized Team Review

## Objetivo

Aplicar o mesmo rigor do [baseline-team-review.md](baseline-team-review.md) as especializacoes desta thread. Este documento evita que `finops`, `iam-operations`, `dataops`, `fraud-ops` e `hr-systems-ops` fiquem descritos apenas como readiness abstrato.

Usar [specialization-activation-matrix.md](specialization-activation-matrix.md) para o estado de ativacao.
Usar [sector-discovery-questionnaire.md](sector-discovery-questionnaire.md) para coletar evidencias que destravam ativacao.
Usar [ownership-boundary-rules.md](ownership-boundary-rules.md) para evitar colisao com os times base.

## Regra De Leitura

- `E1`: evidencia explicita do usuario nesta thread
- `E2`: consolidado pelos artefatos desta thread
- `E3`: inferencia util, ainda sem dado de empresa real
- `nao evidenciado`: a thread nao trouxe dado suficiente para afirmar

## 1. FinOps

| Campo | Consolidacao |
|---|---|
| Missao | transformar custo de tecnologia em variavel governavel e nao surpresa contabil (`E2`) |
| Responsabilidades | custo por ownership, forecasting, anomalia de gasto, reconciliacao custo x consumo (`E2`) |
| Atividades recorrentes | revisar billing, alocacao, commitments, desperdicio e conflitos entre custo e resiliencia (`E2`) |
| Atividades em andamento | nao evidenciado |
| Entregas | chargeback/showback, backlog de otimizacao, alertas de anomalia (`E2`) |
| Dependencias | `CPO`, `TCT`, `RMI`, `BSR` (`E2`) |
| Sistemas envolvidos | billing exports, tags, accounts, dashboards de consumo (`E3`) |
| Riscos | corte cego de custo, custo sem owner, savings cosmeticos que pioram resiliencia (`E2`) |
| Bloqueios | sem custo real, sem owner atual e sem anomalia observada, a especializacao continua conceitual (`E3`) |
| Cadencia operacional | horario comercial com alertas automatizados (`E2`) |
| Lacunas de cobertura | nao ha evidencia de jornada fora de horario que exija time dedicado continuo (`E3`) |
| Pendencias de informacao | cloud spend, alocacao atual, margem sensivel por dominio, conflitos recentes custo x performance (`E3`) |
| Mudancas desde a ultima rodada | saiu de especializacao listada para celula com estado `R1`, dono temporario e gatilhos de ativacao (`E2`) |
| Pergunta critica | a empresa precisa de `finops` ou so de CloudOps com ownership de custo finalmente levado a serio? |
| Proxima melhoria | exigir prova de gasto sem owner antes de recomendar fila ou chapter proprio |

## 2. IAM Operations

| Campo | Consolidacao |
|---|---|
| Missao | garantir ciclo de vida, trilha e ownership reais para identidade e acesso (`E2`) |
| Responsabilidades | joiner/mover/leaver, recertificacao, privilegio, contas de servico, segregacao de funcao (`E2`) |
| Atividades recorrentes | aprovar e revogar acesso, recertificar, revisar stale access e excecoes (`E2`) |
| Atividades em andamento | nao evidenciado |
| Entregas | access review pack, backlog de cleanup, mapa de excecoes (`E2`) |
| Dependencias | `SEC`, `CAA`, `HRO`, `DDR`, `CPO` (`E2`) |
| Sistemas envolvidos | diretory services, IAM consoles, tickets de acesso, HR master data (`E3`) |
| Riscos | IAM pulverizado, aprovacao informal, conta de servico sem owner (`E2`) |
| Bloqueios | sem ciclo real de acesso, sem stale access observado e sem pressao de auditoria concreta (`E3`) |
| Cadencia operacional | horario estendido com escalacao para incidente (`E2`) |
| Lacunas de cobertura | ainda nao provado se identidade sensivel exige fila propria ou chapter embutido (`E3`) |
| Pendencias de informacao | JML atual, recertificacoes, privilegios sensiveis, findings de auditoria (`E3`) |
| Mudancas desde a ultima rodada | ganhou `RACI` por processo e estado `R1` com gatilhos fortes de ativacao (`E2`) |
| Pergunta critica | o problema hoje e realmente falta de dominio IAM ou falta de disciplina de `SEC` e dos donos de sistema? |
| Proxima melhoria | exigir uma jornada critica de acesso mal controlado antes de subir para `R2` |

## 3. DataOps

| Campo | Consolidacao |
|---|---|
| Missao | manter fluxo de dados confiavel, observavel e operavel de ponta a ponta (`E2`) |
| Responsabilidades | pipelines, data quality, lineage, ownership de dataset, janelas e dependencias (`E2`) |
| Atividades recorrentes | monitorar jobs, revisar falhas, quality checks e consumidores criticos (`E2`) |
| Atividades em andamento | nao evidenciado |
| Entregas | backlog de qualidade, alertas de pipeline, mapa de datasets criticos (`E2`) |
| Dependencias | `DDR`, `Platform`, `BSR`, `CAA`, `RMI` (`E2`) |
| Sistemas envolvidos | schedulers, pipelines, quality checks, camadas de BI e integracao (`E3`) |
| Riscos | dado verde no pipeline e vermelho no consumo, dataset sem owner, lineage inexistente (`E2`) |
| Bloqueios | sem pipeline real, sem dataset critico e sem falha de dado observada, a especializacao nao sai do desenho (`E3`) |
| Cadencia operacional | escala para pipelines criticos (`E2`) |
| Lacunas de cobertura | ainda nao se sabe se o problema e de engineering de dados, operacao de dados ou ambos (`E3`) |
| Pendencias de informacao | pipelines criticos, consumidores, qualidade atual, owner por dataset, janelas de processamento (`E3`) |
| Mudancas desde a ultima rodada | saiu de extensao de DDR e ganhou gatilhos proprios de ativacao (`E2`) |
| Pergunta critica | a empresa precisa de `dataops` ou esta usando esse nome para compensar pipeline sem dono? |
| Proxima melhoria | separar dados analiticos, regulatorios e operacionais no discovery real |

## 4. Fraud Ops

| Campo | Consolidacao |
|---|---|
| Missao | operar deteccao, revisao e escalacao de fraude sem normalizar perda (`E2`) |
| Responsabilidades | triagem de casos, regras, revisao de falso positivo/negativo, escalacao de perda (`E2`) |
| Atividades recorrentes | revisar filas, ajustar limiares, analisar tipologias e reconciliar friccao x perda (`E2`) |
| Atividades em andamento | nao evidenciado |
| Entregas | case queue, tuning backlog, relatorio de perdas e friccao (`E2`) |
| Dependencias | `SEC`, `BSR`, `CAA`, `TCT` (`E2`) |
| Sistemas envolvidos | alertas de risco, transacoes, comportamento de usuario, chargebacks (`E3`) |
| Riscos | secops absorvendo fraude mal, cliente legitimo bloqueado sem learning loop, perda normalizada (`E2`) |
| Bloqueios | sem fila manual real, sem tipologia recorrente e sem impacto de perda observado (`E3`) |
| Cadencia operacional | `24x7-primary` em pagamentos sensiveis; estendida em casos menos criticos (`E2`) |
| Lacunas de cobertura | o modelo assume alta criticidade em fintech, mas ainda sem evidencia de volume ou jornada de fraude desta empresa (`E3`) |
| Pendencias de informacao | perdas recentes, backlog de casos, chargebacks, falso positivo, ponto de decisao humana (`E3`) |
| Mudancas desde a ultima rodada | deixou de ser apendice de secops e ganhou escala de ativacao e estado `R1` claro (`E2`) |
| Pergunta critica | existe fraude como dominio operacional proprio ou so ansiedade com risco financeiro sem dado suficiente? |
| Proxima melhoria | exigir evidencia de perda ou fila manual antes de recomendar celula propria |

## 5. HR Systems Ops

| Campo | Consolidacao |
|---|---|
| Missao | operar sistemas de RH com confiabilidade, privacidade e trilha adequadas (`E2`) |
| Responsabilidades | integracoes RH-IAM-folha, quality checks de people data, exceptions de onboarding/offboarding (`E2`) |
| Atividades recorrentes | reconciliar integracoes, revisar approvals, tratar excecoes de folha e desligamento (`E2`) |
| Atividades em andamento | nao evidenciado |
| Entregas | backlog de correcoes, trilha de integracoes criticas, indicadores de erro operacional (`E2`) |
| Dependencias | `BSR`, `IAM`, `CAA`, `SEC` (`E2`) |
| Sistemas envolvidos | HRIS, folha, beneficios, workflows de people ops (`E3`) |
| Riscos | desligamento sem revogacao coordenada, erro de folha sistemico, people data paralelo (`E2`) |
| Bloqueios | sem HRIS real, sem falha observada de onboarding/offboarding e sem janela critica de folha (`E3`) |
| Cadencia operacional | horario comercial com escalacao em folha ou desligamento critico (`E2`) |
| Lacunas de cobertura | a criticidade operacional existe no desenho, mas ainda sem prova de volume ou sensibilidade desta empresa (`E3`) |
| Pendencias de informacao | sistemas RH, eventos criticos, people data sensivel, falhas recentes de integracao (`E3`) |
| Mudancas desde a ultima rodada | saiu de extensao de business systems para especializacao com gatilhos e risco proprio (`E2`) |
| Pergunta critica | o problema e realmente de sistema de RH ou de governanca fraca entre RH, IAM e operacao? |
| Proxima melhoria | exigir um fluxo RH-IAM quebrado e um owner ausente antes de sugerir ativacao |

## Leitura Consolidada Das Especializacoes

### Melhorou de forma material

- as especializacoes agora passam pelo mesmo quadro de missao, risco, bloqueio e cobertura dos times base
- `nao evidenciado` ficou explicito onde antes havia tentacao de preencher por analogia
- cada especializacao agora tem pergunta critica propria, o que melhora o challenge do modelo

### Continua fraco

- todas seguem sem atividade em andamento real observada
- a thread ainda sustenta readiness e nao ativacao
- os sistemas continuam em nivel de superficie e nao stack concreto

### O que precisa ser aprofundado

1. confrontar especializacoes com fronteiras de ownership para evitar sobreposicao
2. trazer criterios de evidência negativa: quando NAO ativar mesmo com pressao politica
3. transformar as perguntas de discovery em gatilhos por setor e por jornada critica
