# Technology Operations - Staffing Shape Guidelines

## Objetivo

Responder ao tema de squads e pessoas sem inventar numerologia de headcount. Este documento responde a pergunta "qual formato minimo de staffing faz sentido para cada dominio antes de discutir quantidade absoluta".

Usar [topology-decision-grid.md](topology-decision-grid.md) para o formato do dominio.
Usar [capacity-intervention-playbook.md](capacity-intervention-playbook.md) para intervir quando a forma atual nao sustenta a carga.
Usar [pilot-readiness-gate.md](pilot-readiness-gate.md) para decidir quando existe base suficiente para discutir staffing com menos especulacao.

## Formas De Staffing

| Forma | Quando faz sentido | Risco principal |
|---|---|---|
| `single-owner` | dominio de baixo volume e baixa criticidade | heroi unico e indisponibilidade por dependencia pessoal |
| `paired-coverage` | negocio em horario comercial com necessidade de continuidade minima | parecer suficiente quando a jornada ja pede escala real |
| `rotating-cell` | operacao recorrente com necessidade de resposta em turno ou plantao | custo maior se a carga real for baixa |
| `shared-specialist-pool` | habilidade rara usada por varios dominios | fila opaca e especialista gargalo |
| `embedded-specialist` | contexto local pesa mais que padrao transversal | isolamento e perda de consistencia |
| `federated-chapter` | varios squads precisam da mesma disciplina | chapter sem capacidade de corrigir o desenho local |

## Recomendacao Por Dominio

| Dominio | Forma inicial mais defensavel | Quando essa forma quebra |
|---|---|---|
| `TCT` | `paired-coverage` ou pequena celula central | backlog estrutural e arbitration volume crescentes |
| `CPO` | `shared-specialist-pool` + `platform-as-product` | produto critico exigindo proximidade permanente |
| `RDE` | `federated-chapter` com governance central | change failure e rollback fora de controle |
| `RMI` | `rotating-cell` para `24x7` ou paired em menor criticidade | incidente recorrente com dependencia de poucos individuos |
| `SEC` | `rotating-cell` ou `shared-specialist-pool` conforme o risco | sinais ativos ou cobertura insuficiente |
| `DDR` | `shared-specialist-pool` | restore, schema e acesso virando gargalo continuo |
| `BSR` | `paired-coverage` ou pequena fila central por jornada | CRM, RH, billing e reporting competindo sem segmentacao |
| `SMO` | `rotating-cell` ou `paired-coverage` conforme a demanda | ticket critico sem classificacao e backlog aging alto |
| `CAA` | `shared-specialist-pool` com champions locais | janela regulatoria ou controle pesado demais para o centro sozinho |
| `WOM` | `paired-coverage` central | reorganizacao ou crescimento forte em varios dominios ao mesmo tempo |

## Recomendacao Por Especializacao

| Especializacao | Forma inicial mais defensavel | Quando escalar |
|---|---|---|
| `finops` | chapter ou owner dedicado parcial | alocacao de custo e forecast virando problema continuo |
| `iam-operations` | fila dedicada ou `paired-coverage` | JML e recertificacao recorrentes demais para ownership lateral |
| `dataops` | fila especializada ou `embedded + chapter` | pipelines e datasets se tornando jornada transversal |
| `fraud-ops` | `rotating-cell` ou pequena celula propria | fila manual e decisao em tempo curto com impacto real |
| `hr-systems-ops` | chapter especializado com owner parcial | acoplamento sistemico com alto volume de eventos |

## Sinais De Forma Errada

| Sintoma | O que geralmente significa |
|---|---|
| mesmo especialista sempre chamado fora do rito | `single-owner` ou `shared pool` subdimensionado |
| varios squads reinventando o mesmo padrao | faltou `platform-as-product` ou `chapter` forte |
| backlog central cresce, mas ninguem sabe segmentar | dominio esta grande demais para fila unica |
| jornada critica fica parada por horario comercial | paired coverage insuficiente para a promessa |
| time novo pedido sem fila clara | pressao politica, nao necessidade estrutural |

## O Que Ainda Nao Deve Ser Feito

- converter estas formas em numeros absolutos sem `G2` ou `G3`
- vender `24/7` como staffing shape default
- criar celula dedicada porque um incidente recente doeu
- usar benchmarking de mercado para substituir intake da empresa

## Perguntas Criticas

- estamos discutindo forma ou apenas tentando justificar mais pessoas?
- a carga real pede rotacao ou so melhor distribuicao?
- esta jornada precisa de especialista embutido ou de padrao mais forte?
- o que acontece se a pessoa mais experiente sair por 2 semanas?

## Leitura Critica

- isso aproxima bastante o modelo da preocupacao do usuario com pessoas e squads sem virar chute de headcount
- a maior honestidade continua sendo nao prometer numeros finais sem empresa real
- mesmo assim, a conversa ja sobe muito de nivel porque "shape" vem antes de "quantidade"

## Melhoria Sobre A Rodada Anterior

- antes havia topologia e intervencao, mas ainda faltava linguagem de staffing defensavel
- agora o modelo consegue discutir pessoas sem simplismo e sem numerologia inventada
