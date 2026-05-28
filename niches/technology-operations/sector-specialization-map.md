# Technology Operations - Sector Specialization Map

## Objetivo

Adicionar a segunda camada do modelo operacional: times especializados que surgem quando a camada horizontal deixa de dar conta do risco, do volume, da regulacao ou da criticidade do negocio.

Este documento responde a pergunta "quando um tema deixa de ser responsabilidade difusa entre times horizontais e passa a exigir uma celula propria".

## Regra De Especializacao

Criar um time especializado quando pelo menos 3 das condicoes abaixo aparecem ao mesmo tempo:

1. risco regulatorio alto
2. volume operacional recorrente
3. necessidade de decisao especializada e frequente
4. dependencia de evidencias formais ou trilha de aprovacao
5. alto custo de erro financeiro, reputacional ou de disponibilidade
6. backlogs crescentes que nao cabem nos times horizontais

Se apenas 1 ou 2 condicoes aparecem, a recomendacao inicial e operar como funcao embutida ou chapter dentro do time horizontal mais proximo.

## Especializacoes Prioritarias

### 1. FinOps

**Quando virar time proprio**
- cloud spend material para margem ou EBITDA
- produto com custo por transacao ou por cliente muito sensivel
- conflitos recorrentes entre performance, resiliencia e custo
- necessidade de chargeback/showback confiavel

**Pode comecar embutido em**
- `Cloud and Platform Operations`
- `Technology Control Tower`

**Missao**
Transformar custo de tecnologia em variavel operacional governavel, nao em surpresa contabil.

**Atividades**
- alocacao de custo por produto, squad, ambiente ou cliente
- budget tracking e forecasting de cloud/SaaS
- deteccao de desperdicio estrutural
- revisao de reservas, commitments e sizing
- reconciliacao entre custo tecnico e consumo de negocio

**Entradas tipicas**
- billing exports
- tags e account structures
- dashboards de consumo
- roadmap de crescimento
- incidentes de capacity e scaling

**Saidas**
- mapa de custo por ownership
- backlog de otimizacao
- alertas de anomalia de gasto
- forecast de custo

**Evidencias esperadas**
- chargeback/showback report
- taxonomy de tags
- trilha de decisoes de custo
- casos de reducao ou desvio controlado

**KPIs**
- percentual de custo alocado
- gasto sem owner
- savings realizados vs estimados
- desvio de forecast

**Cobertura**
- `business-hours` com alertas automatizados

**Anti-patterns**
- reduzir custo quebrando resiliencia
- discutir custo sem ownership por servico
- tratar FinOps como tarefa financeira e nao operacional

### 2. IAM Operations

**Quando virar time proprio**
- muitos sistemas e identidades com regras diferentes
- acessos privilegiados sensiveis
- alta pressao de auditoria ou segregacao de funcao
- onboarding/offboarding ou recertificacao com alto volume

**Pode comecar embutido em**
- `Security Operations`
- `Cloud and Platform Operations`
- `Controls and Audit Assurance`

**Missao**
Garantir que identidade e acesso tenham ciclo de vida, trilha e ownership reais.

**Atividades**
- joiner/mover/leaver
- recertificacao periodica
- controle de privilegio
- gestao de contas compartilhadas e de servico
- revisao de segregacao de funcao

**Entradas tipicas**
- RH master data
- tickets de acesso
- diretory services
- IAM consoles
- findings de auditoria

**Saidas**
- access review packs
- backlog de cleanup
- mapa de excecoes de privilegio
- indicadores de stale access

**Evidencias esperadas**
- aprovacao de acesso
- recertificacao assinada
- expiracao de excecao
- trilha de offboarding

**KPIs**
- acessos stale
- tempo de revogacao
- contas compartilhadas abertas
- excecoes vencidas

**Cobertura**
- `extended-business-hours` com escalacao para incidentes

**Anti-patterns**
- IAM pulverizado entre times sem dono
- acessos aprovados por email sem trilha
- contas de servico sem owner

### 3. DataOps

**Quando virar time proprio**
- multiplos pipelines de dados com alto impacto
- confianca em dado virando risco de negocio
- dependencia de janelas, qualidade e lineage
- conflitos entre analytics, operacional e compliance

**Pode comecar embutido em**
- `Data and Database Reliability`
- `Platform Engineering`

**Missao**
Manter o fluxo de dados operavel, confiavel e observavel de ponta a ponta.

**Atividades**
- monitoracao de pipelines e jobs
- data quality controls
- lineage e ownership de datasets criticos
- runtime support de ingestao e transformacao
- orquestracao de janelas e dependencias de dado

**Entradas tipicas**
- schedulers
- pipelines
- quality checks
- incidents de dados
- dependencias de BI, ML ou operacao

**Saidas**
- backlog de qualidade e lineage
- alertas de falha de pipeline
- mapa de datasets criticos
- plano de remediation de dado

**Evidencias esperadas**
- logs de pipeline
- quality scorecards
- owner por dataset
- historico de falhas e recovery

**KPIs**
- success rate de pipelines
- datasets sem owner
- incidentes de dado por consumidor
- MTTR de falha de pipeline

**Cobertura**
- `24x7-escalation` para pipelines criticos

**Anti-patterns**
- data engineering sem operacao de dados
- dado critico sem SLA e sem lineage
- job “verde” com qualidade “vermelha”

### 4. Fraud Ops

**Quando virar time proprio**
- transacao financeira ou onboarding com risco de fraude
- alto volume de alertas ou casos manuais
- perda financeira relevante ou risco regulatorio
- necessidade de decisao humana frequente em risco

**Pode comecar embutido em**
- `Security Operations`
- `Business Systems and Revenue Operations`
- `Controls and Audit Assurance`

**Missao**
Operar deteccao, revisao e escalacao de fraude sem travar o negocio ou normalizar perda.

**Atividades**
- triagem de casos
- definicao de regras e limiares com o negocio
- escalacao de fraude confirmada
- revisao de falsos positivos e falsos negativos
- reconciliação entre risco, friccao e perda

**Entradas tipicas**
- alertas de risco
- transacoes
- comportamento de usuario
- chargebacks
- revisoes manuais

**Saidas**
- case queue
- tuning backlog
- relatorio de perdas e friccao
- recomendacoes de regra

**Evidencias esperadas**
- case history
- rational de decisao
- trilha de bloqueio/liberacao
- taxa de perda por tipologia

**KPIs**
- fraude detectada vs perda
- falso positivo
- tempo de decisao de caso
- valor perdido por atraso

**Cobertura**
- `24x7-primary` em operacoes de pagamento; `extended-business-hours` em menor criticidade

**Anti-patterns**
- regra de fraude sem owner
- secops tentando operar fraude sozinho
- bloquear cliente legitimo sem trilha e sem learning loop

### 5. HR Systems Ops

**Quando virar time proprio**
- multiplos sistemas de RH, folha, beneficios ou talento
- people data com alta sensibilidade
- onboarding/offboarding com forte dependencia sistemica
- erros operacionais de RH afetando folha, acesso ou compliance

**Pode comecar embutido em**
- `Business Systems and Revenue Operations`
- `Controls and Audit Assurance`
- `IAM Operations`

**Missao**
Operar sistemas de RH com confiabilidade, privacidade e trilha de aprovacao adequadas.

**Atividades**
- governanca de processos em sistemas de RH
- integrações entre RH, IAM, folha e beneficios
- quality checks de people data
- exceptions management em folha e admissao/desligamento
- suporte a mudancas sistemicas de RH

**Entradas tipicas**
- eventos de RH
- sistemas de folha
- tickets de people ops
- logs de integracao
- findings de privacidade e auditoria

**Saidas**
- backlog de correcoes de processo
- trilha de integrações criticas
- mapa de approvals sensiveis
- indicadores de erro operacional

**Evidencias esperadas**
- aprovacao de mudanca
- reconciliacao de integracao
- logs de onboarding/offboarding
- trilha de alteracao de people data

**KPIs**
- falhas de integracao RH-IAM
- erros de folha por causa sistemica
- pendencias de onboarding/offboarding
- incidentes com people data

**Cobertura**
- `business-hours` com escalacao em janela de folha ou desligamento critico

**Anti-patterns**
- sistemas de RH tratados como backoffice sem risco operacional
- desligamento sem revogacao coordenada
- people data espalhado em planilhas paralelas

## Blueprint Por Setor

### Fintech

**Times horizontais obrigatorios**
- Technology Control Tower
- Cloud and Platform Operations
- Release and Delivery Engineering
- Reliability and Major Incident
- Security Operations
- Business Systems and Revenue Operations
- Controls and Audit Assurance

**Especializacoes que tendem a virar obrigatorias**
- `finops`
- `fraud-ops`
- `iam-operations`
- `dataops` se houver produto data-heavy

**Pergunta critica**
- a empresa esta operando risco financeiro com times genericos demais?

### Financeiro Tradicional

**Times horizontais obrigatorios**
- os 10 da camada base, com peso maior em controles, service management e business systems

**Especializacoes que tendem a virar obrigatorias**
- `iam-operations`
- `finops`
- `hr-systems-ops`

**Pergunta critica**
- trilha de aprovacao e segregacao de funcao sao de processo real ou apenas declaracao de politica?

### RH / People-heavy

**Times horizontais obrigatorios**
- Business Systems
- Controls and Audit
- Security Operations
- Workforce and Operating Model

**Especializacoes que tendem a virar obrigatorias**
- `hr-systems-ops`
- `iam-operations`

**Pergunta critica**
- onboarding/offboarding e folha dependem de operacao manual demais?

### Auditoria Intensiva

**Times horizontais obrigatorios**
- Technology Control Tower
- Controls and Audit Assurance
- Release and Delivery Engineering
- Service Management Office

**Especializacoes que tendem a virar obrigatorias**
- `iam-operations`
- `dataops` se os dados sustentam evidencia regulatoria

**Pergunta critica**
- a evidencia nasce do processo ou esta sendo remendada depois?

## Matriz De Decisao: Time Proprio Ou Nao

| Especializacao | Pode nascer embutida? | Gatilho para virar time proprio |
|---|---|---|
| `finops` | sim | custo sem owner, margem sensivel, forecast ruim, guerra recorrente entre custo e resiliencia |
| `iam-operations` | sim | recertificacao pesada, privilegio sensivel, auditoria forte, alto volume de joiner/mover/leaver |
| `dataops` | sim | pipelines criticos, baixa confianca no dado, consumidores multiplos, falhas recorrentes |
| `fraud-ops` | raramente | perda financeira, review manual constante, falso positivo alto, pressao regulatoria |
| `hr-systems-ops` | sim | erros de folha, falhas de onboarding/offboarding, people data sensivel, multiplos sistemas |

## Critica Construtiva Ao Modelo Anterior

- O modelo anterior explicava bem a camada horizontal, mas ainda deixava a especializacao como nota de rodape.
- Isso era insuficiente para o que voce pediu, porque empresas financeiras, fintech, RH e auditoria nao operam bem apenas com times horizontais.
- A melhoria desta rodada e justamente tornar explicito quando a organizacao precisa sair da generalidade e criar ownership especializado.

## Proximo Ganho Material

Esta camada de especializacao agora deve ser lida junto com:

1. [process-raci-matrix.md](process-raci-matrix.md) para ownership por processo critico
2. [24x7-severity-blueprint.md](24x7-severity-blueprint.md) para acionamento e cobertura por severidade
3. [implementation-phases.md](implementation-phases.md) para sequenciar implantacao entre `MVP operacional`, `escala controlada` e `operacao regulada`
