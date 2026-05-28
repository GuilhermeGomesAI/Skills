# Technology Operations - Operating Rhythm Map

## Objetivo

Definir os ritos operacionais que mantem o modelo funcionando entre times. Este documento responde a pergunta "em quais foruns a organizacao decide, acompanha, corrige e aprende".

Usar [team-operating-matrix.md](team-operating-matrix.md) para as atividades por time.
Usar [process-raci-matrix.md](process-raci-matrix.md) para ownership de processo.
Usar [journey-team-coverage-map.md](journey-team-coverage-map.md) para jornadas criticas que exigem coordenacao entre times.
Usar [evidence-debt-register.md](evidence-debt-register.md) para saber o que cada rito deveria reduzir.

## Regra De Leitura

- `Forum`: ritual com objetivo, dono e prova de decisao
- `Cadencia`: frequencia recomendada
- `Saida`: artefato ou decisao obrigatoria
- `Falha tipica`: como o ritual vira teatro e perde valor

## Ritos Base

### 1. Triage de Operacao

| Campo | Consolidacao |
|---|---|
| Forum | triagem operacional unificada |
| Dono | `SMO` com participacao de `RMI` e `TCT` (`E2`) |
| Cadencia | diaria ou continua em operacao critica (`E2`) |
| Objetivo | classificar demanda, garantir severidade correta e owner inicial (`E2`) |
| Entradas | tickets, alertas, filas, incidentes, excecoes (`E2` e `E3`) |
| Saida | classificacao, roteamento, owner, escalacao necessaria (`E2`) |
| Times minimos | `SMO`, `RMI`, `TCT`; `SEC` quando houver sinal de seguranca (`E2`) |
| Evidencia obrigatoria | severidade, owner, impacto, timestamp, proximo passo (`E2`) |
| Falha tipica | usar o forum para repassar problema sem assumir dono |
| Pergunta critica | estamos triando a demanda ou apenas empilhando backlog com nome bonito? |

### 2. Daily de Confiabilidade e Incidente

| Campo | Consolidacao |
|---|---|
| Forum | daily de confiabilidade / hot issues |
| Dono | `RMI` (`E2`) |
| Cadencia | diaria em ambientes volateis; por evento em menor criticidade (`E2`) |
| Objetivo | revisar incidentes recentes, risco de jornada critica, alert quality e mitigacoes pendentes (`E2`) |
| Entradas | incidentes P0-P2, alertas ruidosos, servicos degradados, acoes de rollback/restore (`E2`) |
| Saida | lista de mitigacoes, owner estrutural, escalacao para `TCT` quando necessario (`E2`) |
| Times minimos | `RMI`, `CPO`, `SEC`, `DDR`; `RDE` se houver release ou rollback relevante (`E2`) |
| Evidencia obrigatoria | timeline curta, impacto, owner da remediation, risco residual (`E2`) |
| Falha tipica | virar leitura de dashboard sem decisao nem owner |
| Pergunta critica | o que nesta pauta exige acao estrutural e nao apenas monitoracao passiva? |

### 3. Weekly de Mudanca e Release Readiness

| Campo | Consolidacao |
|---|---|
| Forum | readiness de mudanca e release |
| Dono | `RDE` (`E2`) |
| Cadencia | semanal e antes de janelas criticas (`E2`) |
| Objetivo | validar rollback, observabilidade, risco, approvals e capacidade de suporte (`E2`) |
| Entradas | calendario de release, changes relevantes, incidentes recentes, riscos de capacidade (`E2`) |
| Saida | go/no-go, condicionantes, owner de rollback, reforco de cobertura (`E2`) |
| Times minimos | `RDE`, `RMI`, `CPO`, `SEC`, `SMO`; `CAA` quando houver controle sensivel (`E2`) |
| Evidencia obrigatoria | checklist de readiness, rollback path, owner, monitoracao e blast radius (`E2`) |
| Falha tipica | aprovar mudanca porque a data importa mais do que a prontidao |
| Pergunta critica | esta release esta pronta ou estamos terceirizando risco para o on-call? |

### 4. Weekly de Controles e Excecoes

| Campo | Consolidacao |
|---|---|
| Forum | review de controles, evidencias e excecoes |
| Dono | `CAA` (`E2`) |
| Cadencia | semanal; diaria em janela de auditoria (`E2`) |
| Objetivo | evitar evidencia stale, excecao eterna e controle sem dono (`E2`) |
| Entradas | exception log, control map, evidence pack, findings recentes (`E2`) |
| Saida | excecoes fechadas ou renovadas com challenge real, owner de remediation (`E2`) |
| Times minimos | `CAA`, dono do processo afetado; `IAM`, `BSR`, `RDE`, `TCT` conforme o caso (`E2`) |
| Evidencia obrigatoria | excecao, prazo, racional, owner, prova de fechamento ou compensacao (`E2`) |
| Falha tipica | renovar excecao por conveniencia operacional sem tratar raiz |
| Pergunta critica | estamos controlando o processo ou documentando a fraqueza dele? |

### 5. Weekly de Ownership e Debt Prioritization

| Campo | Consolidacao |
|---|---|
| Forum | priorizacao estrutural intertimes |
| Dono | `TCT` (`E2`) |
| Cadencia | semanal (`E2`) |
| Objetivo | decidir o que sobe como remediation estrutural e o que continua local (`E2`) |
| Entradas | incident reviews, assumption log, evidence debt, backlog aging, lacunas de jornada (`E2`) |
| Saida | backlog priorizado, dono, prazo e tradeoff assumido (`E2`) |
| Times minimos | `TCT`, `RMI`, `SMO`, `CAA`, `WOM`; outros conforme o dominio (`E2`) |
| Evidencia obrigatoria | item priorizado, racional, impacto, owner e dependencia (`E2`) |
| Falha tipica | usar o forum para listar problemas sem reduzir a divida estrutural |
| Pergunta critica | o que estamos deixando de resolver porque a estrutura atual facilita empurrar responsabilidade? |

### 6. Monthly de Cobertura e Capacidade

| Campo | Consolidacao |
|---|---|
| Forum | review de cobertura, carga e topologia |
| Dono | `WOM` com `TCT` (`E2`) |
| Cadencia | mensal ou por reorganizacao relevante (`E2`) |
| Objetivo | validar se o horario prometido bate com a carga, a jornada critica e a equipe atual (`E2`) |
| Entradas | on-call burden, backlog, incidentes, turnos, dependencias de heroi (`E2` e `E3`) |
| Saida | proposta de redistribuicao, reforco de escala, gatilho de especializacao ou simplificacao (`E2`) |
| Times minimos | `WOM`, `TCT`, `RMI`, `SMO`, `SEC`, `CPO` (`E2`) |
| Evidencia obrigatoria | carga, cobertura atual, risco assumido, proposta de ajuste (`E2`) |
| Falha tipica | discutir headcount sem discutir desenho e ownership |
| Pergunta critica | estamos precisando de mais pessoas ou de menos ambiguidade operacional? |

## Ritos Especificos Por Dominio

### Fintech / Financeiro

| Forum | Quando entra | Times centrais | Risco se faltar |
|---|---|---|---|
| review de jornada de transacao | quando pagamento ou transacao e jornada critica | `RMI`, `CPO`, `DDR`, `SEC`, `TCT` | incidente tecnico mascarando perda financeira |
| review de fraude e friccao | quando fraude vira decisao humana recorrente | `FRO`, `SEC`, `BSR`, `CAA` | perda normalizada ou cliente legitimo bloqueado sem learning loop |
| review de billing/finance systems | quando CRM nao explica mais o fluxo financeiro | `BSR`, `DDR`, `CAA`, `TCT` | billing e ERP ficarem sem dono operacional claro |

### RH / People-heavy

| Forum | Quando entra | Times centrais | Risco se faltar |
|---|---|---|---|
| review de onboarding/offboarding | quando acesso e people data sao sensiveis | `HRO`, `IAM`, `SEC`, `CAA` | desligamento sem revogacao e erro sistemico tratado como caso isolado |
| review de folha e janela critica | quando folha, beneficios ou people ops dependem de integracao | `HRO`, `BSR`, `CAA` | erro de folha ou people data virar crise silenciosa |

### Auditoria Intensiva

| Forum | Quando entra | Times centrais | Risco se faltar |
|---|---|---|---|
| review de evidence origin | quando auditoria pressiona trilha e prova nativa | `CAA`, `TCT`, `DOP`, `IAM`, `RDE` | evidence pack bonito com processo frouxo |
| review de relatorio regulatorio | quando houver janela regulatoria critica | `CAA`, `DOP`, `BSR`, `TCT` | numero certo sem prova ou prova certa com numero errado |

## Red Flags

- forum sem dono claro
- pauta longa sem decisao nem owner
- reuniao semanal usando dado de severidade, backlog ou excecao desatualizado
- mesmo tema reaparecendo em ritos diferentes sem fechamento
- coverage review sem representacao de quem realmente paga o on-call

## Melhoria Sobre A Rodada Anterior

- antes a thread sabia quem deveria fazer, mas ainda faltava mostrar onde os times se encontram para decidir
- agora existe um mapa de ritos que liga ownership, evidencia, jornada e cadencia
- isso reduz o risco de o modelo parecer completo no organograma e vazio na governanca
