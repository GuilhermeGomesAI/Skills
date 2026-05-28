# Technology Operations - Company Onboarding Evidence Pack

## Objetivo

Transformar a calibracao de uma empresa real em coleta estruturada e finita. Este documento responde a pergunta "quais artefatos minimos precisam entrar para o modelo sair de `E3` sem discovery disperso".

Usar [evidence-debt-register.md](evidence-debt-register.md) para a prioridade das lacunas.
Usar [sector-discovery-questionnaire.md](sector-discovery-questionnaire.md) para as perguntas por setor.
Usar [company-calibration-checklist.md](company-calibration-checklist.md) para a lista completa de contexto.
Usar [trigger-threshold-matrix.md](trigger-threshold-matrix.md) para ligar a coleta a decisao operacional.

## Regra De Uso

- coletar por pacote, nao por curiosidade
- cada pacote precisa ter owner de entrega, fonte, data e cobertura setorial
- se um pacote vier incompleto, marcar explicitamente o que continua em `E3`
- nao compensar ausencia de artefato com opiniao de stakeholder

## Pacotes Prioritarios

### Pacote 1. Jornadas Criticas e Impacto

| Item | Fonte esperada | Owner de entrega | O que destrava |
|---|---|---|---|
| 3 a 5 jornadas criticas por setor | lideranca operacional, service map, processo de negocio | `TCT` ou sponsor da operacao | severidade real, `24x7-primary`, prioridade de remediation |
| impacto por jornada | receita, risco, compliance, operacao | dono da jornada | ordem correta de cobertura |
| horario sensivel por jornada | on-call atual, horario de cliente, janela regulatoria | `WOM` com donos da jornada | desenho de cobertura |

### Pacote 2. Inventario de Sistemas e Ownership

| Item | Fonte esperada | Owner de entrega | O que destrava |
|---|---|---|---|
| top 10 sistemas criticos | arquitetura, CMDB, owners atuais | `TCT` | boundary real entre times |
| owner atual por sistema | liderancas e admins das plataformas | dono do dominio | evita ownership ficticio |
| dependencias entre sistemas | mapas, runbooks, postmortems | `RMI` e arquitetos | coverage por jornada |

### Pacote 3. Historico Operacional Recente

| Item | Fonte esperada | Owner de entrega | O que destrava |
|---|---|---|---|
| 5 incidentes ou falhas recentes | incident log, tickets, postmortems | `RMI` ou `SMO` | atividade em andamento real, MTTR, handoff quebrado |
| 5 excecoes ou findings recentes | exception log, auditoria, change failures | `CAA` | raiz de controle e governance |
| backlog aging das filas criticas | ITSM, queues, dashboards | `SMO` | gargalo real e prioridade de capacidade |

### Pacote 4. Topologia Atual de Times e Cobertura

| Item | Fonte esperada | Owner de entrega | O que destrava |
|---|---|---|---|
| squads, shared services e chapters atuais | organograma, operating model docs | `WOM` | split ou fusao com base real |
| on-call atual e horarios | schedules, rota, terceirizacao | `RMI`, `SEC`, `SMO` | prova de `24x7` real vs desejado |
| dependencia de individuos chave | incident reviews, entrevistas, load reports | `WOM` com `TCT` | risco de heroismo |

### Pacote 5. Identidade, Acesso e People Lifecycle

| Item | Fonte esperada | Owner de entrega | O que destrava |
|---|---|---|---|
| fluxo atual de JML | RH, IAM, tickets | `IAM` ou `SEC` | `iam-operations` |
| stale access, privilegio e excecoes | recertificacao, access reviews | `CAA` com donos de sistema | segregacao real |
| onboarding/offboarding com acoplamento sistemico | HRIS, IAM, folha, tickets | `HRO` ou `BSR` | `hr-systems-ops` |

### Pacote 6. Dados, Billing e Financeiro

| Item | Fonte esperada | Owner de entrega | O que destrava |
|---|---|---|---|
| pipelines e datasets criticos | data platform, BI, engineering | `DOP` ou `DDR` | `dataops` |
| billing, ERP, cobranca e reconciliacao | finance systems, reports, owners | `BSR` ou sponsor financeiro | candidatos financeiros de terceira camada |
| custo cloud e alocacao atual | billing exports, tags, showback | `CPO` | `finops` |

### Pacote 7. Regulatorio e Evidencia

| Item | Fonte esperada | Owner de entrega | O que destrava |
|---|---|---|---|
| relatorios regulatórios relevantes | compliance, control office, negocio | `CAA` | `regulatory-reporting-ops` ou reforco em `CAA`/`DOP` |
| janelas de entrega e atraso historico | calendario regulatorio, issues | donos do reporte | peso real do dominio |
| evidencia nativa vs reconstruida | control map, sample packs | `CAA` | diferenca entre controle e operacao de reporte |

## Ordem Recomendada De Coleta

1. jornadas criticas e impacto
2. inventario de sistemas e ownership
3. historico operacional recente
4. topologia atual de times e cobertura
5. identidade e people lifecycle
6. dados, billing e financeiro
7. regulatorio e evidencia

## Pacotes Minimos Por Tipo De Empresa

### Fintech

- pacotes `1`, `2`, `3`, `4`, `6`
- complementar com fraude se houver decisao humana recorrente

### Financeiro Tradicional

- pacotes `1`, `2`, `3`, `4`, `5`, `7`

### RH / People-heavy

- pacotes `1`, `2`, `4`, `5`

### Auditoria Intensiva

- pacotes `1`, `2`, `3`, `7`

## Sinais De Coleta Fraca

- jornada descrita sem impacto de negocio
- sistema listado sem owner
- incidente sem causa, timeline ou acao estrutural
- on-call declarado sem agenda ou escala real
- pacote regulatorio com evidência, mas sem processo de producao

## Leitura Critica

- a thread agora nao depende mais de discovery aberto para sair de `E3`
- o principal risco continua sendo aceitar pacote parcial como se fosse suficiente
- coleta ruim nao melhora o modelo; so adiciona ruido com aparencia de precisao

## Melhoria Sobre A Rodada Anterior

- antes a divida de evidência estava priorizada, mas ainda nao empacotada
- agora existe um onboarding finito, orientado a decisao e a jornada critica
- isso reduz muito a chance de discovery caro e improdutivo
