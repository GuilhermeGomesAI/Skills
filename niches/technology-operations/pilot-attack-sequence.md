# Technology Operations - Pilot Attack Sequence

## Objetivo

Traduzir a heatmap de prioridade em ordem de ataque para um piloto real. Este documento responde a pergunta "qual a sequencia mais defensavel para entrar numa empresa e gerar valor sem se perder em paralelismo decorativo".

Usar [operating-model-priority-heatmap.md](operating-model-priority-heatmap.md) para prioridades.
Usar [company-intake-template.md](company-intake-template.md) para coleta.
Usar [pilot-readiness-gate.md](pilot-readiness-gate.md) para prontidao da empresa.
Usar [operating-model-acceptance-gates.md](operating-model-acceptance-gates.md) para aceite do desenho.

## Regra Central

- atacar primeiro os dominios que estabilizam a leitura do resto
- nao abrir cinco frentes pesadas ao mesmo tempo sem prova de owner, jornada e backlog
- piloto bom reduz ambiguidade antes de ampliar cobertura

## Sequencia Recomendada

### Fase 0. Prova De Entrada

**Objetivo**
Sair de `G0` para `G1`.

**Ataques**
- jornadas criticas
- top sistemas com owner
- 5 eventos recentes
- cobertura atual

**Times centrais**
- `TCT`
- `RMI`
- `SMO`
- `WOM`

**Saida esperada**
- empresa pronta para calibracao inicial

### Fase 1. Fundacao Operacional

**Objetivo**
Corrigir a leitura basica da operacao.

**Ataques**
- `RMI`: jornada, severidade, on-call e incident log
- `SMO`: intake, fila, aging e classificacao
- `TCT`: owner, dependencias e backlog estrutural

**Por que primeiro**
- estes tres definem quem responde, qual fila vale e o que e critico de verdade

**Saida esperada**
- operacao para de parecer caotica e passa a ser legivel

### Fase 2. Fronteiras De Risco

**Objetivo**
Evitar que dominios sensiveis continuem misturados.

**Ataques**
- `SEC`
- `CAA`
- `DDR`

**Pergunta central**
- estamos realmente separando incidente, acesso, controle e recuperacao ou so jogando tudo em engenharia?

**Saida esperada**
- boundaries mais claros e menos risco de dano silencioso

### Fase 3. Dominios Misturados

**Objetivo**
Destravar onde um backlog unico esconde jornadas diferentes.

**Ataques**
- `BSR`
- `WOM`
- revisar se `RDE` precisa entrar forte ou apenas por change/release real

**Pergunta central**
- CRM, RH, billing, reporting e admins estao competindo na mesma fila sem criterio?

**Saida esperada**
- primeira decisao seria sobre split interno, chapter ou especializacao

### Fase 4. Especializacoes Com Prova

**Objetivo**
Subir de `R1` apenas onde houver base real.

**Ataques por setor**
- fintech: `fraud-ops`, `iam-operations`, depois `payments-operations` se a jornada provar
- financeiro tradicional: `iam-operations`, `finance-systems-ops`, `regulatory-reporting-ops`
- RH heavy: `hr-systems-ops`, `iam-operations`
- auditoria intensiva: `iam-operations`, `dataops`, possivel `regulatory-reporting-ops`

**Saida esperada**
- um ou dois dominios sobem de estado, nao uma explosao de times novos

## O Que Nao Fazer No Piloto

- discutir headcount absoluto antes de `G2`
- abrir terceira camada financeira sem confirmar stack
- vender `24x7` como fato sem jornada e cobertura provadas
- deixar `BSR` e `WOM` para o fim em empresa que sofre com mistura de dominios e squads

## Sequencia De Falha Mais Comum

1. empresa pede times novos cedo demais
2. discovery vira conversa aberta sem owner
3. `24x7` e assumido antes da jornada ser provada
4. business systems continua misturado
5. o piloto gera muita estrutura e pouca decisao

## Perguntas Criticas

- qual dominio, se validado primeiro, muda mais a leitura do resto?
- estamos usando o piloto para descobrir verdade operacional ou para justificar organograma?
- existe algum dominio forte no discurso, mas fraco em sinal, backlog e owner?

## Leitura Critica

- esta sequencia aumenta a chance de o piloto produzir menos teatro e mais reducao de ambiguidade
- o principal limite continua sendo o mesmo: sem intake real, isto ainda e ordem de ataque de referencia, nao plano observado

## Melhoria Sobre A Rodada Anterior

- antes havia prioridade, mas ainda nao em ordem de ataque
- agora a thread sabe por onde começar, por que começar e o que nao fazer
