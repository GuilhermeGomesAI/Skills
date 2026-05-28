# Technology Operations - Issue Cluster Escalation Matrix

## Objetivo

Transformar multiplos achados observados em decisao estrutural coerente. Este documento responde a pergunta "quando varios sintomas aparecem juntos, qual resposta consolidada faz sentido: corrigir ownership, separar fila, rever coverage, abrir chapter, reforcar topologia ou ativar dominio".

Usar [observed-issue-diagnosis-rubric.md](observed-issue-diagnosis-rubric.md) para classificar cada achado.
Usar [capacity-intervention-playbook.md](capacity-intervention-playbook.md) para escolher o tipo de intervencao.
Usar [topology-decision-grid.md](topology-decision-grid.md) para decidir o formato organizacional.
Usar [specialization-activation-matrix.md](specialization-activation-matrix.md) para ativacao de especializacoes.
Usar [journey-gap-decision-matrix.md](journey-gap-decision-matrix.md) para lacunas de terceira camada.
Usar [pilot-steering-board.md](pilot-steering-board.md) para preservar decisoes proibidas e foco atual.

## Regra Central

- um achado isolado quase nunca justifica desenho novo
- um cluster coerente de achados pode justificar mudanca estrutural
- a consolidacao correta depende de repeticao, jornada, owner, coverage e tipo dominante de diagnostico

## Sequencia De Consolidacao

1. classificar cada achado pelo `observed-issue-diagnosis-rubric.md`
2. agrupar os achados por jornada
3. verificar se o cluster dominante e de `fila`, `boundary`, `coverage`, `controle`, `padronizacao`, `measurement` ou `gap de dominio`
4. escolher a menor resposta estrutural capaz de reduzir o cluster
5. bloquear qualquer resposta maior que a evidencia atual nao sustente

## Matriz De Escalada

| Cluster observado | Sinal de que e um cluster real | Leitura correta | Primeira resposta estrutural | Escalada seguinte so se persistir | Resposta proibida cedo demais |
|---|---|---|---|---|---|
| `boundary-confusion` recorrente na mesma jornada | 2 ou mais achados no mesmo fluxo com owner difuso | problema de desenho e handoff | clarificar owner, contract e `RACI` | split local, chapter ou fila dedicada | criar time novo sem corrigir o dono atual |
| `queue-overload` em fila heterogenea | aging alto + tipos de item muito diferentes | problema de segmentacao de backlog | separar por jornada, risco ou processo | subdominio ou chapter proprio | contratar antes de separar a fila |
| `coverage-mismatch` em jornada critica | promessa fora de horario sem escala ou com saturacao recorrente | problema de compromisso operacional, nao so de gente | rever promessa, escalacao e uso real | reforco de escala ou `24x7-command-cell` | declarar `24x7` pleno com base so em dor declarada |
| `control-process-gap` em varios processos | evidencias boas, processo ruim e excecao eterna | controle mais maduro que operacao | aproximar prova do processo e endurecer expiracao | champions locais ou reforco em `CAA` | ampliar controle central sem melhorar execucao |
| `tooling-standardization-gap` recorrente | excecao tecnica repetida, toil alto, drift ou setup manual | falta de padrao ou plataforma suficiente | padronizar, remover excecao recorrente, fortalecer paved roads | reforco de `CPO`/platform-as-product | automatizar caos ou criar time extra cedo |
| `measurement-blindness` em jornada critica | opinioes fortes, owner fraco, fonte ausente, SLO inexistente | problema de visibilidade e source of truth | exigir prova minima, source of truth e dono | reavaliar maturidade e claims de cobertura | discutir topologia forte sem medir a operacao |
| `domain-gap` repetido com jornada, stack e handoff provados | dor recorrente atravessando times que ja tem boundary razoavel | vacuo legitimo entre dominios atuais | chapter, fila dedicada ou `R2` da especializacao | `R3/R4` ou terceira camada | chamar qualquer backlog misturado de novo dominio |

## Clusters Mais Provaveis Por Time

| Time | Cluster mais provavel | O que normalmente significa | O que normalmente NAO significa |
|---|---|---|---|
| `SMO` | `boundary-confusion` disfarcado de `queue-overload` | intake e severidade ruins | que o service desk precisa crescer automaticamente |
| `RMI` | `coverage-mismatch` com sombra de `domain-gap` | jornada critica mal provada ou mal coberta | que todo incidente recorrente exige mais SRE |
| `SEC` | `boundary-confusion` entre secops, IAM e fraude | alerta chega sem separacao operacional | que tudo deve virar SOC forte ou fraude cell |
| `BSR` | `queue-overload` + `domain-gap` | backlog mistura CRM, billing, RH e reporting | que qualquer dor corporativa exige time financeiro novo |
| `CAA` | `control-process-gap` | trilha existe, processo nao fecha | que compliance central precisa crescer por si so |
| `WOM` | `coverage-mismatch` + `measurement-blindness` | promessa de squad ou plantao maior que a prova atual | que headcount final ja esta claro |

## Clusters Mais Provaveis Por Especializacao

| Especializacao | Cluster que pode justificar subida | Evidencia que ainda precisa existir |
|---|---|---|
| `iam-operations` | `boundary-confusion` + `queue-overload` em JML/privilegio | stale access, falha JML, owner de fluxo e volume reais |
| `fraud-ops` | `queue-overload` + `domain-gap` em fila manual de fraude | perda, chargeback, falso positivo e decisao humana reais |
| `dataops` | `measurement-blindness` + `domain-gap` em pipeline e dataset | owner de dataset, falha recorrente e impacto de consumo |
| `hr-systems-ops` | `boundary-confusion` + `domain-gap` em RH-IAM-folha | falha recorrente e acoplamento sistemico provados |
| `finops` | `measurement-blindness` + `queue-overload` de custo sem owner | showback real, anomalia e conflito custo x resiliencia |

## Clusters Que Podem Justificar Terceira Camada

| Candidato | Cluster minimo esperavel | Sinais que tornam isso defensavel |
|---|---|---|
| `payments-operations` | `domain-gap` + `coverage-mismatch` | jornada de pagamento propria, perda, settlement e handoff quebrado recorrente |
| `finance-systems-ops` | `queue-overload` + `domain-gap` | backlog proprio de billing/ERP e stack financeira distinta de CRM |
| `reconciliation-ops` | `queue-overload` + `control-process-gap` | break queue, aging e impacto de fechamento recorrentes |
| `regulatory-reporting-ops` | `domain-gap` + `control-process-gap` | janela regulatoria, producao do numero e reconciliacao manual recorrentes |

## Regras De Bloqueio

- se o cluster puder ser reduzido com boundary claro, nao ativar dominio novo
- se o cluster depender de jornada ainda nao provada, nao subir coverage nem staffing
- se a fila estiver misturada, nao usar aging bruto como argumento de hiring
- se o processo nao tiver source of truth, nao usar controles bonitos como prova de maturidade

## Perguntas Criticas Obrigatorias

- este conjunto de achados prova vacuo real ou so desencontro entre os donos atuais?
- a resposta menor possivel ja foi realmente tentada no modelo?
- estamos escalando por repeticao observada ou por desconforto politico?
- o cluster esta concentrado numa jornada ou espalhado por falta de classificacao?
- o remedio proposto reduz o cluster dominante ou so muda o lugar onde ele aparece?

## Leitura Critica

- a thread agora consegue sair do diagnostico de um achado para a consolidacao de varios achados sem perder rigor
- isso reduz o risco de cada sintoma puxar um reorg diferente e o piloto virar remendo estrutural incoerente
- o principal limite continua sendo o mesmo: sem achados reais agrupados, a matriz esta pronta para uso, mas ainda nao foi exercitada em campo

## Melhoria Sobre A Rodada Anterior

- antes a thread sabia diagnosticar um achado observado
- agora ela tambem sabe consolidar varios achados numa resposta estrutural menor, mais coerente e menos inflada
- isso melhora a qualidade das recomendacoes e reduz o risco de time novo como reflexo
