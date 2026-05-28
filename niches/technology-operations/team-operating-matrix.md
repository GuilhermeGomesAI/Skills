# Technology Operations - Team Operating Matrix

## Objetivo

Converter o mapa de times em uma matriz operacional concreta. Este documento responde a pergunta "o que cada time faz, em qual sistema, com qual evidência, com qual indicador, em qual janela e com qual ownership".

Usar [sector-specialization-map.md](sector-specialization-map.md) quando a camada horizontal nao for suficiente e o usuario precisar decidir quando criar `finops`, `iam-operations`, `dataops`, `fraud-ops` ou `hr-systems-ops`.
Usar [process-raci-matrix.md](process-raci-matrix.md) quando a decisao depender de ownership por processo critico.
Usar [24x7-severity-blueprint.md](24x7-severity-blueprint.md) quando a cobertura precisar ser definida por severidade e nao apenas por time.
Usar [implementation-phases.md](implementation-phases.md) quando a pergunta for "o que entra primeiro".

## Como Ler

- `Time`: celula operacional responsavel.
- `Atividade`: atividade que precisa existir de forma recorrente.
- `Sistemas Tipicos`: superficies onde a atividade vive.
- `Evidencia Esperada`: artefatos ou provas minimas para auditoria e aprendizado.
- `KPI Principal`: indicador que mostra se a atividade esta saudavel.
- `SLA/SLO Inicial`: referencia operacional de tempo ou qualidade. Nao tratar como numero universal; ajustar por setor e criticidade.
- `Owner Primario`: funcao que responde pela atividade.
- `Cobertura`: modelo de disponibilidade recomendado.

## Matriz Base

| Time | Atividade | Sistemas Tipicos | Evidencia Esperada | KPI Principal | SLA/SLO Inicial | Owner Primario | Cobertura |
|---|---|---|---|---|---|---|---|
| Technology Control Tower | manter mapa de ownership e dependencias | backlog, docs, tickets, arquitetura | mapa atualizado, decisao de owner, historico de mudancas | itens sem owner | owner definido em ate 1 dia util para item critico | head de operacoes tech | `extended-business-hours` |
| Technology Control Tower | priorizar remediation estrutural | backlog, incident reviews, auditoria | backlog priorizado, racional de prioridade | taxa de remediacoes estruturais concluidas | revisao semanal | operations lead | `extended-business-hours` |
| Cloud and Platform Operations | provisionar ambientes padronizados | cloud, IaC, identidade, segredos | template aprovado, log de provisionamento, excecoes registradas | lead time de provisionamento | ambiente padrao em 1 a 3 dias uteis | cloud/platform lead | `24x7-escalation` |
| Cloud and Platform Operations | revisar IAM e privilegios operacionais | cloud IAM, vault, acessos, diretory | access review, excecoes aprovadas, trilha de concessao | privilegios fora do padrao | revisao semanal de excecoes | cloud security owner | `24x7-escalation` |
| Cloud and Platform Operations | operar backup e recovery de base | cloud backup, storage, runbooks | logs de backup, restore test, runbook versionado | sucesso de restore test | restore critico provado ao menos mensalmente | infra/cloud owner | `24x7-escalation` |
| Platform Engineering | manter paved roads e templates | CI/CD templates, docs, scaffolds | changelog de template, adocao por time, docs | adocao de paved roads | revisao quinzenal | platform product owner | `extended-business-hours` |
| Release and Delivery Engineering | governar pipelines e gates | CI/CD, repos, artifacts | pipeline logs, gates, approvals, artifact trace | change failure rate | pipeline critica com rollback validado antes de release | release/devops lead | `extended-business-hours` |
| Release and Delivery Engineering | readiness de mudanca | change requests, release calendar, dashboards | checklist de readiness, risco, rollback, observabilidade | releases aprovadas sem incidente relevante | gate antes de cada release relevante | release manager | `extended-business-hours` |
| Reliability and Major Incident | manter SLI/SLO por jornada critica | observabilidade, dashboards, runbooks | definicao de SLI/SLO, fonte de medicao, revisao | porcentagem de jornadas com SLO valido | 100% dos servicos criticos com SLO observavel | sre lead | `24x7-primary` |
| Reliability and Major Incident | operar on-call e alert quality | pager, observabilidade, chat | alert inventory, runbooks, post-incident notes | ruido de alertas por on-call | reducao continua; no maximo 1 alerta acionavel repetitivo sem acao | on-call manager | `24x7-primary` |
| Reliability and Major Incident | comando de incidente | war room, chat, status page, ticketing | timeline, decisao, comunicacao, owner de recovery | MTTR | resposta imediata para P1/P0 | incident commander | `24x7-primary` |
| Security Operations | triagem de alerta | SIEM, logs, IAM, endpoint, chat | alerta classificado, decisao, escalation path | tempo para triagem | triagem inicial de alerta critico em ate 15 minutos | secops lead | `24x7-primary` |
| Security Operations | containment e escalacao | identity, cloud, endpoint, network | decisao de containment, aprovacao, impacto estimado | tempo para containment seguro | containment de alto risco com reviewer definido | security incident owner | `24x7-primary` |
| Security Operations | hygiene de identidade e secrets | IAM, vault, CI/CD, access reviews | review de segredos, contas compartilhadas, acessos privilegiados | contas compartilhadas abertas | tendencia a zero | identity/security owner | `business-hours` com escala |
| Data and Database Reliability | backup / restore real | bancos, storage, runbooks | prova de restore, evidencias de consistencia, owner | restore test pass rate | restore critico testado mensalmente | dba/data reliability lead | `24x7-escalation` |
| Data and Database Reliability | governanca de schema e migracao | bancos, migration tooling, repos | change record, rollback path, teste, owner | mudancas sem rollback claro | zero mudancas criticas sem rollback | database owner | `24x7-escalation` |
| Data and Database Reliability | acesso privilegiado | IAM, banco, bastion, tickets | trilha de aprovacao, expiracao, review | acessos privilegiados stale | revisao quinzenal | database owner | `business-hours` |
| Business Systems and Revenue Operations | qualidade de dados CRM | CRM, exports, reports | duplicidades, obrigatoriedades, backlog de limpeza | taxa de duplicidade | revisao semanal | crm/revops owner | `extended-business-hours` |
| Business Systems and Revenue Operations | aprovacoes comerciais | CRM, email, documentos, workflows | trilha de aprovacao, bypasses, exceptions | aprovacoes fora do sistema | tendencia a zero bypass | revenue systems lead | `extended-business-hours` |
| Business Systems and Revenue Operations | confianca de reporting | CRM, BI, planilhas, forecast | definicao de fonte, reconciliacao, ownership | divergencia entre report e realidade | reconciliacao semanal | revops manager | `business-hours` |
| Service Management Office | intake e classificacao de tickets | ITSM, portal, email, chat | ticket classificado, severidade, owner | tickets sem classificacao | zero ticket critico sem classificacao | service manager | `24x7-primary` ou `extended-business-hours` |
| Service Management Office | gestao de backlog e aging | ITSM, filas, dashboards | aging report, filas, reroute logs | backlog aging | limite definido por fila | service manager | `daily` |
| Service Management Office | change/problem management | ITSM, CAB, release docs | problem record, RCA, approvals | reabertura e reincidencia | revisao semanal | change/problem owner | `business-hours` |
| Controls and Audit Assurance | mapear controles para processo | docs, tickets, approvals, runbooks | control map, owner, review cadence | controles sem owner | zero controle critico sem owner | controls lead | `business-hours` |
| Controls and Audit Assurance | refresh de evidencias | sharepoint, drive, ticketing, reports | evidence pack, timestamp, reviewer | idade media da evidencia | evidencia critica renovada na cadencia definida | audit operations owner | `business-hours` |
| Controls and Audit Assurance | gestao de excecoes | exception log, approvals, remediation backlog | excecao aprovada, prazo, dono, fechamento | tempo para fechar excecao | prazo por severidade | controls lead | `business-hours` |
| Workforce and Operating Model | revisar cobertura e carga | backlog, on-call, incidentes, capacity reports | mapa de carga, lacunas, hipoteses | times sem cobertura critica | revisao mensal ou em reorganizacao | ops leadership | `business-hours` |
| Workforce and Operating Model | redesenhar topologia de squads | organograma, backlog, metricas, riscos | proposta de desenho, tradeoffs, lacunas assumidas | dependencia de herois tecnicos | revisao trimestral ou por gatilho | operating model owner | `business-hours` |

## Handoffs Obrigatorios

| Origem | Destino | Gatilho | Evidencia Minima | Pergunta Critica |
|---|---|---|---|---|
| Service Management | Reliability | incidente degradando servico | severidade, impacto, timeline, sintomas | a classificacao esta correta ou estamos escalando barulho? |
| Reliability | Cloud and Platform | causa provavel na base | sinais, dependencia afetada, rollback ou mitigacao | o problema e do servico ou do substrato? |
| Security Operations | Reliability | containment afeta disponibilidade | risco, blast radius, reviewer | o containment protege sem derrubar a operacao desnecessariamente? |
| Release Engineering | Reliability | release relevante | readiness, rollback, observabilidade, dono | conseguimos provar rollback e medir degradacao? |
| Business Systems | Controls and Audit | approval ou exception fora do fluxo | print/log/export, dono, regra violada | isso e excecao controlada ou bypass normalizado? |
| Workforce | Todos | sobrecarga estrutural | carga, incidentes, backlog, on-call | estamos tentando resolver com heroismo um problema de desenho? |

## Overlay Setorial

### Fintech

| Area | Time mais sensivel | Ajuste recomendado |
|---|---|---|
| pagamentos e transacoes | Reliability, Security, Controls | SLO mais rigido, trilha de aprovacao e segregacao de funcao reforcadas |
| fraude e abuso | Security, Business Systems, Control Tower | proxima camada deve incluir `fraud-ops` |
| custo de cloud e margem | Cloud and Platform | proxima camada deve incluir `finops` |

### Financeiro Tradicional

| Area | Time mais sensivel | Ajuste recomendado |
|---|---|---|
| auditoria e conformidade | Controls and Audit | owner formal por evidencia e exception handling forte |
| sistemas de backoffice | Business Systems, Service Management | mais peso em approval flow e service continuity |
| identidade e acessos | Security, Cloud/Data | proxima camada deve incluir `iam-operations` |

### RH e Pessoas

| Area | Time mais sensivel | Ajuste recomendado |
|---|---|---|
| folha e beneficios | Business Systems, Controls | reforcar review de people data e approval trace |
| acessos a dados sensiveis | Security, Controls | review de identidade e segregacao de acesso |
| sistemas especialistas de RH | Business Systems | proxima camada deve incluir `hr-systems-ops` |

### Auditoria Intensiva

| Area | Time mais sensivel | Ajuste recomendado |
|---|---|---|
| trilha de mudanca | Release Engineering, Controls | evidencias de gate e rollback devem ser nativas do processo |
| ownership formal | Control Tower | source of truth de donos e dependencias |
| excecoes | Controls and Audit | exception log com expiry e reviewer obrigatorio |

## Red Flags

- time com cobertura `business-hours` carregando atividade que o negocio espera como `24x7-primary`
- KPI sem evidência operacional correspondente
- SLA prometido sem capacidade ou on-call compatível
- CRM ou approval flow importante operando por planilha paralela
- backup declarado sem restore test
- alerta de seguranca sem dono de containment
- incidentes frequentes sem conversao em remediation estrutural

## Proximo Ganho Material

Se a proxima rodada precisar de mais 50% de valor real, o passo correto e adicionar a segunda camada de times especializados:

1. `finops`
2. `iam-operations`
3. `dataops`
4. `fraud-ops`
5. `hr-systems-ops`
