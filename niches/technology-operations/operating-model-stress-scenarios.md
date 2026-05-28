# Technology Operations - Operating Model Stress Scenarios

## Objetivo

Testar se o modelo operacional aguenta pressao real sem depender de improviso. Este documento responde a pergunta "o que deve acontecer quando o ambiente entra em falha, conflito de ownership ou pressao regulatoria".

Usar [journey-team-coverage-map.md](journey-team-coverage-map.md) para as jornadas criticas.
Usar [interteam-service-contracts.md](interteam-service-contracts.md) para os contratos entre times.
Usar [handoff-failure-pattern-library.md](handoff-failure-pattern-library.md) para os sinais de quebra.
Usar [pilot-readiness-gate.md](pilot-readiness-gate.md) para decidir se a empresa ja tem base para testar o desenho.

## Regra De Uso

- cada cenario deve ser tratado como simulacao de decisao, nao como exercicio de narracao
- o teste so vale se produzir owner, acao, handoff e evidencia minima
- se o cenario revelar owner difuso, a conclusao correta nao e "mais treinamento"; e revisar o desenho

## Cenarios Nucleares

### 1. Incidente Tecnico Com Impacto Financeiro

| Campo | Consolidacao |
|---|---|
| Jornada principal | transacao critica (`E2`) |
| Times que devem entrar | `RMI`, `SMO`, `CPO`, `DDR`, `SEC`, `TCT` (`E2`) |
| Especializacoes que podem ser exigidas | `FRO`, `finops`, candidato `payments-operations` (`E2`, `E3`) |
| O que precisa sair certo | classificacao correta, impacto tecnico e financeiro separados, owner por restauracao e owner por perda (`E2`, `E3`) |
| Falha que o teste tenta revelar | SRE absorvendo problema financeiro sem dono de jornada (`E2`, `E3`) |
| Evidencia minima | timeline, jornada afetada, impacto financeiro estimado, proximo passo por dominio |
| Pergunta critica | quem responde pela perda enquanto a engenharia restaura o servico? |

### 2. Containment De Seguranca Que Pode Derrubar Receita

| Campo | Consolidacao |
|---|---|
| Jornada principal | identidade ou transacao sensivel (`E2`) |
| Times que devem entrar | `SEC`, `RMI`, `CPO`, `BSR`, `TCT` (`E2`) |
| Especializacoes que podem ser exigidas | `IAM`, `FRO` (`E2`) |
| O que precisa sair certo | blast radius, reviewer, risco aceito e alternativa descartada (`E2`) |
| Falha que o teste tenta revelar | seguranca agindo sozinha e entregando dano colateral a operacao (`E2`) |
| Evidencia minima | racional do containment, aprovador, impacto esperado e impacto real |
| Pergunta critica | estamos reduzindo risco total ou so deslocando o dano para outra jornada? |

### 3. Release Critica Sem Rollback Confiavel

| Campo | Consolidacao |
|---|---|
| Jornada principal | mudanca e confiabilidade (`E2`) |
| Times que devem entrar | `RDE`, `RMI`, `SMO`, `CPO`, `SEC` (`E2`) |
| Especializacoes que podem ser exigidas | nenhuma obrigatoria; pode tocar candidatos financeiros se a jornada for billing/pagamento (`E3`) |
| O que precisa sair certo | go/no-go defensavel, rollback path, owner da reversao e monitoracao (`E2`) |
| Falha que o teste tenta revelar | release aprovada pela data, nao pela prontidao (`E2`) |
| Evidencia minima | checklist, blast radius, criterio de abortar e owner |
| Pergunta critica | quem tem autoridade para dizer nao quando o calendario pressiona? |

### 4. Offboarding Critico Com Acesso Sensivel

| Campo | Consolidacao |
|---|---|
| Jornada principal | people lifecycle + identidade (`E2`) |
| Times que devem entrar | `HRO`, `IAM`, `SEC`, `CAA` (`E2`) |
| Especializacoes que podem ser exigidas | `iam-operations`, `hr-systems-ops` (`E2`) |
| O que precisa sair certo | revogacao comprovada, reconciliacao com sistemas criticos e trilha de aprovacao (`E2`) |
| Falha que o teste tenta revelar | RH e IAM cada um acreditando que o outro fechou o ciclo (`E2`) |
| Evidencia minima | evento de RH, revogacao, reconciliacao e excecao se houver |
| Pergunta critica | existe um owner ponta a ponta ou so owners parciais? |

### 5. Restore Tecnico Com Dado Inconsistente

| Campo | Consolidacao |
|---|---|
| Jornada principal | continuidade de dado (`E2`) |
| Times que devem entrar | `DDR`, `RMI`, `BSR`, `CAA` (`E2`, `E3`) |
| Especializacoes que podem ser exigidas | `DOP`, candidatos de reconciliacao ou reporting (`E2`, `E3`) |
| O que precisa sair certo | restore tecnico e validacao funcional separados e ambos fechados (`E2`, `E3`) |
| Falha que o teste tenta revelar | incidente encerrado porque a base voltou, nao porque a operacao voltou (`E2`) |
| Evidencia minima | restore, reconciliacao, owner do consumo, risco residual |
| Pergunta critica | recuperamos a infraestrutura ou a capacidade real de operar? |

### 6. Janela Regulatoria Com Fonte E Evidencia Divergentes

| Campo | Consolidacao |
|---|---|
| Jornada principal | controle e reporte (`E2`, `E3`) |
| Times que devem entrar | `CAA`, `DOP`, `BSR`, `TCT` (`E2`, `E3`) |
| Especializacoes que podem ser exigidas | `iam-operations`, candidato `regulatory-reporting-ops` (`E2`, `E3`) |
| O que precisa sair certo | diferenciar problema de fonte, de processo e de prova (`E2`, `E3`) |
| Falha que o teste tenta revelar | evidence pack bonito sustentando numero errado (`E2`, `E3`) |
| Evidencia minima | fonte do numero, trilha de aprovacao, reconciliacao e exception log |
| Pergunta critica | qual owner responde pelo numero, nao apenas pela prova? |

## Como Ler Resultado De Stress Test

| Resultado | Significado |
|---|---|
| `passou-com-owner-claro` | o desenho reagiu sem depender de heroi e sem owner difuso |
| `passou-com-remediacao` | o desenho segurou o evento, mas expôs fragilidade estrutural |
| `falhou-por-handoff` | a fronteira entre times quebrou antes da resolucao |
| `falhou-por-ausencia-de-dominio` | a jornada exigiu uma especializacao ou terceira camada nao prevista |
| `falhou-por-falta-de-evidencia` | a empresa nao forneceu base suficiente para validar o desenho |

## Leitura Critica

- a thread agora consegue pressionar o proprio modelo em vez de so descreve-lo
- isso melhora porque transforma ambicao em teste de coerencia
- o principal limite continua sendo que, sem empresa real, o resultado do stress test ainda e simulado e nao observado

## Melhoria Sobre A Rodada Anterior

- antes o modelo sabia sinais, ritos e contratos, mas ainda nao tinha prova de tensao
- agora existe uma biblioteca de cenarios que expoe onde a estrutura quebra de verdade
