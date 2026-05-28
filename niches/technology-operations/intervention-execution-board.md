# Technology Operations - Intervention Execution Board

## Objetivo

Transformar cards de intervencao em um quadro vivo de execucao e validacao. Este documento responde a pergunta "depois que o card certo foi aberto, como saber se ele esta andando, se gerou efeito real, se travou ou se deve ser abortado".

Usar [intervention-change-card-library.md](intervention-change-card-library.md) para abrir o card certo.
Usar [intervention-portfolio-sequencer.md](intervention-portfolio-sequencer.md) para respeitar a ordem entre lanes.
Usar [activity-validation-checklists.md](activity-validation-checklists.md) para saber se ja existe baseline suficiente.
Usar [pilot-steering-board.md](pilot-steering-board.md) para entender o que esta liberado ou bloqueado.
Usar [evidence-freshness-matrix.md](evidence-freshness-matrix.md) e [maturity-regression-rules.md](maturity-regression-rules.md) para nao deixar card velho parecer progresso vivo.

## Regra Central

- card aberto sem baseline vira teatro de execucao
- tarefa concluida nao vale como sucesso; o que vale e efeito observavel
- card de lane alta nao pode ficar verde enquanto o card predecessor ainda estiver travando a jornada
- side effect pior que o problema original deve congelar ou reverter o card

## Estados Do Card

| Estado | Quando usar | O que precisa ser verdade |
|---|---|---|
| `queued` | a intervencao e correta, mas ainda nao deve abrir | falta baseline, lane anterior ou permissao do steering |
| `armed` | pode abrir na proxima cadencia | `open condition` ocorreu e a evidencia minima ja existe |
| `in-flight` | execucao ativa | owner lider assumiu, passos iniciados, proxima revisao marcada |
| `observing` | a mudanca entrou, mas o efeito ainda esta sendo medido | sinal principal e side effects estao sob observacao |
| `verified` | o efeito esperado apareceu sem dano dominante | baseline versus estado atual mostram melhora defensavel |
| `stalled` | o card esta aberto, mas nao anda ou nao produz prova | 1 ou 2 ciclos sem movimento material |
| `rolled-back` | a mudanca piorou a operacao ou perdeu sustentacao | side effect dominante ou premissa invalidada |
| `closed` | o ganho foi absorvido pelo modelo operacional | owner, handoff e sinal ja estao estaveis |

## Template Do Board

| Campo | Conteudo esperado |
|---|---|
| `card id` | referencia curta do card |
| `lane` | `0` a `5` |
| `jornada ou dominio` | qual jornada a mudanca tenta proteger |
| `owner lider` | time e papel responsaveis |
| `estado atual` | um dos estados acima |
| `baseline usado` | fila, aging, incidente, excecao, ruido ou claim anterior |
| `sinal principal` | qual indicador precisa mexer para o card valer |
| `side effect vigiado` | pior efeito colateral que pode invalidar a mudanca |
| `cadencia de revisao` | daily, weekly ou monthly |
| `proxima decisao` | continuar, congelar, dividir, subir de lane ou fechar |

## Board Inicial Dos Cards Prioritarios

| Card | Lane | Jornada ou dominio | Owner lider | Estado inicial correto | Baseline obrigatorio | Sinal principal | Side effect vigiado | Cadencia |
|---|---|---|---|---|---|---|---|---|
| rebaixar claim de `24x7` nao provado | `0` | cobertura das jornadas criticas | `WOM` + `TCT` | `armed` | escala atual + incidentes fora de horario | claim ajustado para cobertura real | esconder risco real por excesso de conservadorismo | monthly |
| corrigir `SMO -> RMI` em incidente critico | `1` | intake e severidade | `SMO` | `armed` | 3 tickets recentes + reroute observado | queda de reroute e owner inicial mais estavel | criar classificacao rigida demais | weekly |
| fechar ciclo `SEC <-> IAM <-> HRO` | `1` | acesso e offboarding | `SEC` ou `IAM` | `queued` ou `armed` | 1 falha real + owner atual do fluxo | revogacao reconciliada e trilha fechada | jogar mais friccao no processo sem reduzir risco | weekly |
| segmentar backlog de `BSR` por jornada | `2` | CRM, billing, RH ou reporting | `BSR` | `armed` | aging + tipos de item + owner atual | leitura por subfila, nao por caixa unica | criar subfilas sem owner | weekly |
| separar fila de fraude da fila de seguranca infra | `2` | fraude e seguranca | `SEC` + `BSR` | `queued` | fila manual, impacto ou perda observados | casos manuais deixam de competir com alertas tecnicos | duplicar trabalho sem ganho de foco | weekly |
| limpeza de alert quality | `3` | confiabilidade e on-call | `RMI` | `armed` | 10 alertas recentes + runbooks | ruido cai e resposta fica mais acionavel | silenciar sinal importante | daily |
| aproximar evidencia do processo | `3` | controles e remediacao | `CAA` | `armed` | 1 evidence pack + owner do processo | evidencia nasce do fluxo, nao da reconstruicao | aumentar coleta manual | weekly |
| revisar coverage e formato do time | `4` | cobertura e topologia | `WOM` + `TCT` | `queued` | carga, escala, aging e herois | promessa e formato ficam coerentes com a carga | discutir headcount cedo demais | monthly |
| subir especializacao de `R1` para `R2/R3` | `5` | qualquer dominio candidato | `TCT` + `WOM` | `queued` | fila, volume, perda e owner temporario | escopo e KPI proprios aparecem | ativar time para esconder problema de boundary | monthly |

## Regras De Movimento

### De `queued` para `armed`

- `open condition` apareceu
- baseline minimo foi registrado
- lane anterior equivalente nao segue em bloqueio critico

### De `armed` para `in-flight`

- owner lider aceitou o card
- primeiro passo concreto foi iniciado
- proxima revisao tem data, forum e payload definidos

### De `in-flight` para `observing`

- a mudanca ja entrou em uso
- existe comparacao clara entre antes e depois
- o sinal principal ja pode comecar a mexer

### De `observing` para `verified`

- houve melhora defensavel no sinal principal
- nao apareceu side effect dominante
- o ganho nao depende mais de heroi informal

### Para `stalled`

- um ciclo inteiro de revisao sem mudanca material
- passos concluidos, mas sem prova de efeito
- owner difuso reapareceu no meio da execucao

### Para `rolled-back`

- o side effect piorou a jornada
- a premissa de abertura estava errada
- a mudanca abriu mais fila, ambiguidade ou risco do que fechou

## Regras De Congelamento E Escalacao

- se um card de `Lane 2` abrir sem `Lane 1` estabilizada, congelar e escalar para `TCT`
- se um card de `Lane 4` ou `Lane 5` depender de dado ainda nao segmentado, voltar para `queued`
- se o baseline envelhecer antes da verificacao, o card sai de `observing` e volta para `armed`
- se o owner lider mudar sem handoff explicito, marcar `stalled`
- se o card ficar dois ciclos em `stalled`, decidir entre dividir, fechar ou rebaixar a ambicao

## Perguntas Criticas Do Review

- o card mexeu no sinal certo ou so produziu atividade?
- o efeito apareceu na jornada ou so no relato do time executor?
- o card esta removendo uma causa ou apenas redistribuindo o trabalho?
- o board esta usando `verified` cedo demais para aliviar pressao politica?
- o side effect revela que a resposta correta ainda estava em lane menor?

## Anti-Patterns Que Este Board Deve Matar

- chamar plano de acao de progresso sem baseline
- fechar card porque a reuniao aconteceu
- deixar `BSR` segmentado no papel e unico na fila real
- dizer que `24x7` melhorou porque a escala ficou mais bonita
- promover especializacao porque o card ficou velho demais em `queued`

## Leitura Critica

- a thread agora nao so sabe qual intervencao abrir; ela sabe como acompanhar a vida dessa intervencao ate gerar efeito ou ser abortada
- isso reduz um risco forte do modelo: boa arquitetura de mudanca com execucao opaca
- o principal limite continua sendo validacao em campo; sem empresa-alvo real, o board ainda e uma disciplina de execucao pronta, nao execucao observada

## Melhoria Sobre A Rodada Anterior

- antes a thread sabia sequenciar intervencoes e empacota-las em cards
- agora ela tambem sabe acompanhar estado, baseline, efeito, congelamento e rollback desses cards
- isso torna a camada de execucao mais dificil de maquiar com atividade sem impacto
