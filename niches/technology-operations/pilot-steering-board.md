# Technology Operations - Pilot Steering Board

## Objetivo

Transformar a pilha de artefatos deste nicho em um quadro unico de decisao recorrente. Este documento responde a pergunta "o que pode ser defendido agora, o que ainda esta bloqueado e qual a proxima decisao material do piloto".

Usar [operating-model-priority-heatmap.md](operating-model-priority-heatmap.md) para prioridade.
Usar [pilot-attack-sequence.md](pilot-attack-sequence.md) para ordem de ataque.
Usar [evidence-debt-register.md](evidence-debt-register.md) para bloqueios de contexto.
Usar [operating-model-acceptance-gates.md](operating-model-acceptance-gates.md) para aceite.
Usar [maturity-regression-rules.md](maturity-regression-rules.md) para nao deixar o desenho subir por inercia.
Usar [evidence-freshness-matrix.md](evidence-freshness-matrix.md) para validade da prova.

## Regra De Uso

- este quadro nao substitui os documentos de detalhe
- ele existe para decidir, parar exagero e focar a proxima rodada
- cada rodada deve atualizar no minimo: foco atual, bloqueio principal, decisao liberada e decisao proibida

## Estado Consolidado Da Thread

| Eixo | Estado atual | Evidencia | Leitura critica |
|---|---|---|---|
| desenho dos times base | forte | `E2` | a thread ja consegue defender missao, handoff, cobertura-alvo e riscos dos times base |
| especializacoes setoriais | medio | `E2` para desenho, `E3` para ativacao | o desenho esta convincente, mas quase tudo ainda depende de prova de empresa real |
| terceira camada financeira e regulatoria | inicial, mas estruturada | `E2` | existe criterio para discutir, nao para ativar |
| pilotabilidade | moderada | `A1` forte, `A2` de referencia | o modelo esta pronto para discussao rigorosa e pronto para piloto somente se a empresa subir para `G1` ou acima |
| operacao observada em campo | fraca | `E3` | continua sendo o principal limite do modelo |
| risco de autoengano | menor que antes | `E2` | regressao, frescor de evidencia e gates reduziram o risco de vender maturidade imaginaria |

## Decisoes Ja Liberadas

Estas decisoes ja podem ser defendidas sem inventar empresa-alvo:

- usar `RMI`, `SEC`, `SMO`, `TCT` e `BSR` como primeira faixa de ataque em calibracao real
- recusar discussao de headcount absoluto antes de `G2`
- recusar ativacao de terceira camada financeira sem stack e jornada reais
- tratar `WOM` como desenho de capacidade dependente de evidencia, nao como fornecedor de numerologia
- exigir diferenca explicita entre controle, operacao, identidade, fraude e business systems

## Decisoes Ainda Proibidas

Estas decisoes ainda nao sao honestas com a evidencia desta thread:

- afirmar quantidade final de pessoas por squad
- cravar que um dominio e `24x7-primary` sem jornada e cobertura observadas
- ativar `fraud-ops`, `iam-operations`, `hr-systems-ops`, `dataops` ou `finops` acima de `R1` sem prova setorial
- abrir `payments-operations`, `finance-systems-ops`, `reconciliation-ops` ou `regulatory-reporting-ops` como dominio real sem backlog e perda
- declarar que o modelo passou em campo; ele passou em coerencia, gates e stress de desenho

## Focus Board Atual

| Dominio | Estado de steering | Por que agora | O que ja existe | O que ainda bloqueia | Decisao certa nesta fase | Decisao errada nesta fase |
|---|---|---|---|---|---|---|
| `RMI` | `foco-imediato` | sem ele a leitura de criticidade e `24/7` fica contaminada | severidade, coverage blueprint, stress scenarios, prioridade `P0` | jornadas e incidentes reais | validar jornada critica e on-call atual primeiro | discutir tooling de observabilidade antes de provar jornada |
| `SEC` | `foco-imediato` | risco alto de misturar seguranca, IAM e fraude | boundaries, signals, triggers, readiness checks | fontes de alerta e tempos reais de triagem | provar fila, fonte de sinal e fronteira com IAM | ativar fraude por narrativa de risco |
| `SMO` | `foco-imediato` | intake ruim distorce todo o resto | filas, contratos, handoff patterns, attack sequence | aging, SLA e volume reais | provar fila de entrada e classificacao real | tratar backlog amorfo como capacidade insuficiente |
| `TCT` | `foco-imediato` | sem owner real o modelo vira teatro | RACI, contracts, rhythms, gates | owners atuais e backlog estrutural vivo | provar owner de jornada e arbitragem real | transformar o time em PMO decorativo |
| `BSR` | `foco-imediato` | pode esconder CRM, billing, RH e reporting na mesma fila | journey gaps, sector overlays, candidate reviews | stack de negocio e backlog por processo | segmentar a fila antes de criar novos dominios | chamar qualquer backlog administrativo de `business systems` |
| `WOM` | `foco-condicionado` | o usuario pediu squads e pessoas, mas isso depende de carga real | topology grid, staffing shape, intervention playbook | organograma, on-call, dependencia de herois | usar o dominio para desafiar promessas e cobertura | inventar headcount final |
| `CAA` | `foco-secundario` | importante, mas nao pode liderar a operacao sem prova de processo | evidence rules, freshness, exceptions, gates | regime regulatorio e evidence source reais | provar excecao e remediation reais | usar controle como substituto de owner operacional |

## Board De Bloqueios

| Bloqueio | Severidade | Dominios afetados | Se continuar ausente | Sinal de que ja da para baixar |
|---|---|---|---|---|
| jornadas criticas reais | critica | `RMI`, `SMO`, `TCT`, `WOM` | coverage e `24/7` continuam parcialmente especulativos | 3 jornadas com impacto e owner |
| topologia atual de times e on-call | critica | `WOM`, `RMI`, `SEC`, `SMO` | squads continuam no nivel de forma, nao de calibracao | organograma, escalas e coverage atual |
| stack financeira e de business systems | alta | `BSR`, terceira camada financeira | risco de split ou ativacao errados | top sistemas, owner e backlog proprio |
| historico recente de incidentes e falhas | alta | `RMI`, `SEC`, `DDR`, `RDE` | atividades em andamento continuam `nao evidenciadas` | 5 eventos recentes com owner e desfecho |
| pressao regulatoria especifica | media-alta | `CAA`, candidatos regulatorios, `IAM` | dominio regulatorio continua hipotetico | janela, relatorio e impacto real |

## Sequencia De Decisao Recomendada

1. Provar jornada e coverage.
2. Provar owner atual e fila real.
3. Segmentar backlog misturado.
4. So depois discutir split, especializacao ou reforco estrutural.
5. So depois discutir staffing shape forte e capacidade de longo prazo.

## Regras De Regressao Para Steering

- se a prova de jornada expirar, qualquer afirmacao forte de `24/7` deve regredir
- se um dominio especializado nao mostrar fila, perda ou excecao real, ele volta para `R1`
- se `CAA` continuar aparecendo como dono da remediacao, o desenho de controle deve ser rebaixado
- se `BSR` nao for segmentado e continuar absorvendo processos heterogeneos, qualquer discussao sobre novos dominios financeiros deve ser congelada

## Perguntas Que A Thread Deve Se Fazer Em Toda Rodada

- o que esta mais perto de virar teatro: `24/7`, especializacao, staffing ou controle?
- qual dominio parece importante no discurso, mas ainda nao mostrou fila ou perda?
- qual bloqueio, se resolvido agora, mudaria mais o desenho do resto?
- estamos usando a proxima rodada para descobrir verdade ou para enfeitar o operating model?

## Melhoria Sobre A Rodada Anterior

- antes a thread sabia priorizar e sabia em que ordem atacar
- agora ela tambem sabe o que ja esta liberado, o que continua proibido e qual decisao deve ser tomada primeiro
- isso reduz o risco de cada rodada gerar documentos bons, mas dispersos
