# Technology Operations - Intervention WIP Governance

## Objetivo

Definir quanto trabalho de mudanca pode ficar aberto ao mesmo tempo sem degradar a propria operacao. Este documento responde a pergunta "quantos cards podem rodar juntos por lane, por time e por jornada antes de a governanca de melhoria comecar a atrapalhar a entrega e a resposta operacional".

Usar [intervention-execution-board.md](intervention-execution-board.md) para o estado de cada card.
Usar [intervention-portfolio-sequencer.md](intervention-portfolio-sequencer.md) para respeitar a ordem entre lanes.
Usar [capacity-intervention-playbook.md](capacity-intervention-playbook.md) para decidir quando a resposta certa e simplificar, reorganizar ou contratar.
Usar [operating-rhythm-map.md](operating-rhythm-map.md) para saber em qual rito a carga de mudanca sera revisada.
Usar [pilot-steering-board.md](pilot-steering-board.md) para nao abrir trabalho proibido.

## Regra Central

- excesso de cards abertos tambem e incidente operacional
- time em pressao nao melhora porque recebeu mais backlog de mudanca; melhora quando a fila de mudanca respeita sua capacidade real
- card importante em lane alta ainda pode ser proibido se o WIP atual ja estiver distorcendo a operacao
- a melhor prova de maturidade nao e quantidade de cards ativos; e capacidade de fechar cards com efeito observavel

## Tipos De WIP Que Precisam Ser Controlados

| Tipo de WIP | O que mede | Risco se ignorado |
|---|---|---|
| `por lane` | quantas mudancas simultaneas existem em cada nivel de ambicao | abrir especializacao enquanto boundary basico ainda esta quebrado |
| `por time` | quantos cards cada time lidera ou co-lidera | sobrecarregar times centrais como `TCT`, `SMO`, `RMI`, `CAA` |
| `por jornada` | quantas mudancas batem na mesma jornada critica | instabilidade por excesso de alteracao simultanea |
| `por handoff` | quantas mudancas tentam mexer no mesmo contrato intertimes | colisao de regras e ambiguidade nova |
| `por cadencia` | quantos cards exigem review no mesmo rito | forum virar fila de status em vez de decisao |

## Orcamento Inicial De WIP

### Por Lane

| Lane | Limite recomendado | Leitura critica |
|---|---|---|
| `0` | sem limite duro, mas so para correcao de ilusao | cards de rebaixamento costumam destravar o resto |
| `1` | ate `3` cards `in-flight` ao mesmo tempo | mexe em owner e boundary; excesso cria confusao nova |
| `2` | ate `2` cards `in-flight` ao mesmo tempo | segmentacao demais pode pulverizar a fila |
| `3` | ate `2` cards `in-flight` por dominio central | toil e padronizacao competem com operacao diaria |
| `4` | ate `1` card `in-flight` por vez | coverage e topologia tem alto custo de coordenação |
| `5` | `0` ou `1` card `armed/in-flight` por vez | especializacao ou dominio novo exigem disciplina maxima |

### Por Time Lider

| Time | Limite recomendado de cards liderados | Risco dominante |
|---|---|---|
| `TCT` | `2` | virar PMO de todos os problemas |
| `SMO` | `2` | perder qualidade do intake tentando redesenhar tudo |
| `RMI` | `2` | usar melhoria para mascarar saturacao do on-call |
| `SEC` | `2` | misturar securanca, IAM e fraude no mesmo backlog |
| `BSR` | `2` | abrir varias subfilas sem owner real |
| `CAA` | `1` ou `2` | documentar mais do que corrigir processo |
| `WOM` | `1` | discutir topologia demais sem carga provada |
| `CPO`, `RDE`, `DDR` | `1` ou `2` conforme criticidade | degradar operacao tecnica para sustentar desenho |

## Regras De Abertura

- nao abrir card novo se o time lider ja estiver no limite e houver card `stalled` sem decisao
- nao abrir card de `Lane 4` ou `Lane 5` quando o mesmo time ainda liderar card critico em `Lane 1`
- nao abrir duas mudancas diferentes sobre o mesmo handoff sem um owner unico de integracao
- nao abrir card de segmentacao de fila se a taxonomia minima ainda nao existir
- nao abrir card com review `daily` se o time ja tiver outro card `daily` na mesma jornada

## Regras De Congelamento

Congelar abertura de novos cards quando qualquer um destes sinais aparecer:

- mais de `30%` dos cards ativos estao em `stalled`
- o mesmo rito semanal esta revisando `4` ou mais cards sem fechar decisao material
- `RMI`, `SMO` ou `SEC` entram em pressao operacional aguda na jornada critica
- houve rollback recente de card estrutural e a causa ainda nao foi absorvida
- a operacao voltou a depender de heroi enquanto a mudanca continua aberta

## Regras De Priorizacao Sob Sobrecarga

1. manter apenas cards que protegem jornada critica ou reduzem owner difuso
2. pausar cards que so melhoram forma documental sem reduzir risco operacional
3. pausar cards de lane maior se ainda houver card menor bloqueando o mesmo dominio
4. preservar capacidade minima de incidente, triagem e coverage antes de qualquer redesign
5. se o WIP continuar alto, rebaixar ambicao da rodada em vez de insistir em paralelismo falso

## Sinais De Que O WIP Ja Esta Alto Demais

- cards avancam de `queued` para `in-flight`, mas quase nunca para `verified`
- o forum de review gasta mais tempo reconciliando estados do que decidindo
- o mesmo owner aparece em quase todos os cards relevantes
- side effects se acumulam antes de haver prova de beneficio
- `WOM` e `TCT` passam a discutir estrutura sem novas evidencias de jornada ou fila

## Decisoes Corretas Sob Pressao

| Situacao | Decisao correta | Decisao errada |
|---|---|---|
| muitos cards em `stalled` | fechar, dividir ou rebaixar ambicao | abrir mais card para parecer progresso |
| lane alta competindo com lane baixa critica | congelar lane alta | tratar tudo como igualmente estrategico |
| time central no limite | retirar co-ownerships irrelevantes | espalhar mais convites e mais checkpoints |
| review lotado de cards | agrupar por jornada e cortar escopo | criar outro ritual paralelo sem dono |
| melhoria sem efeito observavel | voltar para baseline e revisar premissa | declarar sucesso porque o plano foi executado |

## Perguntas Criticas

- estamos administrando mudanca ou colecionando iniciativas?
- qual time esta virando gargalo porque o modelo o colocou como co-owner de tudo?
- existe alguma lane alta aberta so para satisfazer narrativa de maturidade?
- o WIP atual melhora a jornada critica ou so distribui ansiedade estrutural?

## Leitura Critica

- a thread agora nao so sabe abrir e acompanhar cards; ela sabe limitar a quantidade de mudanca simultanea para nao sabotar a propria operacao
- isso reduz um risco maduro e comum: governanca forte no papel e colapso de prioridade na execucao
- o principal limite continua sendo o mesmo: sem empresa-alvo real, estes limites ainda sao heuristicas defensaveis, nao capacidade observada em campo

## Melhoria Sobre A Rodada Anterior

- antes a thread sabia acompanhar o ciclo de vida de cada intervencao
- agora ela tambem sabe controlar quantas intervencoes podem coexistir por lane, por time e por jornada
- isso torna o modelo mais senior porque introduz disciplina de WIP, nao apenas disciplina de desenho
