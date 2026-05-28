# Technology Operations - Team Activity Map

## Objetivo

Traduzir as skills do pack em times operacionais reais, com ownership, atividades, entradas, saídas, cobertura, handoffs, indicadores e riscos. O foco aqui nao e descrever cargos bonitos; e desenhar um modelo que aguente operacao continua, incidentes, auditoria, mudancas e crescimento.

Usar [team-operating-matrix.md](team-operating-matrix.md) quando a conversa exigir mapeamento executavel de atividade, sistema, evidencia, KPI, SLA e owner por time.
Usar [sector-specialization-map.md](sector-specialization-map.md) quando a necessidade for sair da camada horizontal e decidir quais especializacoes devem virar times proprios.
Usar [process-raci-matrix.md](process-raci-matrix.md) quando a discussao exigir ownership por processo critico e nao apenas por time.
Usar [24x7-severity-blueprint.md](24x7-severity-blueprint.md) quando a discussao exigir cobertura real por evento e severidade.
Usar [implementation-phases.md](implementation-phases.md) quando a empresa precisar sequenciar implantacao e evitar burocracia prematura.
Usar [continuous-review-canvas.md](continuous-review-canvas.md) quando a revisao precisar registrar mudancas entre rodadas.
Usar [company-calibration-checklist.md](company-calibration-checklist.md) quando a falta de contexto de empresa impedir conclusoes mais especificas.

## Principios

- Nao criar times artificiais so porque existe uma skill.
- Nao misturar ownership de build, run, secure, control e business systems sem deixar o risco explicito.
- Nao chamar todo time de 24/7. Cobertura critica e diferente de horario comercial.
- Nao vender automacao como substituto de dono operacional.
- Nao tratar evidencia de auditoria como tarefa paralela; ela faz parte do processo.

## Classificacao De Cobertura

| Classe | Significado | Exemplo |
|---|---|---|
| `24x7-primary` | precisa haver resposta operacional continua | incidente maior, seguranca, indisponibilidade de servico |
| `24x7-escalation` | nao atua continuamente, mas entra por escala | banco de dados, cloud specialist |
| `extended-business-hours` | opera em janelas estendidas com plantao eventual | releases, plataforma, CRM critico |
| `business-hours` | governanca, melhoria, capacidade, controles | staffing, auditoria, redesign de processo |

## Modelo Base De Times

### 1. Technology Control Tower

**Missao**
Ser a camada de coordenacao operacional da organizacao de tecnologia.

**Skills base**
- `technology-ops`

**Atividades**
- consolidar mapa de sistemas, times, dependencias e ownership
- priorizar problemas sistemicos em vez de sintomas locais
- identificar conflitos entre squads, plataformas e funcoes compartilhadas
- arbitrar qual time entra em cada frente operacional
- manter backlog de melhorias estruturais, nao apenas tickets taticos

**Entradas**
- incidentes, backlog, metricas, riscos, pedidos executivos, auditorias, filas compartilhadas

**Saidas**
- mapa operacional
- prioridade intertimes
- plano de remediation
- definicao de donos e dependencias

**Cadencia**
- diaria em empresas sob alta mudanca
- semanal em empresas mais estaveis

**Cobertura**
- `extended-business-hours`

**KPIs**
- tempo para identificar owner correto
- quantidade de itens sem dono
- gargalos intertimes recorrentes
- taxa de bloqueios resolvidos por coordinacao

**Riscos se faltar**
- squads otimizam localmente e pioram o sistema inteiro
- ownership vira opiniao, nao mecanismo

### 2. Cloud and Platform Operations

**Missao**
Manter o ambiente base seguro, repetivel, governado e utilizavel pelos squads.

**Skills base**
- `cloudops-control-tower`
- `platform-engineering-enablement`

**Atividades**
- definir landing zones, ambientes, IAM, redes, backup e recovery
- administrar guardrails e plataformas internas
- criar paved roads e self-service com controles padrao
- reduzir toil de setup, deploy, secret delivery e acesso
- controlar drift entre ambientes e excecoes de infraestrutura

**Entradas**
- IaC, requisicoes de ambiente, incidentes de plataforma, custos, excecoes operacionais

**Saidas**
- guardrails
- ambientes padronizados
- templates internos
- backlog de platform engineering
- trilha de excecoes

**Cadencia**
- diaria
- reforco semanal de governanca

**Cobertura**
- `24x7-escalation` para cloud
- `extended-business-hours` para enablement/plataforma

**KPIs**
- tempo para provisionar ambiente
- quantidade de excecoes fora do padrao
- taxa de adocao de paved roads
- incidentes originados em platform drift

**Riscos se faltar**
- cada squad vira sua propria plataforma
- cloud cresce sem ownership de custo, IAM e recovery

### 3. Release and Delivery Engineering

**Missao**
Fazer o caminho commit-to-production ser rapido, controlado e auditavel.

**Skills base**
- `devops-release-governor`

**Atividades**
- governar CI/CD, release cadence, approvers e rollback
- reduzir passos tribais e gates manuais fracos
- validar readiness de mudanca
- revisar flakiness, promotion flow e blast radius
- integrar evidencias de release para auditoria e postmortem

**Entradas**
- pipelines, logs, falhas de build, calendario de release, change requests

**Saidas**
- politica de release
- gates tecnicos
- planos de rollback
- melhorias de pipeline

**Cadencia**
- diaria
- janelas de release por demanda

**Cobertura**
- `extended-business-hours`

**KPIs**
- lead time para mudanca
- change failure rate
- tempo medio de rollback
- numero de aprovacoes sem criterio claro

**Riscos se faltar**
- velocidade sem seguranca
- auditoria sem trilha de deploy

### 4. Reliability and Major Incident

**Missao**
Manter servicos confiaveis e sustentar o comando em falhas severas.

**Skills base**
- `sre-reliability-commander`
- `incident-command-bridge`

**Atividades**
- desenhar e revisar SLI/SLO
- controlar alertas, on-call, toil e error budgets
- operar comando de incidente, timeline, comunicacao e recovery
- cobrar runbooks, readiness e aprendizagem pos-incidente
- identificar dependencia cega e falsa sensacao de observabilidade

**Entradas**
- alertas, incidentes, postmortems, dashboards, escalacoes de clientes

**Saidas**
- brief de confiabilidade
- incident log
- prioridades de toil reduction
- runbooks faltantes

**Cadencia**
- monitoracao continua
- revisoes semanais de confiabilidade

**Cobertura**
- `24x7-primary`

**KPIs**
- disponibilidade por jornada critica
- MTTR
- ruido de alertas
- carga de on-call
- numero de servicos sem SLO observavel

**Riscos se faltar**
- empresa confunde dashboard com confiabilidade
- incidente vira reuniao sem comando

### 5. Security Operations

**Missao**
Proteger identidades, sinais, segredos e resposta de seguranca sem teatro operacional.

**Skills base**
- `secops-detection-response`

**Atividades**
- triar alertas
- revisar cobertura de logs e deteccoes
- coordenar containment e escalation
- mapear risco de identidade e privilegio
- revisar exposicao de secrets, acessos compartilhados e blind spots

**Entradas**
- alertas, logs, IAM findings, incidentes, resultados de review

**Saidas**
- mapa de cobertura
- backlog de deteccao
- playbooks de resposta
- riscos de containment

**Cadencia**
- continua
- revisao semanal de cobertura

**Cobertura**
- `24x7-primary`

**KPIs**
- tempo para triagem
- taxa de falso positivo
- superficies sem logging adequado
- incidentes com identidade compartilhada envolvida

**Riscos se faltar**
- barulho em vez de deteccao
- containment sem dono ou com blast radius invisivel

### 6. Data and Database Reliability

**Missao**
Garantir continuidade e governanca dos dados operacionais e criticos.

**Skills base**
- `database-reliability-steward`

**Atividades**
- governar backup, restore, replicacao e failover
- revisar migracoes e schema changes
- controlar acesso privilegiado
- mapear dependencias de dados e retention
- verificar se backup existe de verdade ou so no discurso

**Entradas**
- topologia de banco, planos de migracao, acessos, logs de restore, incidentes

**Saidas**
- registro de risco de dados
- plano de restore drill
- gates para migracao
- ownership matrix por store

**Cadencia**
- diaria para mudancas criticas
- semanal para hygiene operacional

**Cobertura**
- `24x7-escalation`

**KPIs**
- restore test pass rate
- bancos sem owner explicito
- mudancas de schema sem rollback claro
- acessos privilegiados fora de review

**Riscos se faltar**
- empresa descobre que backup nao restaura so na crise

### 7. Business Systems and Revenue Operations

**Missao**
Operar CRM e sistemas comerciais sem depender de planilha paralela e sem perder trilha de aprovacao.

**Skills base**
- `salesforce-revenue-systems`

**Atividades**
- revisar lead-to-opportunity, quote-to-cash e approval flows
- controlar qualidade de dados, permissoes e backlog administrativo
- identificar bypass de processo por fora do sistema
- sustentar confianca dos reports executivos e comerciais

**Entradas**
- exports, screenshots, tickets, SOPs, browser evidence, relatorios

**Saidas**
- mapa de processo CRM
- backlog de limpeza operacional
- lista de approvals quebrados
- riscos de reporting trust

**Cadencia**
- diaria em empresas revenue-driven
- semanal para hygiene e governance

**Cobertura**
- `extended-business-hours`

**KPIs**
- duplicidade de registros
- aprovacoes fora do sistema
- confianca no pipeline reportado
- backlog de admins e automacoes quebradas

**Riscos se faltar**
- revenue ops opera fora do CRM
- forecast executivo vira ficcao organizada

### 8. Service Management Office

**Missao**
Estruturar filas, SLA, severidade e escalacao para o trabalho operacional nao colapsar em backlog amorfo.

**Skills base**
- `service-management-operator`

**Atividades**
- desenhar filas de incident, request, problem, change e exception
- revisar SLA/SLO de atendimento
- controlar aging, rework e handoff de suporte para engenharia
- padronizar intake e severidade

**Entradas**
- tickets, backlog, SLA breaches, pedidos de acesso, mudancas

**Saidas**
- arquitetura de filas
- regras de escalacao
- metricas de operacao
- remediation de gargalos

**Cadencia**
- diaria
- review semanal de backlog e aging

**Cobertura**
- `24x7-primary` em operacoes criticas
- `extended-business-hours` em empresas menores

**KPIs**
- backlog aging
- reabertura
- violacao de SLA
- tickets sem classificacao correta

**Riscos se faltar**
- tudo vira ticket e nada vira ownership

### 9. Controls and Audit Assurance

**Missao**
Traduzir operacao em controles, evidencias, excecoes e remediation sustentavel.

**Skills base**
- `controls-assurance-automation`

**Atividades**
- mapear controles para processos reais
- identificar evidencia faltante, stale ou inservivel
- manter trilha de excecoes e remediacoes
- definir o que pode ser automatizado sem perder review humano

**Entradas**
- politicas, runbooks, tickets, approvals, reports, evidencias, findings

**Saidas**
- control map
- evidence pack
- exception log
- remediation tracker

**Cadencia**
- diaria em periodos de auditoria
- semanal/mensal em regime normal

**Cobertura**
- `business-hours`

**KPIs**
- percentual de controles com owner e evidencia
- idade de evidencia
- tempo para fechar excecao
- numero de controles sem passo operacional real

**Riscos se faltar**
- compliance vira coleta de screenshot
- tecnologia opera sem trilha defensavel

### 10. Workforce and Operating Model

**Missao**
Transformar carga operacional e risco em desenho de times, nao em chute de headcount.

**Skills base**
- `workforce-capacity-planner`

**Atividades**
- desenhar squads, shared services e funcoes embedded
- mapear gaps de capacidade e cobertura
- decidir o que fica centralizado e o que fica no produto
- explicitar o que nao cabe no time atual

**Entradas**
- incident volume, backlog, change load, on-call burden, audit pressure, systems count

**Saidas**
- topologia de times
- role mix
- plano de contratacao ou redistribuicao
- mapa de riscos por subdimensionamento

**Cadencia**
- semanal/mensal
- revisao especial em reorganizacao

**Cobertura**
- `business-hours`

**KPIs**
- times sem cobertura critica
- carga por funcao
- dependencia de herois tecnicos
- trabalho estrutural empurrado por demanda reativa

**Riscos se faltar**
- empresa exige 24/7 de times desenhados para horario comercial

## Handoffs Criticos

| Origem | Destino | Handoff | Risco comum |
|---|---|---|---|
| Service Management | Reliability | incidente escalado | severidade ruim ou contexto incompleto |
| Reliability | Cloud and Platform | falha de base/plataforma | disputa de ownership |
| Security Operations | Reliability / Cloud | containment e remediation | containment sem medir blast radius |
| Release Engineering | Reliability | release readiness | deploy sem rollback observavel |
| Business Systems | Controls and Audit | approvals e evidencias | processo comercial fora do sistema |
| Workforce | Todos | redistribuicao de capacidade | org chart muda sem carga real ser recalculada |

## Overlay Por Tipo De Empresa

### Financeiro / FinTech
- elevar peso de `Security Operations`, `Controls and Audit`, `Reliability` e `Business Systems`
- incluir revisao forte de segregacao de funcao, trilha de aprovacao e continuidade
- considerar `fraud-ops`, `iam-operations` e `finops` como proxima camada natural

### RH / People-heavy
- elevar peso de `Business Systems`, `Controls and Audit` e `Security Operations`
- reforcar people data review, aprovacoes de acesso e sistema de folha/beneficios
- considerar `hr-systems-ops` como extensao propria

### Auditoria / Compliance-intensive
- `Controls and Audit` deixa de ser apoio e vira time nuclear
- `Technology Control Tower` precisa manter source of truth de ownership e evidence chain

## Critica Construtiva Ao Modelo Atual

- O pack cobre bem a camada horizontal de operacao, mas ainda nao especializa verticais como `finops`, `fraud-ops`, `iam-operations`, `dataops` e `hr-systems-ops`.
- `Salesforce` entrou, mas `ServiceNow`, `Jira`, `SIEM`, `ERP` e observabilidade ainda aparecem apenas como superficies operacionais, nao como skills dedicadas.
- O modelo atual assume que `Cloud and Platform Operations` podem ficar juntos no inicio. Em empresas maiores, isso precisa ser reavaliado cedo.
- `Controls and Audit` ainda esta desenhado como governanca operacional; para setores fortemente regulados, pode exigir split entre controle continuo e readiness de auditoria externa.

## Proximo Ganho Material

Para realmente melhorar mais 50% na proxima rodada, o passo correto nao e repetir este mapa. E adicionar:

1. matriz `Time -> Atividade -> Sistema -> Evidencia -> KPI -> SLA -> Owner`
2. overlay setorial explicito para `fintech`, `financeiro tradicional`, `RH` e `auditoria`
3. novas skills de segunda camada: `finops`, `iam-operations`, `dataops`, `fraud-ops`, `hr-systems-ops`
