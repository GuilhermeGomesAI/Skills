# Technology Operations - Intervention Portfolio Sequencer

## Objetivo

Converter achados, clusters e diagnósticos em um portfólio sequenciado de intervenções. Este documento responde à pergunta "depois de entender o problema, qual mudança entra agora, qual fica para depois e qual ainda deve permanecer bloqueada por falta de evidência".

Usar [observed-issue-diagnosis-rubric.md](observed-issue-diagnosis-rubric.md) para classificar cada achado.
Usar [issue-cluster-escalation-matrix.md](issue-cluster-escalation-matrix.md) para consolidar vários achados.
Usar [capacity-intervention-playbook.md](capacity-intervention-playbook.md) para o tipo de intervenção.
Usar [pilot-steering-board.md](pilot-steering-board.md) para respeitar bloqueios e decisões proibidas.
Usar [recurring-review-packet.md](recurring-review-packet.md) para comparar se a sequência melhorou entre rodadas.

## Regra Central

- nem toda intervenção correta entra agora
- a sequência certa costuma ser:
  1. parar a ilusão
  2. corrigir boundary
  3. segmentar fila
  4. padronizar ou reduzir toil
  5. revisar coverage e topologia
  6. só então discutir especialização, hiring ou novo domínio

## Eixos De Priorização

| Eixo | Pergunta |
|---|---|
| força da evidência | já há prova observada ou ainda é inferência bem construída? |
| reversibilidade | se errarmos, dá para voltar sem alto custo político ou operacional? |
| redução de blast radius | a mudança diminui risco transversal ou só melhora um ponto local? |
| dependência de outras mudanças | ela depende de boundary, jornada ou source of truth ainda não resolvidos? |
| custo de coordenação | quantos times e fóruns precisam mudar junto para isso funcionar? |

## Lanes Do Portfólio

### Lane 0. Parar De Fingir

Entram aqui mudanças que rebaixam claims fracos antes de qualquer redesenho.

| Exemplo | Quando entra | O que destrava |
|---|---|---|
| rebaixar claim de `24x7-primary` | coverage não provada | leitura honesta de capacidade |
| parar de chamar backlog misturado de domínio maduro | `BSR` ou `SEC` misturando jornadas | segmentação correta |
| marcar especialização de volta em `R1` | fila, perda ou owner não apareceram | evita time novo cosmético |

### Lane 1. Correção De Boundary

Entram aqui mudanças de owner, handoff e contrato.

| Exemplo | Quando entra | O que destrava |
|---|---|---|
| corrigir `SMO -> RMI` | reroute e severidade instáveis | intake confiável |
| corrigir `SEC <-> IAM <-> HRO` | stale access e offboarding quebrado | leitura real de IAM |
| corrigir `DDR -> BSR -> CAA` após restore | restore técnico sem reconciliação funcional | encerramento real de incidente |

### Lane 2. Segmentação De Fila

Entram aqui mudanças para separar trabalho heterogêneo sem ainda criar time novo.

| Exemplo | Quando entra | O que destrava |
|---|---|---|
| separar `BSR` por CRM, billing, RH ou reporting | aging alto e tipos de item misturados | leitura real de domínio |
| separar fila de fraude da fila de segurança infra | alertas e casos manuais concorrendo | possível `fraud-ops` futuro |
| separar pipeline, store e consumo | dado ruim tratado como um problema só | possível `dataops` futuro |

### Lane 3. Padronização E Remoção De Toil

Entram aqui mudanças técnicas ou de processo que reduzem ruído recorrente.

| Exemplo | Quando entra | O que destrava |
|---|---|---|
| limpar alert quality | on-call saturado por ruído | discussão real sobre coverage |
| reforçar paved roads | exceção manual recorrente | throughput com menos caos |
| aproximar evidência do processo | `CAA` forte e execução fraca | controle vivo |

### Lane 4. Coverage E Topologia

Entram aqui mudanças de promessa operacional e formato do time.

| Exemplo | Quando entra | O que destrava |
|---|---|---|
| rever promessa fora de horário | `coverage-mismatch` provado | escalas honestas |
| mover parte da execução para chapter ou embedded | backlog específico recorrente | throughput com menos fila central |
| fortalecer `platform-as-product` | toil transversal e drift altos | redução de dependência manual |

### Lane 5. Especialização E Domínio

Entram aqui as respostas mais caras e menos reversíveis.

| Exemplo | Quando entra | O que destrava |
|---|---|---|
| subir `iam-operations` para `R2/R3` | JML, stale access e auditoria provados | fila própria ou chapter forte |
| subir `fraud-ops` | fila manual, perda e decisão humana provadas | célula dedicada |
| discutir `finance-systems-ops` | backlog próprio de billing/ERP e stack distinta | split estrutural |
| discutir `payments-operations` | jornada de pagamento, perda e handoff recorrente provados | terceira camada legítima |

## Ordem Recomendada De Movimentos

1. Primeiro executar tudo que estiver em `Lane 0` e `Lane 1`.
2. Depois resolver o que estiver em `Lane 2` quando a fila estiver mascarando jornadas.
3. Só então investir em `Lane 3` quando o problema não for apenas ownership.
4. `Lane 4` depende de jornada, carga e coverage já mais provadas.
5. `Lane 5` só entra com evidência forte, repetição e custo de erro claros.

## Regras De Bloqueio

- não permitir intervenção de `Lane 5` se ainda houver item crítico pendente em `Lane 1`
- não permitir hiring forte se a fila ainda estiver heterogênea
- não permitir `24x7` mais amplo se a jornada ainda estiver mal classificada
- não permitir domínio novo se a stack real ainda não separar claramente a jornada

## Perguntas Críticas Obrigatórias

- esta mudança corrige causa ou só redistribui sintoma?
- existe alguma intervenção menor que ainda não foi tentada no modelo?
- a mudança reduz o cluster dominante ou só responde ao achado mais barulhento?
- estamos usando a evidência para sequenciar ou só para legitimar uma decisão já desejada?

## Leitura Crítica

- a thread agora não só sabe diagnosticar e consolidar achados; ela sabe em que ordem responder
- isso reduz bastante o risco de backlog de mudanças incoerente, onde um time é criado antes de boundary básico ou coverage honesta
- o principal limite continua sendo o mesmo: a sequência está pronta para uso, mas ainda não foi alimentada por portfólio real de achados em campo

## Melhoria Sobre A Rodada Anterior

- antes a thread sabia consolidar vários achados em uma resposta estrutural
- agora ela também sabe sequenciar várias respostas sem misturar correção imediata, reorganização, coverage e ativação de domínio
- isso melhora a qualidade do portfólio de mudanças e reduz reorg reflexa
