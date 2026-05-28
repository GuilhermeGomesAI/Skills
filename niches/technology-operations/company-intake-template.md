# Technology Operations - Company Intake Template

## Objetivo

Converter o onboarding de uma empresa em um formulario unico, preenchivel e auditavel. Este documento responde a pergunta "qual informacao minima uma empresa precisa entregar para o modelo sair de teoria e entrar em calibracao real".

Usar [company-onboarding-evidence-pack.md](company-onboarding-evidence-pack.md) para a logica dos pacotes.
Usar [evidence-promotion-rules.md](evidence-promotion-rules.md) para decidir o que ja pode subir de estado.
Usar [sector-discovery-questionnaire.md](sector-discovery-questionnaire.md) quando for necessario aprofundar por setor.

## Instrucoes

- preencher com fatos, nao com aspiracao
- sempre que possivel, anexar fonte, link, ticket, dashboard, log ou owner atual
- se um campo nao existir hoje, marcar `nao existe`
- se o campo existir, mas a empresa nao souber responder, marcar `nao conhecido`

## Bloco 1. Identificacao Basica

| Campo | Obrigatorio | Resposta |
|---|---|---|
| nome da empresa | sim | |
| setor principal | sim | |
| subtipo | nao | |
| pais ou regulacao dominante | nao | |
| sponsor executivo | sim | |
| owner operacional deste intake | sim | |

## Bloco 2. Jornadas Criticas

Preencher de 3 a 5 jornadas.

| Jornada | Impacto se parar por 30 min | Impacto se parar por 4h | Janela sensivel | Owner atual | Precisa de 24/7? |
|---|---|---|---|---|---|
| | | | | | |
| | | | | | |
| | | | | | |

## Bloco 3. Sistemas Criticos

Preencher ao menos 10 quando houver.

| Sistema | Categoria | Jornada suportada | Owner atual | Time atual | Criticidade | Observacoes |
|---|---|---|---|---|---|---|
| | | | | | | |
| | | | | | | |
| | | | | | | |

Categorias esperadas:
- cloud
- banco
- CRM
- billing/ERP
- IAM
- ITSM
- observabilidade
- HRIS
- data platform
- reporte regulatorio

## Bloco 4. Incidentes e Falhas Recentes

Preencher os 5 eventos mais relevantes dos ultimos 90 dias.

| Data | Tipo | Jornada afetada | Impacto | Time lider | Causa conhecida? | Handoff que falhou? | Remediacao abriu? |
|---|---|---|---|---|---|---|---|
| | | | | | | | |
| | | | | | | | |
| | | | | | | | |

Tipos esperados:
- incidente
- falha de release
- restore
- excecao de controle
- quebra de onboarding/offboarding
- falha de billing/reconciliacao

## Bloco 5. Filas e Backlogs Criticos

| Fila | Owner atual | Aging medio | Principal tipo de item | Gargalo percebido | SLA atual |
|---|---|---|---|---|---|
| | | | | | |
| | | | | | |
| | | | | | |

## Bloco 6. Cobertura e On-call

| Dominio | Existe cobertura fora de horario? | Formato | Quem responde primeiro | Escalacao existe? | Observacoes |
|---|---|---|---|---|---|
| confiabilidade | | | | | |
| seguranca | | | | | |
| service desk/triage | | | | | |
| banco/dados | | | | | |
| business systems | | | | | |
| RH/people ops | | | | | |

Formatos esperados:
- `24x7-primary`
- `24x7-escalation`
- `extended-business-hours`
- `business-hours`
- `nao existe`

## Bloco 7. Identidade e People Lifecycle

| Campo | Obrigatorio | Resposta |
|---|---|---|
| existe fluxo formal de joiner/mover/leaver? | sim | |
| existe recertificacao periodica? | sim | |
| stale access conhecido? | nao | |
| onboarding/offboarding depende de RH + IAM + sistema? | sim | |
| houve falha recente de desligamento, acesso ou folha? | nao | |

## Bloco 8. Dados, Billing e Financeiro

| Campo | Obrigatorio | Resposta |
|---|---|---|
| existem pipelines criticos de dados? | sim | |
| existem datasets sem owner claro? | nao | |
| existe billing/ERP critico para operacao? | nao | |
| existe backlog de reconciliacao ou breaks? | nao | |
| cloud spend esta alocado por servico ou produto? | nao | |

## Bloco 9. Controle e Regulatorio

| Campo | Obrigatorio | Resposta |
|---|---|---|
| existe control map formal? | nao | |
| existem excecoes vencidas em aberto? | nao | |
| quais relatorios regulatorios sao criticos? | nao | |
| evidencia nasce do processo ou e reconstruida? | sim | |
| existe janela regulatoria com retrabalho recorrente? | nao | |

## Bloco 10. Topologia Atual

| Campo | Obrigatorio | Resposta |
|---|---|---|
| numero de squads de produto | nao | |
| shared services atuais | nao | |
| chapters existentes | nao | |
| dominios claramente centralizados | nao | |
| dominios claramente embutidos | nao | |
| principais dependencias de individuos chave | nao | |

## Bloco 11. Dor Declarada Pela Empresa

| Pergunta | Resposta |
|---|---|
| qual problema operacional mais caro hoje? | |
| qual time mais sobrecarregado hoje? | |
| qual jornada mais exposta hoje? | |
| onde a empresa acha que precisa de time novo? | |
| onde a empresa pode estar pedindo time novo sem precisar? | |

## Bloco 12. Evidencias Anexadas

| Tipo de evidencia | Existe? | Link ou referencia | Observacoes |
|---|---|---|---|
| organograma | | | |
| calendario de on-call | | | |
| incident log | | | |
| control map | | | |
| exception log | | | |
| top sistemas | | | |
| billing/showback | | | |
| backlog aging | | | |

## Checklist Final

- jornadas criticas preenchidas
- top sistemas com owner atual
- pelo menos 5 eventos recentes
- cobertura atual informada
- principal dor operacional declarada
- pelo menos 3 artefatos anexados ou explicitamente ausentes

## Leitura Critica

- este template nao substitui discovery; ele elimina discovery frouxo
- se a empresa nao consegue preencher os blocos basicos, isso ja e evidencia forte de maturidade baixa
- template preenchido sem anexos ou owners claros ainda nao sustenta promocao forte de estado

## Melhoria Sobre A Rodada Anterior

- antes havia pacotes de onboarding, mas ainda nao em formato operacional unico
- agora existe um intake preenchivel que qualquer empresa pode usar para entrar no modelo
