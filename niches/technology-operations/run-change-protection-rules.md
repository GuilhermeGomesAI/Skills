# Technology Operations - Run Change Protection Rules

## Objetivo

Definir como proteger a operacao viva quando a organizacao esta executando mudancas estruturais ao mesmo tempo. Este documento responde a pergunta "quando `run` deve ganhar de `change`, quais times nunca podem perder capacidade critica e quais cards precisam pausar antes de a melhoria comecar a piorar a propria operacao".

Usar [24x7-severity-blueprint.md](24x7-severity-blueprint.md) para a cobertura critica.
Usar [intervention-execution-board.md](intervention-execution-board.md) para o estado de cada card.
Usar [intervention-wip-governance.md](intervention-wip-governance.md) para os limites de mudanca simultanea.
Usar [capacity-intervention-playbook.md](capacity-intervention-playbook.md) para escolher a resposta estrutural correta.
Usar [operating-rhythm-map.md](operating-rhythm-map.md) para os foruns onde a protecao deve ser revisada.

## Regra Central

- `run` ganha de `change` em qualquer jornada critica ainda instavel
- melhoria estrutural so pode consumir capacidade acima do piso minimo de operacao
- se a mudanca disputar diretamente com triagem, incidente, containment, restore ou fechamento de excecao critica, a mudanca pausa primeiro
- time 24x7 sem protecao de capacidade vira teatro de cobertura

## O Que Precisa Ficar Protegido

| Classe protegida | O que nunca pode colapsar | Exemplos |
|---|---|---|
| `incident-response` | severidade, comando, mitigacao, escalacao | `RMI`, `SMO`, `SEC` |
| `safety-critical-ops` | containment, revogacao sensivel, restore, rollback | `SEC`, `IAM`, `DDR`, `RDE` |
| `intake-and-routing` | classificacao, owner inicial, fila minima funcional | `SMO`, `TCT` |
| `control-deadlines` | excecao critica, janela regulatoria, evidencias com prazo duro | `CAA`, donos de processo |
| `journey-protection` | operacao de pagamento, onboarding sensivel, servico de cliente | depende da empresa-alvo; ainda `E3` nesta thread |

## Niveis De Protecao

| Nivel | Quando usar | O que muda |
|---|---|---|
| `P0-normal` | operacao estavel | cards seguem WIP normal |
| `P1-cautela` | sinais de pressao subindo, mas sem crise aberta | nao abrir card novo de `Lane 4` ou `Lane 5` |
| `P2-protecao-run` | backlog critico, on-call saturado ou fila instavel | congelar novas mudancas fora de `Lane 0` e `Lane 1` |
| `P3-incidente` | `P0/P1` em curso ou degradacao aguda | pausar quase todo `change`; manter so remediation e seguranca obrigatoria |
| `P4-recuperacao` | crise mitigada, mas operacao ainda fragil | reabrir cards gradualmente, um por jornada critica |

## Pisos Minimos Por Time Base

| Time | Piso que nunca deve ser consumido por mudanca | O que pausa primeiro | Sinal de que o piso foi violado |
|---|---|---|---|
| `RMI` | comando de incidente, review de alerta acionavel, mitigacao critica | toil backlog, melhoria de dashboard, redesign de governance | incidentes sem owner claro, on-call entrando em saturacao |
| `SMO` | triagem, severidade, roteamento e aging minimo confiavel | redesign de fila nao urgente, taxonomia aspiracional | reroute sobe, fila critica envelhece, owner inicial oscila |
| `SEC` | triagem de sinal, containment, identidade sensivel em crise | hygiene backlog, tuning nao urgente, campanhas laterais | alertas sem destino, containment tardio, stale access sem resposta |
| `TCT` | arbitragem de ownership e decisao estrutural critica | documentacao de steering, expansao de framework | mesmo item volta a varios foruns sem dono |
| `DDR` | restore, recovery, mudanca de dado critica | backlog de melhoria nao ligado a risco ativo | restore vira promessa ou schema muda sem rollback |
| `RDE` | rollback, readiness minima e suporte a release critica | melhoria de pipeline sem risco atual | mudanca entra sem reversao clara |
| `CAA` | excecao critica, prazo regulatorio e trilha minima de remediacao | evidencias cosmeticas, refinamento documental | excecao vence sem owner ou compensacao |
| `BSR` | processo de negocio que segura receita, people ops ou jornada sensivel | limpeza de backlog generico, melhorias laterais | bypass aumenta e fila mistura jornadas sem controle |
| `WOM` | review de cobertura so quando muda risco ou heroismo | qualquer discussao de headcount nao urgente | cobertura piora e o time continua debatendo forma |
| `CPO` | substrate recovery, access path critico, guardrail que evita incidente ativo | refino de paved road nao urgente | ambiente fica manual ou drift vira fonte de crise |

## Regras De Pausa Por Tipo De Evento

### Quando houver `P0` ou `P1` real

- pausar cards `Lane 3`, `Lane 4` e `Lane 5` ligados aos times diretamente envolvidos
- manter somente cards de remediation diretamente conectados ao evento
- congelar novas segmentacoes de fila ate a jornada estabilizar

### Quando houver saturacao de on-call ou triagem

- pausar mudancas com review `daily` que nao reduzam ruído ou ownership
- rebaixar ambicao de qualquer card de coverage ou topologia
- revisar se o problema real ainda esta em `Lane 1` antes de insistir em automacao

### Quando houver janela regulatoria ou excecao critica

- `CAA` ganha protecao de capacidade temporaria
- cards de forma, catalogo ou framework pausam antes dos cards de owner e remediation
- nao abrir especializacao nova no mesmo ciclo

## Regras De Retomada

- voltar de `P3-incidente` para `P4-recuperacao` so com owner, mitigacao e risco residual claros
- reabrir primeiro cards que reduzem repeticao do evento ocorrido
- reabrir no maximo um card por jornada critica ate o sinal principal estabilizar
- se a retomada reacender heroismo ou reroute, voltar ao nivel anterior de protecao

## Sinais De Que A Mudanca Esta Atacando O Piso Errado

- a operacao perdeu previsibilidade logo depois de abrir varios cards "certos"
- a fila critica piorou enquanto o board de mudanca ficou mais bonito
- o mesmo especialista passou a liderar incidente e change ao mesmo tempo
- o modelo esta pedindo mais review do que a jornada suporta
- a discussao de `24x7` continua crescendo enquanto runbook, escala e rota real seguem fracos

## Decisoes Corretas Sob Conflito

| Conflito | Decisao correta | Decisao errada |
|---|---|---|
| incidente maior vs redesign de processo | proteger run e pausar redesign | manter ambos porque o plano ja estava marcado |
| saturacao de triagem vs nova taxonomia | estabilizar intake primeiro | sofisticar classificacao com a fila quebrando |
| restore critico vs backlog de melhoria de dados | proteger recovery | insistir em `dataops` cedo demais |
| pressao regulatoria vs refino de evidencia | fechar dono e remediation primeiro | coletar mais screenshot com owner frouxo |
| pedido executivo de time novo vs jornada instavel | proteger a jornada e rebaixar narrativa | ativar dominio para sinalizar maturidade |

## Perguntas Criticas

- qual capacidade minima este time precisa manter para a empresa continuar operando hoje?
- estamos pausando a mudanca certa ou protegendo backlog cosmetico?
- algum time virou 24x7 na fala, mas sem piso real de operacao protegido?
- a retomada de cards esta atacando a causa do ultimo choque ou so reabrindo o portfolio antigo?

## Leitura Critica

- a thread agora nao so controla quantas mudancas podem coexistir; ela sabe qual parte da capacidade operacional nunca deve ser sacrificada
- isso reduz um risco serio em ambientes 24x7: o portfolio de melhoria canibalizar a capacidade que deveria proteger a jornada critica
- o principal limite continua sendo o mesmo: os pisos ainda sao regras defensaveis do modelo, nao capacidade observada em uma empresa real

## Melhoria Sobre A Rodada Anterior

- antes a thread sabia limitar WIP por lane, time e jornada
- agora ela tambem sabe quando `run` deve preemptar `change` e quais pisos de capacidade cada time base precisa preservar
- isso fecha melhor a ponte entre cobertura 24x7, crise real e backlog de intervencao
