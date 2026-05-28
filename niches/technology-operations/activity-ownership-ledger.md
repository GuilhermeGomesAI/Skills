# Technology Operations - Activity Ownership Ledger

## Objetivo

Consolidar as atividades operacionais deste nicho em um ledger transversal, independente de organograma. Este documento responde a pergunta "quais atividades existem, quem deveria liderar cada uma, quem entra junto, com qual cadencia e onde a thread ainda esta afirmando mais do que provou".

Usar [operational-team-register.md](operational-team-register.md) para o estado por time.
Usar [team-operating-matrix.md](team-operating-matrix.md) para detalhe de sistema, KPI e evidencia.
Usar [process-raci-matrix.md](process-raci-matrix.md) para ownership formal por processo.
Usar [pilot-steering-board.md](pilot-steering-board.md) para foco atual e decisoes liberadas ou proibidas.
Usar [recurring-review-packet.md](recurring-review-packet.md) para comparar deltas entre rodadas.

## Regra De Leitura

- `E1`: evidencia explicita do usuario nesta thread
- `E2`: consolidado pelos artefatos desta thread
- `E3`: inferencia util, ainda sem empresa-alvo real
- `nao evidenciado`: a thread nao sustenta a afirmacao

## 1. Ledger Das Atividades Base

| Familia | Atividade | Time lider | Times de apoio | Gatilho ou cadencia | Saida esperada | Onde a thread esta forte | Onde ainda esta fraca |
|---|---|---|---|---|---|---|---|
| intake e roteamento | classificar incidente critico | `SMO` | `RMI`, `TCT`, `SEC` | por evento | severidade, owner inicial, fila correta | handoff e `RACI` fortes (`E2`) | fila real, SLA real e ruído real ausentes (`E3`) |
| intake e roteamento | arbitrar ownership difuso | `TCT` | `SMO`, `RMI`, `BSR` | diario / por bloqueio | owner claro, dependencia clara, backlog estrutural | steering e proibicoes fortes (`E2`) | owners atuais e backlog vivo de empresa real (`E3`) |
| confiabilidade | revisar alertas e SLOs | `RMI` | `CPO`, `SEC`, `DDR` | continuo / semanal | SLO valido, alerta acionavel, runbook faltante | desenho de confiabilidade forte (`E2`) | jornadas, MTTR e ruído observados (`E3`) |
| confiabilidade | comandar incidente maior | `RMI` | `SEC`, `CPO`, `DDR`, `SMO`, `TCT` | por evento | timeline, mitigacao, comunicacao, recovery | processo e severidade fortes (`E2`) | incidentes reais e coverage comprovada (`E3`) |
| release e mudanca | readiness de release | `RDE` | `RMI`, `SEC`, `CPO` | por release relevante | go/no-go, rollback path, observabilidade minima | gates e rollback bem desenhados (`E2`) | releases reais, failures e rollback observado (`E3`) |
| release e mudanca | change emergencial | `RDE` | `TCT`, `RMI`, `SMO`, `CAA` | por excecao | trilha de decisao, janela, risco aceito | `RACI` e controles claros (`E2`) | pressao e disciplina reais sob urgencia (`E3`) |
| base e plataforma | provisionar ambiente padrao | `CPO` | `SEC`, `RDE` | por solicitacao | ambiente, guardrail, excecao registrada | papel e entregas claros (`E2`) | stack, account model e lead time reais (`E3`) |
| base e plataforma | provar restore e recovery | `CPO` / `DDR` | `RMI` | mensal / por crise | restore test, consistencia, tempo de recuperacao | restore virou criterio serio (`E2`) | stores reais e historico de restore (`E3`) |
| seguranca | triar alerta de seguranca | `SEC` | `RMI`, `IAM` | continuo | classificacao, proximo passo, escalacao | coverage e containment fortes no desenho (`E2`) | fontes de log, casos e tempos reais (`E3`) |
| seguranca | containment com impacto operacional | `SEC` | `RMI`, `CPO`, `BSR` | por evento | containment aprovado, blast radius, owner | fronteira entre seguranca e disponibilidade clara (`E2`) | autoridade e exemplos reais (`E3`) |
| identidade e acesso | conceder acesso privilegiado | `IAM` | `SEC`, `DDR`, `CPO`, `HRO` | por solicitacao | aprovacao, expiracao, owner, justificativa | gatilho de ativacao forte (`E2`) | JML, recertificacao e stale access reais (`E3`) |
| identidade e acesso | revogar acesso em offboarding | `IAM` | `HRO`, `SEC` | por evento | revogacao, reconciliacao, prova de fechamento | fronteira RH-IAM melhor definida (`E2`) | processo real, tempos e falhas observadas (`E3`) |
| dados e bancos | governar migracao e schema | `DDR` | `RDE`, `RMI` | por mudanca | rollback path, owner, trilha da mudanca | risco de schema sem rollback ficou explicito (`E2`) | bancos reais e janelas reais (`E3`) |
| dados e bancos | operar falha de pipeline critico | `DOP` | `DDR`, `RMI`, `BSR` | por evento | recovery, owner do dataset, impacto do consumo | dataops ja tem leitura critica boa (`E2`) | pipeline, dataset e falha reais (`E3`) |
| business systems | manter integridade de approval flow | `BSR` | `CAA`, `SEC` | diario / semanal | trilha de aprovacao, bypass, compensacao | risco de bypass ficou forte (`E2`) | stack e fluxo reais de negocio (`E3`) |
| business systems | reconciliar confianca de report | `BSR` | `CAA`, `DOP`, `FNO` | semanal | fonte, divergencia, owner, acao corretiva | risco de report bonito e errado ficou claro (`E2`) | reports reais, owners e divergencias observadas (`E3`) |
| controle e auditoria | refresh de evidencias | `CAA` | todos os donos de processo | semanal / mensal | evidence pack vivo, data, reviewer, excecao | modelo de evidencia e frescor forte (`E2`) | evidence source e rotina reais (`E3`) |
| controle e auditoria | fechar excecao de controle | `CAA` | `TCT`, dono do processo | semanal | excecao encerrada, owner, compensacao | excecao eterna ficou mais dificil de esconder (`E2`) | regime regulatorio e caso real (`E3`) |
| capacidade e topologia | revisar carga e cobertura | `WOM` | `TCT`, `RMI`, `SMO`, `SEC`, `CPO` | mensal / por gatilho | mapa de carga, risco, lacuna de coverage | regra anti-headcount simplista forte (`E2`) | organograma e on-call reais (`E3`) |
| capacidade e topologia | decidir time especializado | `TCT` | `WOM`, `CAA`, dominio afetado | trimestral / por gatilho | decisao de manter embutido, chapter ou time | steering e matrizes de ativacao fortes (`E2`) | volume, perda, fila e stack reais (`E3`) |

## 2. Ledger Das Atividades Especializadas

| Especializacao | Atividade central | Lider principal | Apoios principais | Gatilho minimo para existir como fila propria | O que seria exagero afirmar hoje |
|---|---|---|---|---|---|
| `finops` | tratar anomalia de custo e conflito custo x resiliencia | `FNO` / `CPO` | `TCT`, `RMI`, `BSR` | gasto sem owner e tensao recorrente entre custo e disponibilidade | que a empresa ja precisa de time proprio de `finops` |
| `iam-operations` | recertificar acesso e corrigir JML quebrado | `IAM` | `SEC`, `HRO`, `CAA` | stale access, achado de auditoria ou falha de revogacao recorrente | que o dominio ja saiu de `R1` |
| `dataops` | recuperar qualidade de pipeline ou dataset critico | `DOP` | `DDR`, `BSR`, `CAA` | pipeline critico sem owner ou dado confiavel com falha recorrente | que existe dataops observado em campo |
| `fraud-ops` | decidir caso manual de fraude e ajustar limiar | `FRO` | `SEC`, `BSR`, `CAA` | fila manual, perda ou falso positivo alto | que a empresa precisa de celula dedicada sem prova de caso ou perda |
| `hr-systems-ops` | corrigir quebra RH-IAM-folha | `HRO` | `IAM`, `BSR`, `CAA`, `SEC` | falha recorrente de onboarding/offboarding ou folha | que a especializacao ja e operacionalmente exigida |

## 3. Ledger Dos Candidatos Verticais

| Candidato | Atividade central | Time que hoje absorve isso | Sinal de que a absorcao atual ja nao basta | Regra de nao ativar cedo demais |
|---|---|---|---|---|
| `payments-operations` | monitorar e recuperar falha de jornada de pagamento | `RMI`, `SEC`, `DDR`, `BSR`, `FRO` | perda sensivel, handoff quebrado e jornada propria provada | nao criar antes de provar stack, perda e fila |
| `reconciliation-ops` | tratar break financeiro e fechamento inconsistente | `BSR`, `DDR`, `CAA`, `DOP` | break queue recorrente, aging e dono difuso | nao chamar de dominio o que ainda pode ser dado ruim ou processo frouxo |
| `finance-systems-ops` | operar billing, ERP e excecoes financeiras sistemicas | `BSR`, `SMO`, `CAA`, `DDR` | billing/ERP com backlog proprio e jornada distinta de CRM | nao usar como desculpa para `BSR` mal segmentado |
| `regulatory-reporting-ops` | produzir e reconciliar reporte regulatorio | `CAA`, `BSR`, `DOP`, `IAM` | janela critica, divergencia recorrente e operacao propria de fechamento | nao confundir evidence management com operacao regulatoria |

## 4. Atividades Que Nao Devem Ficar Na Mesma Fila

- incidente tecnico critico e ticket administrativo comum
- alerta de seguranca infra e caso manual de fraude
- approval comercial e excecao de controle
- pipeline de dado quebrado e restore de store transacional
- onboarding/offboarding de RH e concessao ad hoc de privilegio
- billing/ERP e CRM generico quando a empresa ja mostra jornada financeira propria

## 5. Premissas Frageis Que O Ledger Expõe

- `SMO` pode parecer dono de toda entrada, mas isso nao significa que ele deva carregar toda resolucao
- `RMI` pode parecer centro natural de toda degradacao, mas isso nao o transforma em dono de pagamento, billing ou fraude
- `CAA` pode parecer o time mais organizado, mas isso nao autoriza transformar controle em operacao
- `BSR` pode parecer versatil, mas essa versatilidade vira caixote organizacional com rapidez
- `WOM` pode ser acionado para discutir squads cedo demais, mesmo quando a fila real ainda nem foi separada

## 6. Leitura Consolidada

### O que melhorou de forma material

- a thread agora tem uma visao transversal de atividades, e nao apenas de celulas
- ficou mais facil ver onde dois ou mais times tocam a mesma jornada por motivos diferentes
- o ledger torna mais visivel quando a pergunta correta e "quem deveria liderar esta atividade" e nao "qual time novo devemos abrir"

### O que continua fraco

- quase todas as atividades seguem com `E2` forte em desenho e `E3` forte em validacao
- as cadencias e gatilhos ainda sao de referencia, nao de operacao observada
- a thread segue muito mais forte em ownership esperado do que em workload medido

### O que precisa ser aprofundado

1. confrontar o ledger com jornadas reais de uma empresa-alvo
2. medir onde uma mesma atividade aparece em mais de uma fila por falta de boundary
3. transformar as atividades mais sensiveis em checklist de evidencias minimas por execucao

## Melhoria Sobre A Rodada Anterior

- antes a thread tinha registro operacional por time, mas ainda faltava uma leitura transversal por atividade
- agora e possivel revisar o modelo do ponto de vista da operacao diaria, e nao so do desenho organizacional
- isso aproxima melhor o trabalho do pedido original de mapear times e atividades sem cair em simplificacao
