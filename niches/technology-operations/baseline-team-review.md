# Technology Operations - Baseline Team Review

## Objetivo

Aplicar o [continuous-review-canvas.md](continuous-review-canvas.md) aos times ja definidos nesta thread. Esta e a primeira linha de base comparavel por time.

## Regra De Leitura

- `E1`: evidencia explicita do usuario nesta thread
- `E2`: consolidado pelos artefatos desta thread
- `E3`: inferencia util, ainda sem dado de empresa real
- `nao evidenciado`: a thread nao trouxe dado suficiente para afirmar

## 1. Technology Control Tower

| Campo | Consolidacao |
|---|---|
| Missao | coordenar operacao intertimes e evitar ownership difuso (`E2`) |
| Responsabilidades | ownership map, priorizacao estrutural, arbitragem de handoff, backlog intertimes (`E2`) |
| Atividades recorrentes | revisar ownership, reordenar remediation, destravar dependencias (`E2`) |
| Atividades em andamento | consolidar o proprio modelo operacional desta thread (`E2`) |
| Entregas | mapa operacional, prioridade intertimes, plano de remediation (`E2`) |
| Dependencias | todos os times base, especialmente `RMI`, `SMO`, `CAA`, `WOM` (`E2`) |
| Sistemas envolvidos | backlog, docs, tickets, mapas de arquitetura (`E3`) |
| Riscos | virar PMO sem autoridade real ou tentar executar tudo sozinho (`E2`) |
| Bloqueios | falta de empresa-alvo para validar owners reais (`E3`) |
| Cadencia operacional | diaria ou semanal conforme volatilidade (`E2`) |
| Lacunas de cobertura | cobertura definida, mas sem prova de ritual real ou cadencia executada (`E3`) |
| Pendencias de informacao | jornada critica, owners atuais e topologia real de times (`E3`) |
| Mudancas desde a ultima rodada | saiu de orquestrador abstrato para processo com `RACI`, severidade e fase de implantacao (`E2`) |
| Pergunta critica | este time coordena de fato ou so recebe problemas que ninguem quer assumir? |
| Proxima melhoria | atrelar backlog estrutural a gatilhos de severidade e custo de erro por dominio |

## 2. Cloud and Platform Operations

| Campo | Consolidacao |
|---|---|
| Missao | manter base segura, padronizada e utilizavel (`E2`) |
| Responsabilidades | ambientes, IAM operacional, backup, recovery, paved roads, self-service (`E2`) |
| Atividades recorrentes | provisionamento, revisao de excecao, restore drills, hygiene de plataforma (`E2`) |
| Atividades em andamento | nao evidenciado |
| Entregas | guardrails, templates, ambientes padrao, exception trail (`E2`) |
| Dependencias | `RMI`, `SEC`, `DDR`, `RDE` (`E2`) |
| Sistemas envolvidos | cloud, IaC, segredos, diretory, storage (`E3`) |
| Riscos | drift, custo sem owner, recovery so no discurso (`E2`) |
| Bloqueios | stack real e account model nao informados (`E3`) |
| Cadencia operacional | diaria com escala `24x7-escalation` (`E2`) |
| Lacunas de cobertura | ainda nao provado quando cloud sai de escala e vira `24x7-primary` em empresa real (`E3`) |
| Pendencias de informacao | cloud providers, landing zones, modelo de IAM e backup atual (`E3`) |
| Mudancas desde a ultima rodada | agora tem ligacao direta com `finops`, `iam-operations` e severidade de incidente (`E2`) |
| Pergunta critica | este time esta operando plataforma ou absorvendo trabalho que deveria estar nos squads? |
| Proxima melhoria | separar claramente run da base de enablement de produto quando houver sinais de sobrecarga |

## 3. Release and Delivery Engineering

| Campo | Consolidacao |
|---|---|
| Missao | garantir caminho controlado entre mudanca e producao (`E2`) |
| Responsabilidades | CI/CD, gates, rollback, readiness, change emergencial (`E2`) |
| Atividades recorrentes | revisar pipeline, readiness, blast radius, approvals e rollback (`E2`) |
| Atividades em andamento | nao evidenciado |
| Entregas | politica de release, gates tecnicos, rollout e rollback path (`E2`) |
| Dependencias | `RMI`, `SEC`, `CPO`, `CAA`, `SMO` (`E2`) |
| Sistemas envolvidos | repos, pipelines, artifacts, calendarios de release (`E3`) |
| Riscos | velocidade sem controle ou controle sem throughput (`E2`) |
| Bloqueios | nao ha dados sobre janelas de release, flakiness real ou taxa de falha (`E3`) |
| Cadencia operacional | diaria e por janela de release (`E2`) |
| Lacunas de cobertura | cobertura estendida definida, mas sem prova de release fora de horario (`E3`) |
| Pendencias de informacao | change failure rate, rollback real, modelo atual de approvals (`E3`) |
| Mudancas desde a ultima rodada | entrou em `RACI` de rollback e change emergencial; saiu de skill isolada para processo governado (`E2`) |
| Pergunta critica | o gate protege o negocio ou so adiciona burocracia porque a qualidade antes dele e fraca? |
| Proxima melhoria | amarrar cada release critica a impacto de negocio e evidencia de observabilidade minima |

## 4. Reliability and Major Incident

| Campo | Consolidacao |
|---|---|
| Missao | manter confiabilidade e comandar crise (`E2`) |
| Responsabilidades | SLI/SLO, on-call, alert quality, incident command, learning loop (`E2`) |
| Atividades recorrentes | revisar alertas, SLOs, runbooks, incidentes e toil (`E2`) |
| Atividades em andamento | consolidar modelo `24x7` desta thread (`E2`) |
| Entregas | brief de confiabilidade, incident log, prioridades de toil reduction (`E2`) |
| Dependencias | `SMO`, `CPO`, `SEC`, `DDR`, `RDE`, `TCT` (`E2`) |
| Sistemas envolvidos | observabilidade, pager, war room, status page (`E3`) |
| Riscos | war room sem comando, SLO sem fonte, on-call virando castigo (`E2`) |
| Bloqueios | ausencia de jornadas criticas reais e historico de incidentes (`E3`) |
| Cadencia operacional | `24x7-primary` (`E1` para exigencia 24/7, `E2` para desenho) |
| Lacunas de cobertura | sem dado real ainda nao se sabe se todo dominio precisa mesmo de `24x7-primary` (`E3`) |
| Pendencias de informacao | servicos criticos, historico de MTTR, ruído de alertas, escala atual (`E3`) |
| Mudancas desde a ultima rodada | agora tem severidade, tempos iniciais de resposta e evidencias obrigatorias por fase (`E2`) |
| Pergunta critica | a empresa quer confiabilidade de verdade ou so um time para absorver a culpa de incidente? |
| Proxima melhoria | calibrar `P0/P1` contra jornadas criticas reais para evitar `over-escalation` |

## 5. Security Operations

| Campo | Consolidacao |
|---|---|
| Missao | detectar, triar e conter risco sem teatro operacional (`E2`) |
| Responsabilidades | triagem, logging, identidade, segredos, containment, escalation (`E2`) |
| Atividades recorrentes | triagem de alerta, review de cobertura, hygiene de IAM e secrets (`E2`) |
| Atividades em andamento | nao evidenciado |
| Entregas | mapa de cobertura, backlog de deteccao, playbooks de resposta (`E2`) |
| Dependencias | `RMI`, `IAM`, `CPO`, `CAA`, `FRO` (`E2`) |
| Sistemas envolvidos | SIEM, IAM, endpoint, network, vault (`E3`) |
| Riscos | barulho em vez de sinal, containment sem medir blast radius (`E2`) |
| Bloqueios | sem inventario de ativos, sinais e identidades nao da para afirmar lacunas reais (`E3`) |
| Cadencia operacional | `24x7-primary` em negocio sensivel (`E1` para exigencia de 24/7, `E2` para desenho) |
| Lacunas de cobertura | cobertura formal desenhada, mas sem prova de autoridade ou tempo de triagem atuais (`E3`) |
| Pendencias de informacao | fontes de log, casos recentes, modelo de identidade, segredos, MSSP ou SOC atual (`E3`) |
| Mudancas desde a ultima rodada | foi separado de `fraud-ops` e ganhou regra de containment com impacto operacional (`E2`) |
| Pergunta critica | este time esta protegendo a operacao ou so colecionando alertas que ninguem fecha? |
| Proxima melhoria | separar explicitamente fila de seguranca infra, identidade e fraude quando houver empresa-alvo |

## 6. Data and Database Reliability

| Campo | Consolidacao |
|---|---|
| Missao | garantir continuidade e governanca do dado operacional (`E2`) |
| Responsabilidades | backup, restore, schema, migracao, acesso privilegiado, retention (`E2`) |
| Atividades recorrentes | restore test, review de migracao, higiene de acesso, owner por store (`E2`) |
| Atividades em andamento | nao evidenciado |
| Entregas | gates de migracao, restore drill, registro de risco de dados (`E2`) |
| Dependencias | `RMI`, `CPO`, `IAM`, `DOP`, `CAA` (`E2`) |
| Sistemas envolvidos | bancos, storage, migration tooling, bastion (`E3`) |
| Riscos | backup que nao restaura, schema sem rollback, privilegio sem expirar (`E2`) |
| Bloqueios | bancos reais, criticidade por store e maturidade de restore nao informados (`E3`) |
| Cadencia operacional | diaria para mudancas criticas e `24x7-escalation` (`E2`) |
| Lacunas de cobertura | ainda nao provado quando DDR deveria sair de escala e ter plantao continuo (`E3`) |
| Pendencias de informacao | bancos criticos, restore history, owner de dados e politica de retention (`E3`) |
| Mudancas desde a ultima rodada | foi ligado a `dataops`, `iam-operations` e restore como processo critico (`E2`) |
| Pergunta critica | este time esta cuidando de confiabilidade de dados ou so de acesso e backup administrativo? |
| Proxima melhoria | separar claramente confiabilidade de store transacional de pipeline e dataset analitico |

## 7. Business Systems and Revenue Operations

| Campo | Consolidacao |
|---|---|
| Missao | operar CRM e sistemas de negocio sem bypass invisivel (`E2`) |
| Responsabilidades | CRM, approvals, quote-to-cash, qualidade de dados, reporting trust (`E2`) |
| Atividades recorrentes | limpeza de dados, review de approval flow, reconciliacao de report, backlog admin (`E2`) |
| Atividades em andamento | nao evidenciado |
| Entregas | mapa de processo CRM, lista de bypass, backlog operacional (`E2`) |
| Dependencias | `CAA`, `SEC`, `DOP`, `FRO`, `SMO` (`E2`) |
| Sistemas envolvidos | CRM, BI, email, documentos, planilhas (`E3`) |
| Riscos | revenue operando fora do sistema, forecast ficticio, aprovacoes paralelas (`E2`) |
| Bloqueios | nao existe CRM real nem topologia de processo comercial especifica nesta thread (`E3`) |
| Cadencia operacional | diaria ou semanal conforme peso comercial (`E2`) |
| Lacunas de cobertura | `extended-business-hours` faz sentido no modelo, mas depende da jornada de receita real (`E3`) |
| Pendencias de informacao | stack CRM, fluxo quote-to-cash, reports executivos, bypasses atuais (`E3`) |
| Mudancas desde a ultima rodada | deixou de ser so `Salesforce` e passou a ser camada de business systems com integridade operacional (`E2`) |
| Pergunta critica | este time e dono do processo ou so vira suporte premium de area comercial? |
| Proxima melhoria | decompor o dominio em CRM, billing, approval e reporting quando houver contexto real |

## 8. Service Management Office

| Campo | Consolidacao |
|---|---|
| Missao | impedir que operacao continue virando backlog amorfo (`E2`) |
| Responsabilidades | intake, classificacao, filas, aging, change, problem, severidade (`E2`) |
| Atividades recorrentes | triagem, roteamento, review de backlog, qualidade de classificacao (`E2`) |
| Atividades em andamento | nao evidenciado |
| Entregas | arquitetura de filas, regras de severidade, aging report (`E2`) |
| Dependencias | `RMI`, `TCT`, `CAA`, `BSR` (`E2`) |
| Sistemas envolvidos | ITSM, portal, email, chat (`E3`) |
| Riscos | ticketing sem ownership, severidade mal usada, rework permanente (`E2`) |
| Bloqueios | sem historico real de fila, backlog e SLA, o problema ainda e estruturalmente hipotetico (`E3`) |
| Cadencia operacional | diaria; `24x7-primary` onde intake nao pode esperar (`E2`) |
| Lacunas de cobertura | nao provado se a empresa-alvo precisa service desk 24/7 ou apenas escalacao confiavel (`E3`) |
| Pendencias de informacao | SLA atual, canais, filas, reroute, reabertura, volume por tipo (`E3`) |
| Mudancas desde a ultima rodada | ganhou papel explicito no `P0/P1` e na classificacao inicial de incidente (`E2`) |
| Pergunta critica | este time classifica melhor a operacao ou so cria mais camada entre problema e dono real? |
| Proxima melhoria | confrontar fila de entrada com jornada critica e especializacoes necessarias |

## 9. Controls and Audit Assurance

| Campo | Consolidacao |
|---|---|
| Missao | transformar operacao em trilha defensavel (`E2`) |
| Responsabilidades | control map, evidence refresh, exception management, review humano (`E2`) |
| Atividades recorrentes | renovar evidencias, revisar excecoes, cobrar owner de controle (`E2`) |
| Atividades em andamento | consolidar exigencia de evidencia explicita desta thread (`E1` e `E2`) |
| Entregas | evidence pack, exception log, remediation tracker (`E2`) |
| Dependencias | todos os times que executam processo; forte acoplamento com `IAM`, `BSR`, `RDE`, `TCT` (`E2`) |
| Sistemas envolvidos | docs, approvals, ticketing, drives, reports (`E3`) |
| Riscos | compliance de screenshot, excecao eterna, controle sem processo real (`E2`) |
| Bloqueios | sem regime regulatorio e auditoria reais, o nivel de formalidade ainda e hipotese (`E3`) |
| Cadencia operacional | diaria em auditoria; semanal ou mensal em regime normal (`E2`) |
| Lacunas de cobertura | cobertura horaria adequada, mas falta prova de integracao nativa com os fluxos atuais (`E3`) |
| Pendencias de informacao | tipo de auditoria, segregacao de funcao, prazos de evidencias, excecoes vigentes (`E3`) |
| Mudancas desde a ultima rodada | agora funciona como filtro de evidencias `E1/E2/E3` e nao apenas como time de controle abstrato (`E2`) |
| Pergunta critica | este time esta melhorando processo ou so empilhando prova depois que a operacao falha? |
| Proxima melhoria | amarrar excecao a custo de erro e data de expiração inegociavel por severidade |

## 10. Workforce and Operating Model

| Campo | Consolidacao |
|---|---|
| Missao | transformar carga e risco em desenho de times (`E2`) |
| Responsabilidades | cobertura, topologia de squads, centralizado vs embedded, headcount risk (`E2`) |
| Atividades recorrentes | review de cobertura, carga, dependencia de heroi, lacunas de skill (`E2`) |
| Atividades em andamento | nao evidenciado |
| Entregas | topologia de times, role mix, plano de redistribuicao (`E2`) |
| Dependencias | `TCT`, `RMI`, `SMO`, `CPO`, `SEC` (`E2`) |
| Sistemas envolvidos | backlog, on-call reports, capacity docs, organograma (`E3`) |
| Riscos | pedir `24/7` a time de horario comercial, criar time especializado sem volume, heroi permanente (`E2`) |
| Bloqueios | sem organograma real, carga atual e cobertura vigente, ainda e desenho hipotetico (`E3`) |
| Cadencia operacional | mensal, semanal ou por reorganizacao (`E2`) |
| Lacunas de cobertura | e o time que mais depende de dados reais para sair do generico (`E3`) |
| Pendencias de informacao | squads atuais, shared services, terceirizacao, follow-the-sun, capacidade real (`E3`) |
| Mudancas desde a ultima rodada | saiu de discurso de headcount para gatilhos claros de especializacao e cobertura (`E2`) |
| Pergunta critica | a empresa precisa de mais gente, mais padrao ou mais coragem para parar de empurrar risco? |
| Proxima melhoria | converter o checklist de calibracao em perguntas de discovery por tipo de empresa |

## Leitura Consolidada Da Rodada

### Melhorou de forma material

- agora existe baseline por time, nao apenas framework de revisao
- `atividades em andamento` e `bloqueios` deixaram de ser chutados e passaram a ser marcados como `nao evidenciado` quando a thread nao sustenta a afirmacao
- os times base agora estao conectados explicitamente a cobertura, dependencia e proxima melhoria

### Continua fraco

- ainda nao existe empresa-alvo com jornadas, sistemas e historico recentes
- por isso, a thread continua forte em desenho e fraca em operacao real observada
- os times especializados ainda sao readiness de especializacao, nao celulas ativadas por evidencia real

### O que precisa ser aprofundado

1. transformar o checklist de calibracao em questionario por setor
2. materializar scorecard de maturidade por time para comparacao entre rodadas
3. separar claramente readiness de especializacao de ativacao efetiva de cada time especializado

## Atualizacao Desta Leitura

Os itens `1`, `2` e `3` acima agora foram tratados em:

- [sector-discovery-questionnaire.md](sector-discovery-questionnaire.md)
- [team-maturity-scorecard.md](team-maturity-scorecard.md)
- [specialization-activation-matrix.md](specialization-activation-matrix.md)

O aprofundamento das especializacoes e das fronteiras de ownership agora continua em:

- [specialized-team-review.md](specialized-team-review.md)
- [ownership-boundary-rules.md](ownership-boundary-rules.md)
