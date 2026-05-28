# Technology Operations - Handoff Failure Pattern Library

## Objetivo

Mapear as falhas mais provaveis de handoff entre times e o controle minimo para evita-las. Este documento responde a pergunta "como detectar cedo que o modelo esta quebrando entre dominios".

Usar [process-raci-matrix.md](process-raci-matrix.md) para ownership de processo.
Usar [ownership-boundary-rules.md](ownership-boundary-rules.md) para fronteiras entre dominios.
Usar [journey-team-coverage-map.md](journey-team-coverage-map.md) para ver onde cada falha aparece nas jornadas.

## Como Ler

- `Sinal`: indicio operacional de que o handoff ja esta degradando
- `Impacto`: dano mais provavel ao negocio ou a operacao
- `Controle minimo`: mecanismo simples que reduz a recorrencia

## Biblioteca

### 1. Triage sem dominio

| Campo | Consolidacao |
|---|---|
| Handoff | `SMO` -> time tecnico |
| Sinal | ticket critico sem owner claro ou com severidade oscilando (`E2`) |
| Impacto | barulho escalado, tempo perdido, on-call acionado errado (`E2`) |
| Controle minimo | severidade, impacto, owner inicial e proximo passo obrigatorios (`E2`) |
| Evidencia exigida | ticket classificado, timestamp, motivo da escalacao (`E2`) |
| Pergunta critica | estamos escalando sintoma ou dominio? |

### 2. Incidente tecnico escondendo operacao financeira

| Campo | Consolidacao |
|---|---|
| Handoff | `RMI` -> dominio financeiro inexistente ou difuso |
| Sinal | indisponibilidade tratada como pura queda tecnica, enquanto existe perda, settlement ou autorizacao afetada (`E2` e `E3`) |
| Impacto | SRE absorve contexto que nao controla, perda financeira fica sem dono (`E3`) |
| Controle minimo | registrar a jornada de negocio afetada junto com o servico (`E2`) |
| Evidencia exigida | impacto tecnico e impacto financeiro separados (`E3`) |
| Pergunta critica | quem responde pela perda enquanto a engenharia responde pela restauração? |

### 3. Containment de seguranca sem coordenacao operacional

| Campo | Consolidacao |
|---|---|
| Handoff | `SEC` -> `RMI` / `CPO` |
| Sinal | acao de containment derruba servico, acesso ou jornada critica sem plano (`E2`) |
| Impacto | seguranca protege o ativo, mas piora a indisponibilidade ou cria dano comercial (`E2`) |
| Controle minimo | containment com blast radius, reviewer e impacto aceito (`E2`) |
| Evidencia exigida | racional, aprovador, alternativa descartada (`E2`) |
| Pergunta critica | estamos reduzindo risco total ou apenas mudando o tipo de dano? |

### 4. Release aprovada por calendario e nao por prontidao

| Campo | Consolidacao |
|---|---|
| Handoff | `RDE` -> `RMI` / `SMO` |
| Sinal | release vai para producao sem rollback validado ou sem observabilidade suficiente (`E2`) |
| Impacto | on-call herda risco que devia ter sido bloqueado antes (`E2`) |
| Controle minimo | gate com rollback path, owner, blast radius e monitoracao (`E2`) |
| Evidencia exigida | checklist de readiness, aprovador, condicoes de reversao (`E2`) |
| Pergunta critica | a data da release esta mandando mais que a prontidao? |

### 5. Evidence management encobrindo processo frouxo

| Campo | Consolidacao |
|---|---|
| Handoff | time executor -> `CAA` |
| Sinal | evidence pack completo, mas o processo real continua sem owner, excecao ou controle efetivo (`E2`) |
| Impacto | auditoria fica satisfeita por um ciclo e a operacao continua vulneravel (`E2`) |
| Controle minimo | toda evidencia tem que apontar para dono, cadencia e excecao vigente (`E2`) |
| Evidencia exigida | owner do processo, data, fonte nativa e prazo de excecao (`E2`) |
| Pergunta critica | a evidencia prova disciplina ou so prova capacidade de montar pasta? |

### 6. IAM pulverizado entre times

| Campo | Consolidacao |
|---|---|
| Handoff | `SEC` / donos de sistema / RH |
| Sinal | acesso aprovado por email, revogacao tardia, conta de servico sem owner (`E2`) |
| Impacto | stale access, falha de segregacao, auditoria detectando antes da operacao (`E2`) |
| Controle minimo | ciclo JML, recertificacao e owner de conta obrigatorios (`E2`) |
| Evidencia exigida | aprovacao, expiracao, revogacao, pack de recertificacao (`E2`) |
| Pergunta critica | quem fecha o ciclo inteiro de acesso hoje, sem apontar para o outro time? |

### 7. Business systems virando saco de tudo

| Campo | Consolidacao |
|---|---|
| Handoff | `BSR` -> dominios financeiros, RH ou dados ainda nao explicitados |
| Sinal | CRM, billing, HRIS e reporting caem todos na mesma fila administrativa (`E2` e `E3`) |
| Impacto | processos diferentes competem sem critico claro e sem ownership de jornada (`E3`) |
| Controle minimo | separar por jornada e impacto antes de separar por ferramenta (`E2`) |
| Evidencia exigida | fila por processo, aging por dominio, bypass identificado (`E3`) |
| Pergunta critica | estamos gerindo sistemas ou jornadas de negocio radicalmente diferentes como se fossem a mesma coisa? |

### 8. Restore tecnico sem reconciliação de negocio

| Campo | Consolidacao |
|---|---|
| Handoff | `DDR` -> `BSR` / `CAA` / dono da jornada |
| Sinal | base restaurada, mas o negocio ainda nao sabe se o dado voltou coerente (`E2` e `E3`) |
| Impacto | falso encerramento de incidente e dano descoberto depois (`E3`) |
| Controle minimo | restore com validacao de consistencia e dono do consumo (`E2`) |
| Evidencia exigida | prova tecnica de restore e prova funcional de reconciliacao (`E2` e `E3`) |
| Pergunta critica | recuperamos o banco ou recuperamos a capacidade de operar? |

## Red Flags

- handoff sempre depende da mesma pessoa experiente para funcionar
- sinal de impacto de negocio chega depois da acao tecnica
- fila muda de dono mais de uma vez sem nova evidencia
- excecao de um dominio vira backlog silencioso de outro
- on-call descobre no calor do incidente que a fronteira nao estava clara

## Melhoria Sobre A Rodada Anterior

- antes a thread tinha fronteiras e jornadas, mas ainda faltava a biblioteca das quebras mais provaveis
- agora existe um mapa prático do que denunciar, qual controle pedir e qual pergunta fazer quando o handoff degrada
- isso melhora a postura questionadora do modelo sem depender de empresa-alvo para ser útil
