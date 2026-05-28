# Technology Operations - Operational Signal Catalog

## Objetivo

Definir quais sinais operacionais cada time precisa observar para detectar degradacao cedo e acionar a decisao certa. Este documento responde a pergunta "o que medir para saber que a estrutura esta funcionando ou falhando".

Usar [team-operating-matrix.md](team-operating-matrix.md) para atividades e KPIs base.
Usar [journey-team-coverage-map.md](journey-team-coverage-map.md) para sinais por jornada critica.
Usar [interteam-service-contracts.md](interteam-service-contracts.md) para sinais de coordenacao.
Usar [evidence-debt-register.md](evidence-debt-register.md) para saber onde ainda faltam fontes reais.

## Regra De Leitura

- este catalogo define sinais de referencia, nao metas universais
- sem empresa-alvo, varios thresholds continuam como ponto de partida e nao compromisso final
- sinal sem owner e so ruido elegante

## Sinais Por Time

### Technology Control Tower

| Sinal | O que indica | Fonte esperada | Acao sugerida |
|---|---|---|---|
| itens criticos sem owner | ownership difuso | backlog, incident review, exception log | escalar para review semanal de ownership |
| remediation estrutural parada | organizacao resolvendo sintoma e nao causa | backlog estrutural | repriorizar no `TCT` |
| mesmo tema cruzando 3 foruns sem fechamento | governance dispersa | operating rhythm, atas, tickets | consolidar em um owner e um forum |

### Cloud and Platform Operations

| Sinal | O que indica | Fonte esperada | Acao sugerida |
|---|---|---|---|
| excecoes de infraestrutura crescendo | padrao de plataforma fraco | IaC exceptions, tickets | revisar paved roads e guardrails |
| restore test falhando ou atrasado | recovery declarado e nao provado | logs de backup/restore | abrir remediation obrigatoria |
| gasto sem alocacao por servico | custo sem ownership | billing, tags, accounts | acionar `FNO` ou reforcar `CPO` |

### Release and Delivery Engineering

| Sinal | O que indica | Fonte esperada | Acao sugerida |
|---|---|---|---|
| rollback sem prova previa | release empurrando risco para o on-call | change records, release checklist | bloquear janela ate validar |
| change failure rate subindo | pipeline rapido, mas instavel | CI/CD, incidentes pos-release | revisar gates e blast radius |
| aprovacao sem criterio claro | governance teatral | approvals, release notes | endurecer readiness contract |

### Reliability and Major Incident

| Sinal | O que indica | Fonte esperada | Acao sugerida |
|---|---|---|---|
| ruido de alerta alto | on-call consumido por falso acionavel | pager, observabilidade | abrir trabalho de alert quality |
| servico critico sem SLO observavel | confiabilidade sem target real | dashboards, runbooks | bloquear classificacao de "critico" ate definir SLO |
| MTTR alto com causa recorrente | remediation estrutural insuficiente | incident log, postmortem | escalar para `TCT` |

### Security Operations

| Sinal | O que indica | Fonte esperada | Acao sugerida |
|---|---|---|---|
| triagem lenta em alerta critico | cobertura ou volume inadequados | SIEM, ticketing, chat | revisar cobertura e filas |
| containment com impacto colateral frequente | seguranca decidindo sem contexto operacional suficiente | incident log, approvals | endurecer contract de containment |
| contas compartilhadas ou segredos sem owner | hygiene de identidade fraca | vault, IAM review | priorizar cleanup com `IAM` e `CAA` |

### Data and Database Reliability

| Sinal | O que indica | Fonte esperada | Acao sugerida |
|---|---|---|---|
| restore pass rate caindo | confianca de banco ilusoria | restore drills, logs | suspender discurso de prontidao e corrigir base |
| schema change sem rollback claro | mudanca insegura | repos, migration tooling | bloquear rollout |
| privilegio stale em banco | falha de ciclo de acesso | IAM, bastion, tickets | acionar `IAM` ou `CAA` |

### Business Systems and Revenue Operations

| Sinal | O que indica | Fonte esperada | Acao sugerida |
|---|---|---|---|
| aprovacoes fora do sistema | processo real paralelo | CRM, email, docs | abrir remediacao de fluxo |
| divergencia entre report e operacao | reporting trust fraco | BI, CRM, reconciliacao | acionar `DOP` ou `CAA` |
| backlog admin envelhecendo | dominio misturado e sem priorizacao de jornada | tickets, queue admin | separar por processo critico |

### Service Management Office

| Sinal | O que indica | Fonte esperada | Acao sugerida |
|---|---|---|---|
| ticket critico sem classificacao | triage fraco | ITSM, portal | revisar contrato `SMO -> RMI` |
| backlog aging crescente | intake maior que throughput ou ownership ruim | filas, dashboards | escalar para `TCT` e `WOM` |
| reabertura alta | roteamento ou resolucao ruins | ITSM | revisar qualidade de handoff |

### Controls and Audit Assurance

| Sinal | O que indica | Fonte esperada | Acao sugerida |
|---|---|---|---|
| evidencias stale | controle sem cadencia real | evidence packs, drive, ticketing | review imediato de evidence refresh |
| excecao vencida ativa | governance frouxa | exception log | escalar ao dono do processo |
| controle sem owner | compliance decorativo | control map | bloquear encerramento de finding |

### Workforce and Operating Model

| Sinal | O que indica | Fonte esperada | Acao sugerida |
|---|---|---|---|
| dependencia de poucos individuos | heroismo estrutural | on-call, incidentes, backlog | revisar topologia e cobertura |
| jornada critica com cobertura incompatível | expectativa maior que capacidade | schedules, load, incidents | rever `24x7` ou reforcar escala |
| especializacao pedida sem volume | inflacao de organograma | backlog, queue, incidents | segurar ativacao e reforcar time atual |

## Sinais Por Jornada

| Jornada | Sinal-chave | Times mais afetados | Leitura critica |
|---|---|---|---|
| transacao critica | erro tecnico com perda ou friccao nao separados | `RMI`, `SEC`, `DDR`, `FRO`, candidatos financeiros | sem esse corte, a jornada financeira some dentro da engenharia |
| identidade sensivel | revogacao tardia e recertificacao vencida | `IAM`, `SEC`, `CAA`, `HRO` | prova clara de que o ciclo nao fecha |
| people lifecycle | offboarding concluido em RH, mas nao em acesso ou folha | `HRO`, `IAM`, `BSR` | handoff quebrado entre operacao e people systems |
| reporting regulatorio | prova forte com numero duvidoso ou numero forte sem prova | `CAA`, `DOP`, `BSR` | sintoma de separacao ruim entre controle e operacao |

## Leitura Critica

- o modelo agora tem linguagem de sinal, nao apenas de estrutura
- o principal limite continua sendo fonte real e baseline por empresa
- sem isso, thresholds continuam referenciais e nao normativos

## Melhoria Sobre A Rodada Anterior

- antes a thread sabia os ritos e contratos, mas ainda nao dizia exatamente quais sinais devem acender
- agora ficou mais claro como detectar degradacao antes de virar crise ou reorg apressada
