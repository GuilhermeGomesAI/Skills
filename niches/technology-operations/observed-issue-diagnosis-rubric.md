# Technology Operations - Observed Issue Diagnosis Rubric

## Objetivo

Classificar achados observados em piloto sem confundir sintoma, tipo de pressao e causa estrutural. Este documento responde a pergunta "quando um incidente, backlog, excecao ou falha aparece, qual problema estrutural ele realmente indica e qual e a primeira resposta correta".

Usar [journey-activity-validation-map.md](journey-activity-validation-map.md) para ligar o achado a jornada correta.
Usar [activity-proof-and-pressure-matrix.md](activity-proof-and-pressure-matrix.md) para a prova minima da atividade.
Usar [capacity-intervention-playbook.md](capacity-intervention-playbook.md) para escolher a intervencao.
Usar [trigger-threshold-matrix.md](trigger-threshold-matrix.md) para decidir o proximo passo.
Usar [assumption-challenge-log.md](assumption-challenge-log.md) para testar se o achado esta inflando uma premissa fraca.

## Regra Central

- um mesmo sintoma pode parecer problema de capacidade e ser problema de boundary
- o objetivo deste rubric nao e encontrar todas as causas; e impedir a primeira decisao errada
- cada achado deve sair com:
  - `jornada primaria`
  - `atividade mais implicada`
  - `tipo de diagnostico dominante`
  - `resposta inicial correta`
  - `resposta proibida enquanto a causa nao for provada`

## Tipos De Diagnostico

| Tipo | O que significa | Risco se confundido |
|---|---|---|
| `queue-overload` | o trabalho existe, mas esta acumulando ou envelhecendo | contratar cedo demais ou normalizar aging |
| `boundary-confusion` | a atividade existe, mas passa errada entre donos | abrir time novo para esconder conflito de ownership |
| `coverage-mismatch` | a promessa operacional nao bate com horario, escala ou carga real | declarar `24x7` como valor e nao como compromisso |
| `control-process-gap` | o controle esta melhor documentado que o processo que deveria provar | empilhar evidencia sem corrigir a execucao |
| `tooling-standardization-gap` | toil, excecao ou variacao tecnica estao dominando | automatizar caos ou inflar plataforma cedo |
| `domain-gap` | a jornada mostra vacuo legitimo entre times atuais | chamar qualquer dor recorrente de novo dominio |
| `measurement-blindness` | o time acha que opera, mas nao mede owner, fonte ou resultado | tratar opiniao como baseline operacional |

## Matriz De Diagnostico

| Achado observado | Jornada mais provavel | Atividade mais implicada | Diagnostico dominante | Evidencia que confirma | Evidencia que pode refutar | Primeira resposta correta | Resposta errada comum |
|---|---|---|---|---|---|---|---|
| ticket critico reaberto ou reroteado varias vezes | disponibilidade de servico | classificar incidente critico | `boundary-confusion` | owner inicial fraco, severidade oscilando, reroute repetido | fila pequena, mas tempo alto por causa de falta de gente real | corrigir intake e boundary `SMO -> RMI/TCT` | contratar mais triagem sem corrigir criterio |
| backlog alto e heterogeneo em `BSR` | CRM, approvals, reporting, billing | manter integridade de approval flow | `queue-overload` com sombra de `domain-gap` | aging alto, tipos diferentes de item na mesma fila | backlog pequeno, mas dois processos criticos sem dono | segmentar por jornada antes de split estrutural | criar `finance-systems-ops` so porque o backlog parece feio |
| on-call saturado por alertas acionaveis duvidosos | disponibilidade de servico | revisar alertas e SLOs | `measurement-blindness` ou `tooling-standardization-gap` | ruido alto, runbook fraco, SLO ausente | jornada critica real com baixa redundancia e poucos alertas, mas severos | limpar alert quality e provar SLO | abrir mais escala antes de reduzir ruido |
| containment de seguranca piorando indisponibilidade | disponibilidade / identidade | containment com impacto operacional | `boundary-confusion` | blast radius mal definido, aprovacao ambigua, impacto comercial tardio | ataque real exigindo decisao imediata com tradeoff claro | endurecer contract `SEC <-> RMI/CPO/BSR` | centralizar tudo em `SEC` |
| stale access e desligamento sem revogacao | identidade e people lifecycle | revogar acesso em offboarding | `boundary-confusion` com traço de `coverage-mismatch` | evento de RH, revogacao tardia, owner difuso | processo baixo volume com uma excecao isolada | corrigir ciclo JML e dono ponta a ponta | declarar `iam-operations` plenamente necessario sem volume |
| restore concluido tecnicamente, mas negocio ainda parado | transacao critica ou dado critico | provar restore e recovery | `domain-gap` ou `control-process-gap` | restaurou store, mas nao reconciliou consumo | dados voltaram e owner funcional confirmou operacao | exigir validacao funcional apos restore | encerrar incidente no sucesso tecnico do restore |
| evidence pack forte com excecao sempre renovada | trilha de evidencias e reporte | fechar excecao de controle | `control-process-gap` | data, owner e pack existem, mas remediation nao fecha | excecao rarissima com plano curto e owner forte | challenge duro e expiração real | aceitar renovacao porque a prova esta bonita |
| pipeline verde e numero de negocio errado | pipeline e dataset critico | operar falha de pipeline critico / reconciliar confianca de report | `measurement-blindness` com traço de `domain-gap` | pipeline entrega, mas consumo/owner diverge | problema isolado de dashboard sem uso operacional | separar pipeline, dataset owner e consumidor | chamar tudo de problema de BI |
| pedido insistente de time novo sem fila provada | qualquer jornada | decidir time especializado | `boundary-confusion` ou `measurement-blindness` | dor narrada, mas sem backlog, perda ou carga | workload real e recorrente com dono temporario sobrecarregado | manter em `R1/R2` e pedir prova da jornada | criar celula para sinalizar maturidade |
| escala fora de horario declarada, mas sem agenda real | disponibilidade, seguranca ou service desk | revisar carga e cobertura | `coverage-mismatch` | promessa `24x7`, mas sem rota, sem ack e sem runbook | escalacao pontual terceirizada bem definida | rebaixar claim e provar cobertura observada | dimensionar headcount antes de provar uso |

## Heuristicas De Desempate

Quando um achado parecer caber em dois tipos:

1. se o owner muda mais que o volume, diagnosticar `boundary-confusion` primeiro
2. se o volume cresce sem owner mudar, testar `queue-overload` primeiro
3. se o horario prometido falha antes do backlog crescer, testar `coverage-mismatch`
4. se a evidencia existe, mas o processo nao fecha, testar `control-process-gap`
5. se a ferramenta varia demais ou a excecao vira rotina tecnica, testar `tooling-standardization-gap`
6. so chamar `domain-gap` quando jornada, stack e handoff provarem que os times atuais ja nao sustentam o problema

## Times Mais Expostos A Diagnostico Errado

| Time | Diagnostico que mais o distorce | Por que isso importa |
|---|---|---|
| `SMO` | `queue-overload` no lugar de `boundary-confusion` | intake ruim parece falta de gente com facilidade |
| `RMI` | `coverage-mismatch` no lugar de `domain-gap` | incidente financeiro pode parecer só problema de plantao |
| `SEC` | `queue-overload` no lugar de boundary entre seguranca, IAM e fraude | tudo chega como alerta e vira massa indiferenciada |
| `BSR` | `queue-overload` no lugar de split de jornada | backlog misturado mascara dominios diferentes |
| `CAA` | `control-process-gap` no lugar de melhoria operacional real | evidencia forte pode disfarcar processo fraco |
| `WOM` | `coverage-mismatch` no lugar de boundary e promessa ruim | headcount vira resposta reflexa |

## Perguntas Criticas Obrigatorias

- este achado mostra falta de gente ou falta de desenho?
- a dor esta no tempo, no dono ou no horario?
- se eu corrigir boundary, o sintoma cai sem contratar?
- o que neste achado ainda e opiniao e o que ja e prova?
- estamos tentando usar novo time para esconder uma fila mal segmentada?

## Leitura Critica

- a thread agora nao so coleta e valida; ela diagnostica melhor o tipo do problema
- isso reduz muito o risco de escalar resposta errada para um sintoma verdadeiro
- o principal limite continua sendo o mesmo: sem empresa real, o rubric esta pronto para uso, mas ainda nao tem achados observados para classificar

## Melhoria Sobre A Rodada Anterior

- antes a thread sabia qual atividade validar e qual jornada isso sustentava
- agora ela tambem sabe como interpretar o achado sem cair no remedio estrutural errado
- isso torna a critica mais operacional e menos teorica
