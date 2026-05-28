# Technology Operations - Activity Proof And Pressure Matrix

## Objetivo

Traduzir o ledger de atividades em prova minima e sinais de pressao. Este documento responde a pergunta "o que precisa existir para provar que uma atividade esta viva e em que ponto ela deixa de caber no desenho atual".

Usar [activity-ownership-ledger.md](activity-ownership-ledger.md) para a lista das atividades.
Usar [operational-signal-catalog.md](operational-signal-catalog.md) para sinais por time e jornada.
Usar [capacity-intervention-playbook.md](capacity-intervention-playbook.md) para decidir a intervencao correta.
Usar [specialization-activation-matrix.md](specialization-activation-matrix.md) para saber quando uma atividade pode justificar fila ou celula propria.
Usar [evidence-freshness-matrix.md](evidence-freshness-matrix.md) para nao tratar fotografia velha como prova viva.

## Regra Central

- atividade sem prova minima vira narrativa
- atividade com pressao alta nao exige automaticamente contratacao; primeiro exige boundary e resposta correta
- o melhor uso desta matriz e frear duas ilusoes: "ja operamos isso" e "precisamos criar um time novo agora"

## 1. Prova E Pressao Das Atividades Base

| Atividade | Prova minima de execucao | Sinal de pressao relevante | Primeira resposta correta | Resposta errada comum | Trigger de topologia ou capacidade |
|---|---|---|---|---|---|
| classificar incidente critico | ticket com severidade, owner inicial, impacto e destino de fila (`E2`) | tickets criticos sem classificacao ou alta reabertura (`E2` e `E3`) | corrigir intake, criterio e handoff `SMO -> RMI` | contratar mais gente para a fila sem arrumar classificacao | reforcar `SMO` so se volume e aging continuarem altos depois do ajuste |
| arbitrar ownership difuso | item com owner final, dependencia explicita e decisao registrada (`E2`) | mesmo tema rodando em varios foruns sem dono (`E2`) | concentrar decisao e clarificar boundary em `TCT` | abrir novo comite ou novo time | revisar topologia apenas se o mesmo conflito voltar por jornadas distintas |
| revisar alertas e SLOs | SLO com fonte, alerta acionavel e runbook associado (`E2`) | ruido alto, servico critico sem SLO, MTTR subindo (`E2` e `E3`) | reduzir ruido e definir fonte observavel | dizer que falta mais SRE antes de provar ruido ou jornada | reforcar `RMI` apenas se on-call continuar saturado apos cleanup estrutural |
| comandar incidente maior | timeline, dono de recovery, comunicacao e decisao de mitigacao (`E2`) | incidentes recorrentes com mesma causa ou command sem owner (`E2` e `E3`) | remediation estrutural e review de comando | transformar `RMI` em suporte premium de tudo | revisar `24x7` ou coverage se jornadas reais provarem uso recorrente |
| readiness de release | checklist, rollback path, observabilidade minima e aprovacao (`E2`) | rollback improvisado, failure rate subindo, gates vazios (`E2` e `E3`) | endurecer readiness e blast radius | criar burocracia ou CAB cosmetico | chapter mais forte de release se varios squads repetirem a mesma falha |
| change emergencial | racional, risco aceito, aprovadores e janela (`E2`) | emergencia virando atalho de rotina (`E2` e `E3`) | restringir uso e auditar excecao | normalizar bypass porque "o negocio pediu" | reforco de governance antes de qualquer hiring |
| provisionar ambiente padrao | log de provisionamento, template usado e excecao registrada (`E2`) | lead time alto, muita excecao manual, drift crescente (`E2` e `E3`) | melhorar paved roads e remover excecao recorrente | criar mais time de plataforma sem reduzir manualidade | reforcar `CPO` como produto interno se a demanda for recorrente e transversal |
| provar restore e recovery | restore test com tempo, consistencia e owner (`E2`) | teste atrasado, falhando ou recovery so no discurso (`E2` e `E3`) | parar narrativa de prontidao e corrigir base | chamar isso de incidente de banco isolado e seguir | reforcar `DDR` ou coverage de crisis only se stores criticos acumularem risco real |
| triar alerta de seguranca | alerta classificado com proximo passo e dono (`E2`) | triagem lenta, falso positivo alto, fila ruidosa (`E2` e `E3`) | melhorar fonte, coverage e boundary com IAM/fraude | inflar secops sem separar filas | avaliar `IAM` ou `FRO` quando a pressao vier de dominios especificos |
| containment com impacto operacional | decisao de containment, blast radius e aprovador (`E2`) | containment colateral frequente ou tardio (`E2` e `E3`) | endurecer contract `SEC <-> RMI/CPO/BSR` | centralizar tudo em seguranca | coverage dedicada so com eventos frequentes e risco real |
| conceder acesso privilegiado | justificativa, owner, aprovacao e expiracao (`E2`) | volume alto, stale access, aprovacao informal (`E2` e `E3`) | organizar JML, recertificacao e SLA de acesso | criar IAM cell sem evidenciar ciclo quebrado | subir `IAM` para `R2/R3` com ciclo mal controlado recorrente |
| revogar acesso em offboarding | revogacao reconciliada com evento de desligamento (`E2`) | desligamento sem revogacao coordenada (`E2` e `E3`) | corrigir handoff `HRO -> IAM -> SEC` | jogar a culpa inteira em RH ou SEC | especializar apenas se houver falha recorrente e multiplos sistemas |
| governar migracao e schema | change record, rollback e owner (`E2`) | mudanca sem rollback ou store critico fragil (`E2` e `E3`) | endurecer gate tecnico e review de `DDR` | empurrar para squad sem disciplina minima | reforcar chapter/fila de database reliability se mudancas forem volumosas |
| operar falha de pipeline critico | log, owner do dataset, recovery e impacto do consumo (`E2`) | pipeline recorrente sem owner ou dado quebrando negocio (`E2` e `E3`) | separar problema de store, pipeline e consumo | chamar qualquer problema de dado de `dataops` | subir `DOP` so quando houver pipeline/dataset criticos recorrentes |
| manter integridade de approval flow | trilha de aprovacao, bypass e compensacao (`E2`) | aprovacoes paralelas, email fora do sistema, regra ignorada (`E2` e `E3`) | consertar fluxo e segmentar backlog de `BSR` | abrir novo time financeiro antes de segmentar o processo | splitar `BSR` quando billing/RH/reporting provarem jornadas proprias |
| reconciliar confianca de report | fonte, divergencia, owner e acao corretiva (`E2`) | report bonito e numero fraco, divergencia recorrente (`E2` e `E3`) | ligar numero a owner e reconciliacao | tratar como problema de BI sem impacto operacional | `finance-systems-ops` ou `regulatory-reporting-ops` so com jornada real |
| refresh de evidencias | evidence pack com data, reviewer e source of truth (`E2`) | evidencia stale ou ritual sem uso real (`E2` e `E3`) | aproximar a prova do processo e do dono | coletar screenshot para agradar auditoria | champions locais antes de ampliar `CAA` |
| fechar excecao de controle | excecao com dono, prazo, compensacao e fechamento (`E2`) | excecao vencida ou renovacao automatica (`E2` e `E3`) | challenge duro e expiracao inegociavel | naturalizar excecao porque a remediacao e dificil | reforco de governance antes de estrutura nova |
| revisar carga e cobertura | mapa de carga, coverage, dependencia de heroi (`E2`) | on-call saturado, jornada sem cobertura, backlog envelhecido (`E2` e `E3`) | revisar promessa, ownership e topologia | inventar headcount final cedo demais | hiring ou escala nova so depois de separar boundary e fila |
| decidir time especializado | gatilho, fila, perda ou risco, e dono temporario (`E2`) | pressao politica por maturidade sem workload provado (`E2`) | usar `R1-R4`, chapter e fila embutida primeiro | criar time para parecer maduro | ativar celula propria so com volume, risco e boundary provados |

## 2. Prova E Pressao Das Atividades Especializadas

| Atividade especializada | Prova minima que falta hoje | Sinal de pressao que justificaria subir estado | Primeira resposta correta |
|---|---|---|---|
| custo x resiliencia (`finops`) | gasto sem owner, anomalia e conflito real custo x performance (`E3`) | cloud cost sem alocacao, corte cego ou margem sensivel pressionada (`E3`) | chapter dentro de `CPO` antes de time proprio |
| JML e recertificacao (`iam-operations`) | stale access, excecao vencida, jornada sensivel mal controlada (`E3`) | pressao de auditoria, revogacao falhando, privilegio sensivel recorrente (`E3`) | fila dedicada ou chapter antes de celula propria |
| qualidade e recovery de pipeline (`dataops`) | pipeline critico, dataset sem owner, falha de qualidade com impacto (`E3`) | consumidor critico quebrando por dado ruim repetidamente (`E3`) | separar pipeline de store e consumo antes de split forte |
| decisao manual de fraude (`fraud-ops`) | fila manual, perda, falso positivo ou chargeback relevante (`E3`) | caso recorrente e pressao financeira/regulatoria (`E3`) | celula ou war-room de fraude so com prova da jornada |
| RH-IAM-folha (`hr-systems-ops`) | falha real de onboarding/offboarding ou folha (`E3`) | people data sensivel, erro recorrente ou multiplos sistemas sem owner (`E3`) | chapter em `BSR` com `IAM` antes de time proprio |

## 3. Zonas Onde A Thread Ainda Pode Se Iludir

- confundir prontidao de desenho com prova viva de execucao
- usar cadencia de referencia como se fosse cadencia observada
- chamar pressao de backlog de "falta de time" antes de separar atividades que nao deveriam dividir fila
- promover especializacao porque o nome parece maduro, nao porque a jornada provou volume e risco
- tomar atividade documental da propria thread como se fosse atividade operacional da empresa-alvo

## 4. Leitura Consolidada

### O que melhorou de forma material

- agora a thread nao so sabe qual atividade existe; ela sabe qual prova minima deveria existir
- ficou mais facil separar atividade forte em desenho de atividade forte em campo
- a conversa de capacidade melhorou porque o modelo agora mostra a ordem correta: prova, boundary, pressao, so depois topologia ou hiring

### O que continua fraco

- quase toda a coluna de prova minima continua bloqueada por ausencia de empresa-alvo
- os sinais de pressao ainda sao referenciais; a thread nao trouxe volumetria real
- o modelo segue forte em disciplina de decisao e fraco em observacao de workload

### O que precisa ser aprofundado

1. transformar as provas minimas das atividades mais sensiveis em checklist de coleta para piloto real
2. ligar cada atividade critica a uma jornada concreta de negocio
3. medir onde a pressao observada e de fila, onde e de boundary e onde e de coverage

## Melhoria Sobre A Rodada Anterior

- antes a thread tinha ledger de atividades, mas ainda nao dizia qual prova tornaria cada atividade defensavel
- agora ela tambem sabe quando a pressao de uma atividade justifica chapter, fila dedicada ou ativacao de dominio
- isso reduz o risco de usar o nome da atividade como substituto de evidência
