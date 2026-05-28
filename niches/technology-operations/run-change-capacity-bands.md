# Technology Operations - Run Change Capacity Bands

## Objetivo

Traduzir protecao de `run` em bandas explicitas de capacidade por time e por modo operacional. Este documento responde a pergunta "quanto da capacidade de cada time pode ir para operacao viva, remediation, mudanca estrutural, controles e reserva sem inventar headcount absoluto e sem sacrificar a jornada critica".

Usar [run-change-protection-rules.md](run-change-protection-rules.md) para saber o piso minimo que cada time precisa preservar.
Usar [intervention-wip-governance.md](intervention-wip-governance.md) para limitar quantos cards competem pela mesma capacidade.
Usar [staffing-shape-guidelines.md](staffing-shape-guidelines.md) para o formato organizacional de cada dominio.
Usar [capacity-intervention-playbook.md](capacity-intervention-playbook.md) para decidir quando a banda esta errada e precisa de outra resposta estrutural.
Usar [24x7-severity-blueprint.md](24x7-severity-blueprint.md) para os modos `P0-normal`, `P1-cautela`, `P2-protecao-run`, `P3-incidente` e `P4-recuperacao`.

## Regra Central

- discutir capacidade em bandas e prioridades e melhor do que inventar pessoas finais cedo demais
- time que segura jornada critica precisa ter banda protegida de `run`, nao so discurso de prioridade
- remediation ligada a evento repetitivo conta como protecao de `run`, nao como iniciativa opcional
- se a banda de mudanca so existe roubando a banda de operacao viva, a operacao ainda nao sustenta a ambicao

## Buckets De Capacidade

| Bucket | O que entra | O que nao deve entrar |
|---|---|---|
| `run-core` | triagem, incidente, containment, restore, rollback, atendimento de jornada critica | melhoria estrutural futura |
| `run-remediation` | correcoes de repeticao, hygiene de risco ativo, reducao de ruido que alivia a operacao viva | refino conceitual sem sinal ativo |
| `change-structural` | segmentacao de fila, redefinicao de boundary, topologia, automacao, especializacao | tarefas de urgencia operacional |
| `control-and-proof` | excecao critica, evidencia com prazo, trilha minima exigida | evidencia cosmetica sem owner |
| `reserve` | folga operacional para variacao, picos, pessoas-chave e handoff real | backlog invisivel empurrado para depois |

## Regra De Leitura Das Bandas

- bandas sao intervalos recomendados, nao metas exatas
- usar a banda mais alta de `run-core` quando a jornada e mais critica ou instavel
- usar a banda mais alta de `change-structural` so quando `run-core` e `run-remediation` ja estiverem defendiveis
- `reserve` baixo demais e um precursor de heroismo, nao sinal de eficiencia

## Bandas Por Modo Operacional

### 1. Modo `P0-normal`

| Bucket | Faixa recomendada |
|---|---|
| `run-core` | `35%` a `55%` |
| `run-remediation` | `15%` a `25%` |
| `change-structural` | `15%` a `25%` |
| `control-and-proof` | `5%` a `15%` |
| `reserve` | `10%` a `15%` |

### 2. Modo `P1-cautela`

| Bucket | Faixa recomendada |
|---|---|
| `run-core` | `45%` a `60%` |
| `run-remediation` | `20%` a `25%` |
| `change-structural` | `5%` a `15%` |
| `control-and-proof` | `5%` a `10%` |
| `reserve` | `10%` a `15%` |

### 3. Modo `P2-protecao-run`

| Bucket | Faixa recomendada |
|---|---|
| `run-core` | `55%` a `70%` |
| `run-remediation` | `20%` a `25%` |
| `change-structural` | `0%` a `10%` |
| `control-and-proof` | `5%` a `10%` |
| `reserve` | `10%` |

### 4. Modo `P3-incidente`

| Bucket | Faixa recomendada |
|---|---|
| `run-core` | `70%` a `85%` |
| `run-remediation` | `10%` a `20%` |
| `change-structural` | `0%` a `5%` |
| `control-and-proof` | `0%` a `10%` so no que for obrigatorio |
| `reserve` | `5%` a `10%` |

### 5. Modo `P4-recuperacao`

| Bucket | Faixa recomendada |
|---|---|
| `run-core` | `45%` a `60%` |
| `run-remediation` | `20%` a `30%` |
| `change-structural` | `5%` a `15%` |
| `control-and-proof` | `5%` a `10%` |
| `reserve` | `10%` |

## Bandas Recomendadas Por Time Base

| Time | Perfil dominante | `run-core` normal | `run-remediation` normal | `change-structural` normal | `control-and-proof` normal | `reserve` normal | Leitura critica |
|---|---|---|---|---|---|---|---|
| `RMI` | operacao critica continua | `50-65%` | `15-20%` | `5-15%` | `0-5%` | `10-15%` | se `change-structural` subir demais, o on-call vira subsidio da transformacao |
| `SMO` | intake e roteamento | `50-60%` | `15-20%` | `10-15%` | `5%` | `10-15%` | `SMO` quebra cedo quando taxonomia e redesign competem com fila real |
| `SEC` | triagem e containment | `45-60%` | `15-25%` | `5-15%` | `5-10%` | `10-15%` | `SEC` parece ter muita banda de change ate a hora em que um sinal serio entra |
| `TCT` | arbitragem estrutural | `30-40%` | `15-20%` | `20-30%` | `5-10%` | `10-15%` | `TCT` nao pode virar backlog de framework e perder arbitragem viva |
| `DDR` | recovery e mudanca sensivel de dado | `40-55%` | `20-25%` | `5-15%` | `5-10%` | `10-15%` | restore e schema puxam o budget rapido quando a base esta instavel |
| `RDE` | readiness e rollback | `30-45%` | `15-20%` | `20-30%` | `5-10%` | `10-15%` | em janela de release critica, `run-core` sobe e `change-structural` despenca |
| `CAA` | controle e exception management | `15-25%` | `15-20%` | `10-20%` | `30-40%` | `10-15%` | se `CAA` usa toda a banda em prova, deixa de tensionar remediation real |
| `BSR` | operacao de sistemas de negocio | `35-50%` | `15-20%` | `15-25%` | `5-10%` | `10-15%` | `BSR` sofre quando CRM, RH, billing e reporting disputam a mesma banda |
| `WOM` | cobertura e desenho organizacional | `10-20%` | `10-15%` | `35-45%` | `10-15%` | `15-20%` | o erro tipico e abrir discussao de forma quando falta evidência de carga |
| `CPO` | substrate e plataforma | `35-50%` | `15-20%` | `15-25%` | `5-10%` | `10-15%` | `CPO` oscila muito entre produto interno e resposta de crisis de base |

## Regras De Rebalanceamento

### Quando subir `run-core`

- incidente `P0/P1` em jornada critica
- saturacao de triagem ou containment
- restore, rollback ou revogacao sensivel em curso
- roteamento piorando depois de mudanca recente

### Quando subir `run-remediation`

- a mesma causa ja reapareceu duas ou mais vezes
- ruido operacional esta consumindo banda que deveria ir para a jornada
- um card de `Lane 1` ou `Lane 2` claramente reduz reincidencia

### Quando subir `change-structural`

- `run-core` e `run-remediation` estabilizaram
- ha backlog estrutural claro sem disputa com crise aberta
- o time tem `reserve` real e nao heroismo disfarcado

### Quando cortar `change-structural`

- o time perdeu previsibilidade na operacao viva
- o owner lider aparece como gargalo em varios cards
- `run-core` esta sendo segurado por pessoas e nao por processo

## Sinais De Banda Errada

| Sinal | Leitura mais provavel |
|---|---|
| quase toda a capacidade vai para `run-core` por meses | a organizacao ainda esta pagando desordem estrutural antiga |
| `change-structural` alto e `verified` baixo | iniciativa demais, efeito de menos |
| `control-and-proof` cresce e remediation nao fecha | o processo esta sendo documentado melhor do que corrigido |
| `reserve` some toda semana | a banda foi desenhada para estabilidade que nao existe |
| `BSR`, `SMO` ou `SEC` vivem em troca de faixa | a taxonomia ou boundary ainda estao errados |

## Decisoes Corretas Sob Pressao

| Situacao | Decisao correta | Decisao errada |
|---|---|---|
| time 24x7 pedindo mais change enquanto triagem degrada | subir `run-core` e cortar change | manter a ambicao porque o roadmap ja foi aprovado |
| `CAA` sobrecarregado por janela regulatoria | proteger `control-and-proof` obrigatorio e pausar refinamento lateral | usar a crise para expandir escopo de evidencia |
| `WOM` sem carga real, mas com pressao por organograma | manter banda baixa de shape e pedir jornada e on-call atuais | transformar ansiedade executiva em reorg |
| `RMI` com ruido alto e toil crônico | mover banda de `change-structural` para `run-remediation` | abrir mais iniciativas de observabilidade sem matar a causa |

## Perguntas Criticas

- este time esta usando sua melhor banda em proteger a jornada ou em administrar backlog de mudanca?
- a banda de remediation esta pequena demais para a repeticao do problema?
- existe algum time aparentando folga porque outro esta segurando heroicamente o seu piso?
- estamos confundindo capacidade de debate com capacidade real de executar e sustentar?

## Leitura Critica

- a thread agora nao so protege pisos e limita WIP; ela tambem traduz isso em bandas de capacidade utilizaveis por time e por modo operacional
- isso melhora muito a conversa sobre pessoas e squads sem cair em numerologia de headcount e sem deixar `24x7` como slogan vazio
- o principal limite continua sendo o mesmo: as bandas ainda sao heuristicas fortes do modelo, nao tempos medidos numa empresa-alvo real

## Melhoria Sobre A Rodada Anterior

- antes a thread sabia quando `run` devia ganhar e qual capacidade nao podia ser sacrificada
- agora ela tambem sabe como repartir capacidade entre `run-core`, remediation, change, controles e reserva por time e por modo
- isso torna a governanca de capacidade mais concreta e mais dificil de capturar por narrativa politica
