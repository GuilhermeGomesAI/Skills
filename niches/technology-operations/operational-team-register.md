# Technology Operations - Operational Team Register

## Objetivo

Consolidar em um unico registro operacional os times base, as especializacoes e os candidatos de terceira camada desta thread. Este documento responde a pergunta "qual e o estado atual de cada time, o que ele faz, o que o bloqueia e o que ainda seria exagero afirmar".

Usar [baseline-team-review.md](baseline-team-review.md) para os times base.
Usar [specialized-team-review.md](specialized-team-review.md) para as especializacoes.
Usar [financial-vertical-candidates-review.md](financial-vertical-candidates-review.md) para os candidatos financeiros e regulatorios.
Usar [pilot-steering-board.md](pilot-steering-board.md) para foco atual e decisoes liberadas ou proibidas.
Usar [operating-model-priority-heatmap.md](operating-model-priority-heatmap.md) para prioridade e exposicao.

## Regra De Leitura

- `E1`: evidencia explicita do usuario nesta thread
- `E2`: consolidado pelos artefatos desta thread
- `E3`: inferencia util, ainda sem empresa-alvo real
- `nao evidenciado`: a thread nao sustenta a afirmacao

## 1. Registro Dos Times Base

| Time | Missao | Atividades recorrentes | Atividades em andamento | Entregas | Dependencias | Cobertura | Steering |
|---|---|---|---|---|---|---|---|
| `TCT` | coordenar a operacao intertimes e arbitrar ownership (`E2`) | revisar owners, reordenar remediation, destravar dependencias (`E2`) | consolidar o modelo operacional da thread (`E2`) | mapa operacional, prioridades, plano estrutural (`E2`) | todos os times base; forte em `RMI`, `SMO`, `CAA`, `WOM` (`E2`) | `extended-business-hours` (`E2`) | `P0`, `foco-imediato` |
| `CPO` | manter base segura, padronizada e utilizavel (`E2`) | provisionamento, restore drills, hygiene de plataforma, guardrails (`E2`) | `nao evidenciado` | guardrails, templates, ambientes padrao (`E2`) | `RMI`, `SEC`, `DDR`, `RDE` (`E2`) | `24x7-escalation` + `extended-business-hours` (`E2`) | `P1` |
| `RDE` | garantir caminho controlado entre mudanca e producao (`E2`) | revisar pipeline, readiness, blast radius, approvals, rollback (`E2`) | `nao evidenciado` | politica de release, gates, rollback path (`E2`) | `RMI`, `SEC`, `CPO`, `CAA`, `SMO` (`E2`) | `extended-business-hours` (`E2`) | `P1` |
| `RMI` | manter confiabilidade e comandar crise (`E2`) | revisar alertas, SLOs, runbooks, incidentes, toil (`E2`) | consolidar modelo `24x7` da thread (`E2`) | brief de confiabilidade, incident log, toil backlog (`E2`) | `SMO`, `CPO`, `SEC`, `DDR`, `RDE`, `TCT` (`E2`) | `24x7-primary` (`E1` e `E2`) | `P0`, `foco-imediato` |
| `SEC` | detectar, triar e conter risco sem teatro (`E2`) | triagem de alerta, review de cobertura, hygiene de IAM e secrets (`E2`) | `nao evidenciado` | mapa de cobertura, backlog de deteccao, playbooks (`E2`) | `RMI`, `IAM`, `CPO`, `CAA`, `FRO` (`E2`) | `24x7-primary` em contexto sensivel (`E1` e `E2`) | `P0`, `foco-imediato` |
| `DDR` | garantir continuidade e governanca do dado operacional (`E2`) | restore test, review de migracao, owner por store, higiene de acesso (`E2`) | `nao evidenciado` | gates de migracao, restore drill, risco de dados (`E2`) | `RMI`, `CPO`, `IAM`, `DOP`, `CAA` (`E2`) | `24x7-escalation` (`E2`) | `P1` |
| `BSR` | operar CRM e sistemas de negocio sem bypass invisivel (`E2`) | limpeza de dados, review de approval flow, reconciliacao de reports, backlog admin (`E2`) | `nao evidenciado` | mapa de processo CRM, lista de bypass, backlog operacional (`E2`) | `CAA`, `SEC`, `DOP`, `FRO`, `SMO` (`E2`) | `extended-business-hours` dependente da jornada (`E2` e `E3`) | `P0`, `foco-imediato` |
| `SMO` | impedir que a operacao vire backlog amorfo (`E2`) | triagem, roteamento, review de backlog, classificacao (`E2`) | `nao evidenciado` | arquitetura de filas, severidade, aging report (`E2`) | `RMI`, `TCT`, `CAA`, `BSR` (`E2`) | diaria; `24x7-primary` onde intake nao pode esperar (`E2`) | `P0`, `foco-imediato` |
| `CAA` | transformar operacao em trilha defensavel (`E2`) | renovar evidencias, revisar excecoes, cobrar owner de controle (`E2`) | consolidar exigencia de evidencia explicita da thread (`E1` e `E2`) | evidence pack, exception log, remediation tracker (`E2`) | acoplamento com todos; forte em `IAM`, `BSR`, `RDE`, `TCT` (`E2`) | semanal ou mensal; diaria em auditoria forte (`E2`) | `P1`, `foco-secundario` |
| `WOM` | transformar carga e risco em desenho de times (`E2`) | review de cobertura, carga, dependencia de heroi, lacunas de skill (`E2`) | `nao evidenciado` | topologia de times, role mix, plano de redistribuicao (`E2`) | `TCT`, `RMI`, `SMO`, `CPO`, `SEC` (`E2`) | semanal ou mensal (`E2`) | `P1`, `foco-condicionado` |

## 2. Risco E Evidencia Dos Times Base

| Time | Sistemas envolvidos | Riscos principais | Bloqueios atuais | Pendencias de informacao | Mudanca material mais recente |
|---|---|---|---|---|---|
| `TCT` | backlog, docs, tickets, mapas de arquitetura (`E3`) | virar PMO decorativo ou absorver tudo (`E2`) | falta de empresa-alvo para validar owners reais (`E3`) | jornadas criticas, owners atuais, topologia real (`E3`) | saiu de orquestrador abstrato para steering com decisao e proibicao (`E2`) |
| `CPO` | cloud, IaC, segredos, storage, IAM de cloud (`E3`) | drift, custo sem owner, recovery de discurso (`E2`) | stack real e account model nao informados (`E3`) | providers, landing zones, backup atual, IAM atual (`E3`) | foi ligado a `finops`, `iam-operations` e severidade (`E2`) |
| `RDE` | repos, pipelines, artifacts, calendarios (`E3`) | velocidade sem controle ou controle sem throughput (`E2`) | sem dados de release real (`E3`) | failure rate, rollback real, approvals atuais (`E3`) | entrou em `RACI` de rollback e change emergencial (`E2`) |
| `RMI` | observabilidade, pager, war room, status page (`E3`) | war room sem comando, SLO sem fonte, on-call castigo (`E2`) | ausencia de jornadas e historico real (`E3`) | servicos criticos, MTTR, ruido de alertas, escala atual (`E3`) | ganhou severidade, tempos iniciais e gates de crise (`E2`) |
| `SEC` | SIEM, IAM, endpoint, network, vault (`E3`) | ruido em vez de sinal, containment sem blast radius (`E2`) | sem inventario de ativos, sinais e identidades (`E3`) | fontes de log, casos recentes, modelo IAM, MSSP/SOC (`E3`) | foi separado de `fraud-ops` e ganhou containment com impacto operacional (`E2`) |
| `DDR` | bancos, storage, migration tooling, bastion (`E3`) | backup que nao restaura, schema sem rollback, privilegio sem expirar (`E2`) | bancos reais e restore history ausentes (`E3`) | stores criticos, owner de dados, retention (`E3`) | foi conectado a `dataops`, `iam-operations` e processo de restore (`E2`) |
| `BSR` | CRM, BI, email, docs, planilhas (`E3`) | revenue fora do sistema, forecast ficticio, approval paralelo (`E2`) | nao existe stack CRM/processo real nesta thread (`E3`) | quote-to-cash, reports, bypasses atuais (`E3`) | deixou de ser so `Salesforce` e virou camada de business systems (`E2`) |
| `SMO` | ITSM, portal, email, chat (`E3`) | ticketing sem ownership, severidade mal usada, reroute permanente (`E2`) | sem historico real de fila e SLA (`E3`) | canais, volume, reabertura, aging, reroute (`E3`) | ganhou papel central em `P0/P1` e intake de incidente (`E2`) |
| `CAA` | docs, approvals, ticketing, drives, reports (`E3`) | compliance de screenshot, excecao eterna, controle sem processo (`E2`) | sem regime regulatorio real (`E3`) | segregacao, prazos, excecoes vigentes (`E3`) | virou filtro de evidencias `E1/E2/E3`, nao so controle abstrato (`E2`) |
| `WOM` | backlog, on-call reports, organograma, capacity docs (`E3`) | pedir `24/7` para time comercial, heroi permanente, time novo sem volume (`E2`) | organograma e carga atuais ausentes (`E3`) | squads, shared services, terceirizacao, coverage atual (`E3`) | saiu de discurso de headcount para gatilhos claros de topologia (`E2`) |

## 3. Registro Das Especializacoes

| Especializacao | Missao | Atividades recorrentes | Estado atual | Entregas | Dependencias | Cobertura prevista | Estado de ativacao |
|---|---|---|---|---|---|---|---|
| `finops` | tornar custo governavel, nao surpresa contabil (`E2`) | revisar billing, alocacao, commitments, desperdicio (`E2`) | `nao evidenciado` em operacao real | showback/chargeback, backlog de otimizacao (`E2`) | `CPO`, `TCT`, `RMI`, `BSR` (`E2`) | horario comercial com alertas (`E2`) | `R1`, `P2` |
| `iam-operations` | garantir ciclo de vida e trilha reais para acesso (`E2`) | aprovar/revogar acesso, recertificar, revisar stale access (`E2`) | `nao evidenciado` em operacao real | access review pack, mapa de excecoes (`E2`) | `SEC`, `CAA`, `HRO`, `DDR`, `CPO` (`E2`) | horario estendido com escalacao (`E2`) | `R1`, `P0` |
| `dataops` | manter fluxo de dados confiavel e observavel (`E2`) | monitorar jobs, revisar falhas, quality checks e consumidores (`E2`) | `nao evidenciado` em operacao real | backlog de qualidade, alertas de pipeline (`E2`) | `DDR`, `Platform`, `BSR`, `CAA`, `RMI` (`E2`) | escala para pipelines criticos (`E2`) | `R1`, `P1` |
| `fraud-ops` | operar deteccao, revisao e escalacao de fraude (`E2`) | revisar filas, limiares, tipologias, friccao x perda (`E2`) | `nao evidenciado` em operacao real | case queue, tuning backlog, relatorio de perda (`E2`) | `SEC`, `BSR`, `CAA`, `TCT` (`E2`) | `24x7-primary` em pagamentos sensiveis (`E2`) | `R1`, `P0` |
| `hr-systems-ops` | operar sistemas de RH com confiabilidade e trilha (`E2`) | reconciliar integracoes, approvals, excecoes de folha e desligamento (`E2`) | `nao evidenciado` em operacao real | backlog de correcoes, trilha de integracoes (`E2`) | `BSR`, `IAM`, `CAA`, `SEC` (`E2`) | horario comercial com escalacao pontual (`E2`) | `R1`, `P1` |

## 4. Risco E Evidencia Das Especializacoes

| Especializacao | Sistemas envolvidos | Riscos principais | Bloqueios atuais | Pendencias de informacao | Pergunta critica |
|---|---|---|---|---|---|
| `finops` | billing exports, tags, accounts, dashboards (`E3`) | corte cego de custo, savings cosmeticos, custo sem owner (`E2`) | sem custo real, sem anomalia observada (`E3`) | spend atual, margem sensivel, conflitos custo x resiliencia (`E3`) | a empresa precisa de `finops` ou so de `CPO` com ownership de custo? |
| `iam-operations` | directory, IAM consoles, tickets, HR data (`E3`) | IAM pulverizado, aprovacao informal, service account sem owner (`E2`) | sem JML real, sem stale access, sem pressao de auditoria concreta (`E3`) | recertificacao, privilegios sensiveis, findings (`E3`) | o problema e dominio IAM ou disciplina ruim de `SEC` e donos de sistema? |
| `dataops` | schedulers, pipelines, quality checks, BI (`E3`) | dado verde no pipeline e vermelho no consumo, dataset sem owner (`E2`) | sem pipeline real e sem falha observada (`E3`) | pipelines criticos, consumidores, janelas e datasets (`E3`) | a empresa precisa de `dataops` ou esta nomeando backlog sem dono? |
| `fraud-ops` | alertas de risco, transacoes, comportamento, chargebacks (`E3`) | perda normalizada, falso positivo alto, secops absorvendo fraude mal (`E2`) | sem fila manual, sem tipologia recorrente, sem perda observada (`E3`) | backlog de casos, chargebacks, falso positivo, decisao humana (`E3`) | existe fraude como dominio ou so ansiedade de risco financeiro? |
| `hr-systems-ops` | HRIS, folha, beneficios, workflows (`E3`) | desligamento sem revogacao, erro de folha, people data paralelo (`E2`) | sem HRIS real, sem falha RH-IAM observada (`E3`) | eventos criticos, falhas recentes, systems RH (`E3`) | o problema e sistema de RH ou governanca fraca entre RH, IAM e operacao? |

## 5. Registro Dos Candidatos De Terceira Camada

| Candidato | Missao | Atividades recorrentes | Estado atual | Dependencias | Cobertura prevista | Estado | Regra de ativacao |
|---|---|---|---|---|---|---|---|
| `payments-operations` | operar autorizacao, captura, settlement e reversao (`E3`) | monitorar taxas, falhas, retries e excecoes (`E3`) | `nao evidenciado` | `RMI`, `CPO`, `DDR`, `SEC`, `FRO`, `TCT` (`E2` e `E3`) | potencial `24x7-primary` (`E3`) | `R0`, `P1` | so com jornada de pagamento, perda e handoff quebrado reais |
| `reconciliation-ops` | garantir consistencia entre origem, processamento e contabilizacao (`E3`) | reconciliar lotes, tratar breaks, revisar diferencas (`E3`) | `nao evidenciado` | `DDR`, `BSR`, `CAA`, `DOP`, `TCT` (`E2` e `E3`) | diaria / fechamento (`E3`) | `R0`, `P2` | so com break queue recorrente e impacto de fechamento |
| `finance-systems-ops` | operar ERP, billing, cobranca e fiscalidade sistemica (`E3`) | revisar integracoes, excecoes de billing, approvals financeiras (`E3`) | `nao evidenciado` | `BSR`, `CAA`, `DDR`, `DOP`, `SMO` (`E2` e `E3`) | horario estendido / diario (`E3`) | `R0`, `P1` | so com stack financeira concreta e backlog proprio |
| `regulatory-reporting-ops` | operar producao e entrega de relatorio regulatorio (`E3`) | validar fonte, reconciliar numero, tratar divergencia, aprovar entrega (`E3`) | `nao evidenciado` | `CAA`, `DOP`, `IAM`, `BSR`, `TCT` (`E2` e `E3`) | por janela regulatoria (`E3`) | `R0`, `P1` | so com janela critica e reconciliacao operacional recorrente |

## 6. Leitura Consolidada

### O que esta claro

- os 10 times base ja tem missao, atividade, entrega, dependencia e cobertura defendiveis em `E2`
- as 5 especializacoes ja tem papel, risco, dependencia e criterio de nao ativar cedo demais
- os 4 candidatos de terceira camada ja existem como hipoteses disciplinadas, nao como times vendidos cedo

### O que continua fraco

- quase todas as `atividades em andamento` continuam `nao evidenciadas` fora do proprio trabalho documental da thread
- os `sistemas envolvidos` seguem no nivel de superficie porque a thread nao trouxe stack real
- o modelo melhorou muito em governanca e steering, mas ainda nao em validacao de campo

### Inconsistencias que o registro deixa mais visiveis

- `RMI` e `SEC` parecem maduros no desenho, mas dependem de evidencias reais que ainda nao existem
- `BSR` continua sendo um risco estrutural porque pode esconder CRM, billing, RH e reporting no mesmo backlog
- `WOM` sofre pressao natural de headcount, mas segue sem base para distribuicao final de pessoas
- varias especializacoes parecem prontas no discurso, mas o registro mostra que todas ainda estao sem fila, perda, volume ou stack observados

## Melhoria Sobre A Rodada Anterior

- antes a thread tinha baseline, reviews especializados, heatmap e steering, mas a leitura por time ainda estava espalhada
- agora existe um registro operacional unico que volta o trabalho para o centro do pedido: times, atividades, entregas, dependencias, riscos, bloqueios e lacunas
- isso melhora a capacidade de revisar a thread por dominio sem navegar por muitos artefatos
