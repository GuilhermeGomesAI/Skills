# Technology Operations - Process RACI Matrix

## Objetivo

Definir ownership operacional por processo critico. Este documento responde a pergunta "quem executa, quem responde, quem aprova, quem precisa ser consultado e quem so precisa ser informado".

Usar [team-operating-matrix.md](team-operating-matrix.md) para ver a operacao por atividade.
Usar [24x7-severity-blueprint.md](24x7-severity-blueprint.md) para definir acionamento por severidade.
Usar [implementation-phases.md](implementation-phases.md) para implantar este modelo sem tentar fazer tudo ao mesmo tempo.

## Papeis

- `TCT`: Technology Control Tower
- `CPO`: Cloud and Platform Operations
- `RDE`: Release and Delivery Engineering
- `RMI`: Reliability and Major Incident
- `SEC`: Security Operations
- `DDR`: Data and Database Reliability
- `BSR`: Business Systems and Revenue Operations
- `SMO`: Service Management Office
- `CAA`: Controls and Audit Assurance
- `WOM`: Workforce and Operating Model
- `FNO`: FinOps
- `IAM`: IAM Operations
- `DOP`: DataOps
- `FRO`: Fraud Ops
- `HRO`: HR Systems Ops

## Escala RACI

- `R`: executa o processo
- `A`: responde pelo resultado final
- `C`: precisa ser consultado antes de decidir
- `I`: precisa ser informado

## Matriz Base

| Processo | Objetivo | R | A | C | I | Evidencia minima | Cadencia |
|---|---|---|---|---|---|---|---|
| classificar incidente critico | garantir severidade correta e owner inicial | SMO | RMI | TCT, SEC | CPO, DDR, BSR | ticket, impacto, servicos afetados, owner inicial | por evento |
| comandar incidente P1/P0 | estabilizar servico e coordenar decisoes | RMI | RMI | CPO, SEC, DDR, BSR, TCT | CAA, WOM | timeline, decisao, mitigacao, comunicacao | por evento |
| aprovar rollback de emergencia | reduzir blast radius de release ruim | RDE | RMI | CPO, SEC | TCT, SMO, CAA | criterio de rollback, aprovacao, prova de execucao | por evento |
| revisar readiness de release | bloquear mudanca sem observabilidade ou rollback | RDE | RDE | RMI, SEC, CPO | TCT, CAA | checklist, gate, rollback path, owner | por release critica |
| operar change emergencial | permitir mudanca urgente com trilha defensavel | RDE | TCT | RMI, SEC, SMO | CAA | racional, aprovadores, janela, impacto | por evento |
| executar restore critico | provar recuperacao de dados e tempo de resposta | DDR | DDR | RMI, CPO | TCT, CAA | evidencias de restore, consistencia, tempo gasto | mensal e por crise |
| conceder acesso privilegiado | permitir acesso sensivel com prazo e trilha | IAM | IAM | SEC, DDR, CPO, HRO | CAA, SMO | aprovacao, expiracao, owner, justificativa | por solicitacao |
| revogar acesso em offboarding | remover acesso antes de virar risco | IAM | IAM | HRO, SEC | CAA, TCT | registro de desligamento, revogacao, reconciliacao | por evento |
| revisar recertificacao de acesso | reduzir stale access e privilegio excessivo | IAM | IAM | SEC, HRO, DDR, BSR | CAA, TCT | pack de recertificacao, decisoes, expiracoes | mensal ou trimestral |
| responder alerta de seguranca | decidir triagem, containment e escalacao | SEC | SEC | RMI, IAM, CPO | TCT, CAA | classificacao, racional, proximo passo | por alerta |
| aprovar containment com impacto operacional | proteger sem quebrar a operacao sem criterio | SEC | SEC | RMI, CPO, BSR | TCT, CAA | blast radius, aprovador, criterio, impacto aceito | por evento |
| tratar anomalia de custo cloud | reduzir gasto sem destruir resiliencia | FNO | CPO | TCT, RMI, BSR | CAA, WOM | alerta, owner, plano, risco assumido | semanal e por alerta |
| replanejar capacidade | alinhar cobertura com carga real | WOM | TCT | RMI, SMO, CPO, SEC | CAA, liderancas | mapa de carga, risco, proposta, tradeoff | mensal |
| decidir criacao de time especializado | evitar ownership difuso em dominio critico | TCT | TCT | WOM, CAA, liderancas do dominio | times afetados | gatilho, backlog, risco, custo de erro | trimestral ou por gatilho |
| aprovar bypass comercial | impedir quote-to-cash fora do controle | BSR | BSR | CAA, SEC | TCT, SMO | aprovacao, racional, expiracao, compensacao | por excecao |
| reconciliar confianca de report executivo | garantir que dashboard e operacao batem | BSR | BSR | CAA, DOP, FNO | TCT | fonte, reconciliacao, divergencia, owner | semanal |
| operar falha de pipeline de dados critico | restaurar dado que sustenta negocio e controle | DOP | DOP | DDR, RMI, BSR | TCT, CAA | log, impacto, recovery, owner do dataset | por evento |
| decidir caso de fraude manual | equilibrar risco, perda e friccao | FRO | FRO | SEC, BSR, CAA | TCT | historico, racional, bloqueio ou liberacao | por caso |
| fechar excecao de controle | impedir excecao eterna e naturalizada | CAA | CAA | TCT, dono do processo, SEC, BSR | auditoria, liderancas | excecao, prazo, dono, prova de encerramento | semanal |
| corrigir falha de onboarding/offboarding RH | impedir pessoa ativa sem acesso correto ou folha quebrada | HRO | HRO | IAM, SEC, BSR | CAA, TCT | reconciliacao, aprovacao, logs, causa raiz | por evento |

## Overlay Por Dominio

### Fintech

| Processo | Ajuste necessario |
|---|---|
| comandar incidente P1/P0 | incluir impacto financeiro e regulatorio no criterio de severidade |
| responder alerta de seguranca | separar claramente fraude de seguranca infra para nao misturar filas |
| tratar anomalia de custo cloud | nao reduzir custo em servico com erro budget estourado |
| decidir caso de fraude manual | ligar a decisao a perda, chargeback e friccao de usuario |

### Financeiro Tradicional

| Processo | Ajuste necessario |
|---|---|
| conceder acesso privilegiado | reforcar segregacao de funcao e aprovacao por dono formal |
| revisar recertificacao de acesso | tratar excecao vencida como evento de risco e nao item administrativo |
| fechar excecao de controle | exigir compensacao de controle enquanto a remediacao nao entra |

### RH e People-heavy

| Processo | Ajuste necessario |
|---|---|
| revogar acesso em offboarding | tornar RH e IAM co-responsaveis pelo tempo de revogacao |
| corrigir falha de onboarding/offboarding RH | separar erro de processo de erro sistemico para nao mascarar falha estrutural |

### Auditoria Intensiva

| Processo | Ajuste necessario |
|---|---|
| operar change emergencial | exigir trilha completa, mesmo em excecao |
| reconciliar confianca de report executivo | provar fonte e lineage do numero apresentado |
| fechar excecao de controle | impedir renovacao automatica sem challenge real |

## Perguntas Criticas

- O `A` realmente tem poder de decidir ou o modelo esta fingindo ownership?
- Existe algum processo em que o mesmo time pediu, aprovou, executou e validou sozinho sem justificativa?
- O processo critica herois individuais ou esta desenhado para ser repetivel?
- A evidencia nasce do fluxo ou esta sendo montada depois para agradar auditoria?
- Algum processo 24x7 ainda depende de aprovador de horario comercial?

## Red Flags

- `R` e `A` pulverizados em mais de um time para fugir de responsabilizacao
- `A` colocado em time que nao tem cobertura real para o processo
- processo sensivel sem `CAA` ou sem trilha minima de decisao
- IAM, fraude ou RH operando por email e planilha fora do fluxo oficial
- `TCT` tentando executar tudo e deixando de coordenar

## Melhoria Sobre A Rodada Anterior

- antes havia mapa de times e especializacoes; agora ha ownership por processo
- antes o handoff era descrito; agora o processo tem `R`, `A`, `C`, `I` e evidencia minima
- antes a discussao de cobertura era por time; agora ela pode ser confrontada por processo real

## Proximo Ganho Material

Se a proxima rodada precisar subir mais, o passo correto e usar [24x7-severity-blueprint.md](24x7-severity-blueprint.md) para transformar esta matriz em regra de acionamento, escalacao e decisao por severidade.
