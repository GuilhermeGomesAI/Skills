# Technology Operations - Activity Validation Checklists

## Objetivo

Transformar a prova minima das atividades em checklists reais de coleta para piloto. Este documento responde a pergunta "quais evidencias pedir para cada atividade critica e quando essa coleta ja e suficiente para destravar decisao de cobertura, topologia ou especializacao".

Usar [activity-proof-and-pressure-matrix.md](activity-proof-and-pressure-matrix.md) para saber a prova minima por atividade.
Usar [company-intake-template.md](company-intake-template.md) para a coleta estruturada da empresa.
Usar [company-onboarding-evidence-pack.md](company-onboarding-evidence-pack.md) para a ordem de pacotes.
Usar [pilot-readiness-gate.md](pilot-readiness-gate.md) para saber o nivel minimo de entrada.
Usar [pilot-steering-board.md](pilot-steering-board.md) para decidir o que fazer com a evidencia coletada.

## Regra De Uso

- cada checklist serve para validar atividade, nao para agradar auditoria
- se a empresa nao conseguir entregar um item basico, isso e evidencia operacional, nao falha do checklist
- a coleta deve registrar `existe`, `nao existe`, `nao conhecido` ou `existe mas sem owner`
- sem owner, data e fonte, a evidencia nao sobe acima de `E3`

## 1. Checklists Das Atividades Base

### Intake e classificacao de incidente critico

**Coletar**
- 5 tickets recentes com severidade
- regra atual de classificacao
- 3 exemplos de reroute ou reabertura
- owner atual da fila

**Suficiente para sair de `E3` quando**
- houver pelo menos 3 tickets com severidade, impacto e owner inicial claros
- houver pelo menos 1 exemplo de classificacao corrigida ou contestada

**Destrava**
- review real de `SMO`
- qualidade do handoff `SMO -> RMI`
- necessidade ou nao de intake especializado

**Se faltar**
- claims de fila madura e SLA de triagem continuam fracos

### Arbitragem de ownership difuso

**Coletar**
- 3 casos recentes de item sem owner claro
- backlog estrutural atual
- forum ou rito onde esse owner foi decidido
- dono atual do mapa de ownership

**Suficiente para sair de `E3` quando**
- houver pelo menos 2 casos com decisao registrada de owner final
- backlog estrutural tiver dono e prioridade observaveis

**Destrava**
- credibilidade do `TCT`
- necessidade de split de dominio versus clarificacao de boundary

**Se faltar**
- qualquer discurso forte sobre ownership continua aspiracional

### Revisao de alertas e SLO

**Coletar**
- 3 servicos ou jornadas criticas com SLO atual
- 10 alertas recentes com resultado da triagem
- 2 runbooks realmente usados
- escala atual de on-call

**Suficiente para sair de `E3` quando**
- ao menos 1 jornada critica tiver SLO com fonte viva
- ao menos 5 alertas recentes mostrarem ruido versus acao real

**Destrava**
- calibracao de `RMI`
- discussao honesta sobre `24x7`
- necessidade real de toil reduction

**Se faltar**
- SLO continua sendo linguagem de desenho, nao prova operacional

### Comando de incidente maior

**Coletar**
- 2 incidentes P1/P0 recentes
- timeline ou postmortem
- comunicacao usada
- owner de recovery e remediacao

**Suficiente para sair de `E3` quando**
- ao menos 1 incidente mostrar dono, mitigacao e follow-up estruturado

**Destrava**
- qualidade real de comando
- necessidade de reforco de cobertura
- pressao verdadeira sobre `RMI`

**Se faltar**
- a empresa pode estar chamando qualquer reuniao de war room

### Readiness de release e change emergencial

**Coletar**
- 2 releases relevantes recentes
- 1 caso de rollback, go/no-go ou change emergencial
- checklist atual de readiness
- aprovadores e criterio usados

**Suficiente para sair de `E3` quando**
- ao menos 1 release mostrar gate, rollback path e observabilidade minima
- ao menos 1 excecao mostrar trilha de decisao real

**Destrava**
- maturidade de `RDE`
- diferenca entre throughput e burocracia
- necessidade de chapter mais forte

**Se faltar**
- qualquer claim sobre governanca de release continua parcial

### Provisionamento padrao e prova de recovery

**Coletar**
- 3 provisionamentos recentes
- 1 restore drill ou prova de recovery
- excecoes de infraestrutura abertas
- dono atual dos templates e guardrails

**Suficiente para sair de `E3` quando**
- ao menos 1 provisionamento mostrar template, owner e excecao tratada
- ao menos 1 restore test tiver tempo, escopo e resultado

**Destrava**
- leitura real de `CPO` e `DDR`
- necessidade de reforco em paved roads
- discurso de recovery confiavel

**Se faltar**
- recovery continua sendo promessa

### Triagem e containment de seguranca

**Coletar**
- 5 alertas de seguranca recentes
- 1 caso de containment com impacto operacional
- owner atual da triagem
- fontes principais de log

**Suficiente para sair de `E3` quando**
- ao menos 3 alertas mostrarem classificacao, acao e destino claros
- ao menos 1 containment mostrar blast radius e aprovador

**Destrava**
- boundary entre `SEC`, `RMI`, `IAM` e `FRO`
- necessidade de cobertura dedicada

**Se faltar**
- secops pode parecer ativo sem realmente ser rastreavel

### Acesso privilegiado e offboarding

**Coletar**
- 3 concessoes recentes de acesso privilegiado
- 2 desligamentos recentes
- evidencias de expiracao e recertificacao
- owner atual do fluxo JML

**Suficiente para sair de `E3` quando**
- ao menos 1 concessao mostrar justificativa, owner e expiracao
- ao menos 1 desligamento mostrar revogacao reconciliada

**Destrava**
- estado de `iam-operations`
- peso real de `hr-systems-ops`
- pressure real de auditoria e segregacao

**Se faltar**
- `IAM` continua corretamente preso em `R1`

### Migracao, schema e falha de pipeline

**Coletar**
- 2 mudancas de schema ou migracao recentes
- 2 falhas de pipeline com impacto
- owner atual do dataset ou store
- rollback path ou recovery usado

**Suficiente para sair de `E3` quando**
- ao menos 1 mudanca mostrar rollback claro
- ao menos 1 falha de pipeline mostrar impacto no consumo e owner do dado

**Destrava**
- diferenca entre `DDR` e `DOP`
- necessidade real de `dataops`

**Se faltar**
- problema de dado continua misturado entre banco, pipeline e BI

### Approval flow e confianca de report

**Coletar**
- 3 aprovacoes fora do fluxo ou contestadas
- 2 divergencias entre report e operacao
- owner atual do processo
- sistemas usados no fluxo

**Suficiente para sair de `E3` quando**
- ao menos 1 bypass mostrar compensacao ou ausencia dela
- ao menos 1 divergencia mostrar fonte, owner e acao corretiva

**Destrava**
- necessidade de segmentar `BSR`
- candidaturas a `finance-systems-ops` ou `regulatory-reporting-ops`

**Se faltar**
- `BSR` continua como risco estrutural pouco comprovado

### Evidence refresh e fechamento de excecao

**Coletar**
- 3 evidencias criticas com data e owner
- 3 excecoes abertas, incluindo pelo menos 1 vencida se existir
- control map atual
- owner do processo controlado

**Suficiente para sair de `E3` quando**
- ao menos 1 evidencia mostrar origem nativa do processo
- ao menos 1 excecao mostrar compensacao, prazo e fechamento ou escalation

**Destrava**
- maturidade real de `CAA`
- diferenca entre controle vivo e compliance decorativo

**Se faltar**
- claims de auditoria forte continuam cosméticos

### Carga, cobertura e decisao de especializacao

**Coletar**
- escala de on-call atual
- backlog aging por dominio
- dependencia de individuos-chave
- pedidos recentes de time novo ou fila nova

**Suficiente para sair de `E3` quando**
- houver evidência observavel de coverage real
- houver ao menos 1 exemplo de pressao por especializacao com volume ou impacto associados

**Destrava**
- conversa honesta de `WOM`
- chapter versus fila dedicada versus novo time

**Se faltar**
- qualquer discussao de staffing continua fraca por definicao

## 2. Checklists Das Atividades Especializadas

| Especializacao | Coletar primeiro | Evidencia minima para subir a conversa | O que ainda nao deve ser afirmado sem isso |
|---|---|---|---|
| `finops` | billing export, alocacao por servico, 1 anomalia de gasto, owner atual | gasto sem owner e conflito real custo x resiliencia | que ja precisa de time proprio |
| `iam-operations` | stale access, recertificacao, 1 falha JML, 1 owner de fluxo | ciclo mal controlado ou privilegio sensivel recorrente | que ja saiu de `R1` |
| `dataops` | pipeline critico, owner de dataset, falha de qualidade com impacto | pipeline ou dataset recorrente sem boundary claro | que dataops ja existe em campo |
| `fraud-ops` | fila manual, perda ou chargeback, criterio de decisao humana | tipologia recorrente com friccao ou perda relevantes | que a empresa precisa de celula dedicada |
| `hr-systems-ops` | falha RH-IAM-folha, sistemas RH criticos, owner atual | acoplamento sistemico real com erro recorrente | que virou dominio proprio inevitavel |

## 3. Checkpoints Por Gate

| Gate | Checkpoint de atividade minimo |
|---|---|
| `G1` | pelo menos 5 atividades base com prova parcial observavel |
| `G2` | pelo menos 2 familias de atividade com sinais de pressao reais e um boundary contestado por evidencia |
| `G3` | pelo menos 1 atividade especializada com prova suficiente para subir de `R1` e pelo menos 1 atividade base pressionando topologia atual |

## 4. Perguntas Criticas Obrigatorias

- esta evidencia prova que a atividade existe ou so que alguem conhece o nome do processo?
- a pressao veio de volume, de boundary ou de cobertura?
- esta coleta reduz ambiguidade ou so aumenta anexos?
- o mesmo item esta sendo usado para provar duas coisas diferentes sem separar a causa?

## Leitura Critica

- a thread agora consegue pedir prova por atividade de forma repetivel
- isso melhora a entrada em campo porque reduz a distancia entre modelo e coleta
- o principal limite continua sendo o mesmo: sem empresa real, os checklists ainda sao kit de validacao, nao validacao em si

## Melhoria Sobre A Rodada Anterior

- antes a thread sabia qual prova minima cada atividade exigia, mas ainda nao em formato operacional de coleta
- agora existe um checklist reutilizavel para piloto que liga evidência a decisao destravada
- isso reduz o risco de a empresa entrar com anexos demais e verdade de menos
