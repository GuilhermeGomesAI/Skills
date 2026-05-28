# Technology Operations - Journey Activity Validation Map

## Objetivo

Ligar jornadas criticas, atividades operacionais, evidencias de coleta e tipo de pressao estrutural em um unico mapa. Este documento responde a pergunta "qual atividade prova qual jornada e quando a pressao observada e de fila, de boundary ou de coverage".

Usar [journey-team-coverage-map.md](journey-team-coverage-map.md) para a leitura por jornada.
Usar [activity-ownership-ledger.md](activity-ownership-ledger.md) para a leitura por atividade.
Usar [activity-proof-and-pressure-matrix.md](activity-proof-and-pressure-matrix.md) para a prova minima por atividade.
Usar [activity-validation-checklists.md](activity-validation-checklists.md) para a coleta real.
Usar [journey-gap-decision-matrix.md](journey-gap-decision-matrix.md) quando a jornada apontar vacuo que pode virar especializacao ou terceira camada.

## Regra Central

- jornada sem atividade critica mapeada vira discurso
- atividade sem jornada clara vira toil ou operacao que ninguem conecta ao negocio
- a pressao precisa ser classificada antes de qualquer resposta estrutural:
  - `fila`: o trabalho existe, mas envelhece ou acumula
  - `boundary`: a atividade acontece, mas passa errada entre donos
  - `coverage`: a atividade e legitima, mas a disponibilidade prometida nao bate com a capacidade

## 1. Mapa Jornada -> Atividade -> Evidencia -> Pressao

| Jornada | Atividades que provam a jornada | Checklist ou evidencia principal | Pressao dominante mais provavel | Primeira decisao correta | O que ainda nao deve ser afirmado cedo demais |
|---|---|---|---|---|---|
| disponibilidade de servico ou transacao critica | classificar incidente critico, revisar alertas/SLO, comandar incidente maior, provar restore/recovery | tickets criticos, incidentes P1/P0, SLO vivo, restore drill | `coverage` primeiro; depois `boundary` | validar jornada, on-call e owner antes de discutir novo dominio | que qualquer degradacao financeira ja prova `payments-operations` |
| ciclo de identidade e acesso sensivel | conceder acesso privilegiado, revogar acesso em offboarding, triagem de alerta de seguranca | concessoes recentes, desligamentos, recertificacao, stale access, alertas IAM | `boundary` primeiro; depois `fila` | corrigir ciclo JML e fronteira `SEC/IAM/HRO` | que `iam-operations` ja saiu de `R1` |
| onboarding/offboarding e people lifecycle | revogar acesso em offboarding, manter integridade de approval flow, fechar excecao de controle | desligamentos, falhas RH-IAM-folha, systems RH e owners atuais | `boundary` primeiro; depois `coverage` em janelas criticas | separar falha de processo de falha sistemica | que o problema ja exige `hr-systems-ops` proprio |
| CRM, aprovacoes e confianca de reporting | manter integridade de approval flow, reconciliar confianca de report, refresh de evidencias | bypasses, divergencias entre report e operacao, owners de processo | `fila` e `boundary` | segmentar backlog de `BSR` por jornada antes de split grande | que qualquer dor administrativa ja prova `finance-systems-ops` |
| trilha de evidencias e reporte regulatorio | refresh de evidencias, fechar excecao de controle, reconciliar confianca de report, operar falha de pipeline critico | evidence packs, excecoes, fontes de numero, janela regulatoria | `boundary` primeiro; `fila` se houver fechamento recorrente | separar controle, producao do numero e entrega regulatoria | que `CAA` sozinho cobre operacao regulatoria recorrente |
| pipeline de dado e dataset critico | operar falha de pipeline critico, governar migracao/schema, reconciliar confianca de report | falhas de pipeline, owner de dataset, impacto no consumo | `boundary` primeiro; `fila` se o backlog tecnico repetir | separar store, pipeline e consumo antes de falar em `dataops` | que qualquer incidente de dado ja legitima celula propria |
| billing, cobranca e reconciliacao financeira | reconciliar confianca de report, manter integridade de approval flow, fechar excecao de controle | breaks, divergencias, backlog de billing/ERP, owner atual | `fila` primeiro; depois `boundary` | provar stack financeira e backlog proprio antes de split | que billing/ERP ja e dominio proprio sem prova de jornada distinta |
| fraude e perda operacional | triagem de alerta de seguranca, decisao manual de fraude, classificar incidente/transacao critica | fila manual, chargeback, perda, falso positivo, owners de decisao | `fila` primeiro; depois `coverage` em jornada sensivel | separar fraude de seguranca infra e de SRE | que `fraud-ops` ja precisa de celula dedicada sem prova de caso |

## 2. Como Ler O Tipo De Pressao

| Tipo de pressao | Sinais tipicos | Erro comum | Resposta correta |
|---|---|---|---|
| `fila` | aging alto, backlog repetitivo, reabertura, queue manual | pedir hiring antes de segmentar a fila | separar por jornada, prioridade e dono |
| `boundary` | reroute, owner difuso, handoff falho, provas que nascem em times errados | abrir novo time para esconder conflito de ownership | corrigir contrato, `RACI` e dono temporario |
| `coverage` | promessa `24x7` sem escala real, on-call saturado, jornada critica sem resposta adequada | declarar plantao maior sem provar jornada | revisar promessa, cobertura e uso real antes de reforcar escala |

## 3. O Que Cada Jornada Pode Destravar

| Jornada validada com evidencia suficiente | Decisao que pode ser destravada |
|---|---|
| disponibilidade de servico ou transacao critica | calibrar `RMI`, `SMO`, `CPO`, `DDR` e discutir `24x7` com menos chute |
| identidade e acesso sensivel | subir conversa de `iam-operations` de readiness para ativacao potencial |
| people lifecycle | decidir se a dor e de `HRO`, `IAM`, `BSR` ou apenas de processo manual |
| CRM, approvals e reporting | segmentar `BSR` ou segurar candidatura financeira cedo demais |
| trilha de evidencias e reporte regulatorio | distinguir `CAA` forte de operacao regulatoria propria |
| pipeline e dataset critico | decidir se a dor e de `DDR`, `DOP` ou consumo mal ownershipado |
| billing e reconciliacao financeira | distinguir reforco em `BSR` de vacuo real de `finance-systems-ops` ou `reconciliation-ops` |
| fraude e perda operacional | decidir se `FRO` sobe de `R1` ou continua embutido |

## 4. Inconsistencias Que Este Mapa Expõe Melhor

- a mesma jornada pode parecer problema de volume quando na verdade e conflito de ownership
- a mesma atividade pode parecer madura porque tem checklist, mas ainda nao ter jornada real associada
- varios pedidos de novo time podem nascer de `BSR` mal segmentado e nao de dominio novo legitimo
- `24x7` pode parecer questao de staffing quando a jornada ainda nem foi comprovada

## Leitura Critica

- a thread agora consegue ligar melhor negocio, atividade e decisao estrutural
- isso melhora muito a honestidade do piloto porque reduz o risco de coletar evidencias boas para a jornada errada
- o principal limite continua o mesmo: o mapa esta pronto para validacao, mas ainda nao substitui uma empresa real com tickets, sistemas e jornadas observadas

## Melhoria Sobre A Rodada Anterior

- antes a thread sabia pedir evidencia por atividade, mas ainda nao mostrava com clareza qual jornada cada coleta realmente validava
- agora ela tambem distingue melhor se a pressao observada e de fila, de boundary ou de coverage
- isso aproxima a coleta do piloto das decisoes estruturais que realmente importam
