# Technology Operations - Interteam Service Contracts

## Objetivo

Transformar handoff em contrato operacional e nao em expectativa vaga. Este documento responde a pergunta "o que um time deve entregar ao outro, em que prazo, com qual payload e com qual prova de fechamento".

Usar [process-raci-matrix.md](process-raci-matrix.md) para ownership dos processos.
Usar [handoff-failure-pattern-library.md](handoff-failure-pattern-library.md) para sinais de quebra.
Usar [operating-rhythm-map.md](operating-rhythm-map.md) para os ritos que revisam esses contratos.
Usar [journey-team-coverage-map.md](journey-team-coverage-map.md) para entender em quais jornadas cada contrato pesa mais.

## Regra De Leitura

- `Consumidor`: time que precisa do servico
- `Prestador`: time que responde pelo servico
- `Payload minimo`: o que precisa vir junto para o handoff nao falhar
- `Ack`: quando o prestador precisa reconhecer a solicitacao
- `Fechamento`: quando o consumidor pode considerar o servico entregue

## Contratos Base

### 1. Classificacao e Escalacao de Incidente

| Campo | Consolidacao |
|---|---|
| Consumidor | `RMI` |
| Prestador | `SMO` |
| Quando usar | incidente ou ticket com impacto relevante em servico ou jornada critica (`E2`) |
| Payload minimo | severidade proposta, impacto, servico afetado, sintomas, owner inicial, horario (`E2`) |
| Ack | imediato para `P0/P1`; ate 30 minutos para `P2` (`E2`) |
| Fechamento | incidente roteado com owner tecnico e proximo passo definidos (`E2`) |
| Evidencia obrigatoria | ticket classificado, timestamp, motivo da escalacao (`E2`) |
| Escalacao por falha | `TCT` se owner continuar difuso ou severidade oscilar sem decisao (`E2`) |
| Anti-pattern | mandar "esta ruim" sem dizer qual jornada ou qual impacto |

### 2. Escalacao para Substrato de Plataforma

| Campo | Consolidacao |
|---|---|
| Consumidor | `RMI` |
| Prestador | `CPO` |
| Quando usar | suspeita de problema de base, infraestrutura, rede, IAM de cloud ou recovery (`E2`) |
| Payload minimo | sinais observados, servico afetado, dependencia suspeita, mitigacao ou rollback tentados (`E2`) |
| Ack | ate 10 minutos em `P0/P1`; ate 1 hora em `P2` (`E2`) |
| Fechamento | diagnostico de substrato confirmado ou refutado, com owner seguinte definido (`E2`) |
| Evidencia obrigatoria | sinais, dependencia, hipoteses descartadas, proxima acao (`E2`) |
| Escalacao por falha | `TCT` se o handoff virar disputa de ownership (`E2`) |
| Anti-pattern | empurrar para cloud porque "parece infra" sem evidência minima |

### 3. Review de Containment com Impacto Operacional

| Campo | Consolidacao |
|---|---|
| Consumidor | `RMI` e dominio afetado |
| Prestador | `SEC` |
| Quando usar | containment de seguranca pode derrubar servico, acesso, receita ou jornada critica (`E2`) |
| Payload minimo | sinal de risco, blast radius estimado, ativo afetado, opcoes de containment (`E2`) |
| Ack | imediato em incidente ativo (`E2`) |
| Fechamento | containment aprovado com risco aceito, reviewer e impacto documentados (`E2`) |
| Evidencia obrigatoria | racional, aprovador, opcoes descartadas, efeito colateral esperado (`E2`) |
| Escalacao por falha | `TCT` se seguranca e operacao nao convergirem sobre impacto aceito (`E2`) |
| Anti-pattern | conter primeiro e descobrir o efeito depois |

### 4. Readiness e Rollback de Release

| Campo | Consolidacao |
|---|---|
| Consumidor | `RMI`, `SMO` e times que carregam on-call |
| Prestador | `RDE` |
| Quando usar | release relevante, mudanca emergencial ou rollback potencial (`E2`) |
| Payload minimo | checklist de readiness, rollback path, owner da mudanca, blast radius, observabilidade (`E2`) |
| Ack | antes da janela de release; imediato em rollback de emergencia (`E2`) |
| Fechamento | go/no-go ou rollback decidido, com owner e monitoracao definidos (`E2`) |
| Evidencia obrigatoria | aprovacao, checklist, plano de reversao, condicoes de abortar (`E2`) |
| Escalacao por falha | `TCT` quando a data pressiona mais que a prontidao (`E2`) |
| Anti-pattern | tratar rollback como detalhe tecnico que sera resolvido no incidente |

### 5. Acesso Privilegiado e Excecao de Identidade

| Campo | Consolidacao |
|---|---|
| Consumidor | time solicitante ou dono do sistema |
| Prestador | `IAM` quando ativado; antes disso `SEC` com apoio de `CAA` (`E2`) |
| Quando usar | acesso privilegiado, conta de servico sensivel, excecao temporaria ou recertificacao (`E2`) |
| Payload minimo | justificativa, owner, prazo, sistema afetado, aprovador, tipo de privilegio (`E2`) |
| Ack | mesmo dia util em demanda regular; imediato em incidente (`E2`) |
| Fechamento | acesso concedido ou negado com expiracao e trilha (`E2`) |
| Evidencia obrigatoria | aprovacao, expiracao, owner, revogacao prevista (`E2`) |
| Escalacao por falha | `CAA` se a excecao tentar virar regra operacional (`E2`) |
| Anti-pattern | aprovar por email e tentar reconstruir a trilha depois |

### 6. Offboarding e Revogacao de Acesso

| Campo | Consolidacao |
|---|---|
| Consumidor | `HRO` ou RH equivalente |
| Prestador | `IAM` com `SEC` consultado quando houver privilegio sensivel (`E2`) |
| Quando usar | desligamento, mudanca de funcao sensivel ou revogacao urgente (`E2`) |
| Payload minimo | evento de RH, horario efetivo, pessoa afetada, sistemas criticos, acessos sensiveis (`E2`) |
| Ack | imediato para desligamento critico; mesmo dia util no restante (`E2`) |
| Fechamento | revogacao comprovada e reconciliada com sistemas criticos (`E2`) |
| Evidencia obrigatoria | evento de RH, revogacao, reconciliacao, excecao se houver (`E2`) |
| Escalacao por falha | `TCT` e `CAA` quando o ciclo ficar sem dono claro (`E2`) |
| Anti-pattern | RH acreditar que pediu e IAM acreditar que RH ainda nao confirmou |

### 7. Restore e Validacao de Consistencia

| Campo | Consolidacao |
|---|---|
| Consumidor | `RMI` e dono da jornada afetada |
| Prestador | `DDR` |
| Quando usar | restore, corrupcao de dado, recuperacao de store critico (`E2`) |
| Payload minimo | store afetado, ultimo backup valido, impacto, owner funcional do consumo (`E2`) |
| Ack | imediato em incidente ativo (`E2`) |
| Fechamento | restore tecnico concluido e consistencia funcional validada (`E2` e `E3`) |
| Evidencia obrigatoria | prova de restore, consistencia, horario, owner do consumo (`E2`) |
| Escalacao por falha | `CAA` ou dono da jornada se o restore tecnico nao reabilitar a operacao (`E2` e `E3`) |
| Anti-pattern | encerrar incidente porque o banco voltou antes de validar a operacao |

### 8. Excecao de Controle e Compensacao

| Campo | Consolidacao |
|---|---|
| Consumidor | time executor do processo |
| Prestador | `CAA` |
| Quando usar | controle falho, approval fora do fluxo, evidência nativa ausente (`E2`) |
| Payload minimo | controle afetado, motivo, impacto, compensacao proposta, prazo, owner (`E2`) |
| Ack | mesmo ciclo semanal; imediato em risco alto (`E2`) |
| Fechamento | excecao aprovada com prazo ou recusada com remediation definida (`E2`) |
| Evidencia obrigatoria | racional, prazo, owner, compensacao, prova de encerramento (`E2`) |
| Escalacao por falha | `TCT` se a excecao virar backlog estrutural sem dono (`E2`) |
| Anti-pattern | chamar excecao de "temporaria" por varios meses seguidos |

### 9. Caso de Fraude ou Friccao Anomala

| Campo | Consolidacao |
|---|---|
| Consumidor | `BSR` ou `SEC` |
| Prestador | `FRO` quando ativado; antes disso `SEC` com `BSR` (`E2`) |
| Quando usar | fila manual, perda, falso positivo ou decisao humana recorrente (`E2` e `E3`) |
| Payload minimo | tipologia, valor ou friccao estimada, transacao/caso, racional de bloqueio/liberacao (`E2` e `E3`) |
| Ack | imediato em pico de fraude; mesmo turno em analise regular (`E3`) |
| Fechamento | decisao tomada, impacto registrado e feedback para regra ou processo (`E2` e `E3`) |
| Evidencia obrigatoria | historico do caso, decisao, perda, falso positivo/negativo (`E2` e `E3`) |
| Escalacao por falha | `TCT` se fraude continuar escondida em fila de seguranca genérica (`E2`) |
| Anti-pattern | tratar friccao de usuario e exposicao tecnica como a mesma coisa |

## Contratos Candidatos de Terceira Camada

### Payments / Finance Systems / Regulatory Reporting

Estes contratos ainda nao devem ser tratados como ativos. A thread os suporta apenas como desenho futuro (`E3`), nao como operacao comprovada.

| Candidato | Quando o contrato passa a fazer sentido |
|---|---|
| `payments-operations` | quando houver jornada de transacao real, perda financeira e handoff recorrente entre `RMI`, `DDR`, `SEC` e negocio |
| `finance-systems-ops` | quando `BSR` nao sustentar mais billing, ERP ou order-to-cash com ownership claro |
| `regulatory-reporting-ops` | quando a operacao de relatorio virar jornada propria e nao apenas extensao de controle |

## Leitura Critica

- o modelo agora sabe qual payload cada time deveria receber e entregar
- isso reduz o risco de o handoff depender so de contexto oral ou de pessoas experientes
- o principal limite continua sendo calibracao real de SLA e volumetria; a thread ainda nao tem empresa-alvo para isso

## Melhoria Sobre A Rodada Anterior

- antes havia bons handoffs, mas ainda sem contrato minimo
- agora existe definicao de payload, ack, fechamento, evidência e escalacao por falha
- isso torna o modelo mais executavel e mais auditavel
