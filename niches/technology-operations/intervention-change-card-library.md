# Technology Operations - Intervention Change Card Library

## Objetivo

Transformar intervenções recorrentes em cards executáveis por time. Este documento responde à pergunta "como abrir uma mudança operacional concreta com dono, evidência mínima, passos, critério de sucesso e condição de abortar".

Usar [intervention-portfolio-sequencer.md](intervention-portfolio-sequencer.md) para decidir em qual lane a mudança entra.
Usar [interteam-service-contracts.md](interteam-service-contracts.md) para handoffs que a mudança precisa corrigir.
Usar [trigger-threshold-matrix.md](trigger-threshold-matrix.md) para o gatilho de abertura.
Usar [operating-rhythm-map.md](operating-rhythm-map.md) para definir em qual fórum o card é revisado.
Usar [activity-validation-checklists.md](activity-validation-checklists.md) para saber se já existe evidência mínima para abrir o card.

## Regra Central

- um card não é ideia; é intervenção com dono e prova de fechamento
- card sem `open condition` claro vira backlog cosmético
- card sem `stop condition` vira trabalho infinito
- card de lane alta não deve abrir enquanto a lane menor equivalente ainda estiver pendente

## Formato Padrão Do Card

| Campo | Conteúdo esperado |
|---|---|
| `lane` | `0` a `5` |
| `objetivo` | qual ilusão, boundary, fila, toil, coverage ou domínio o card reduz |
| `owner lider` | time e papel que puxam a execução |
| `co-owners` | times que precisam mudar junto |
| `open condition` | sinal mínimo para abrir o card |
| `evidencia minima` | o que precisa existir antes de começar |
| `passos` | 3 a 5 ações concretas |
| `done when` | como saber que fechou de verdade |
| `stop or rollback if` | quando o card deve parar ou voltar |
| `forum de revisão` | rito onde o card é acompanhado |

## Cards Prioritários

### Card 1. Rebaixar Claim de `24x7` Não Provado

| Campo | Conteúdo |
|---|---|
| `lane` | `0` |
| `objetivo` | parar promessa de cobertura maior que a prova atual |
| `owner lider` | `WOM` com `TCT` |
| `co-owners` | `RMI`, `SMO`, `SEC` |
| `open condition` | jornada crítica declarada sem escala observável ou sem rota real |
| `evidencia minima` | escala atual, jornada afetada, incidentes ou filas fora de horário |
| `passos` | listar claims atuais; confrontar com cobertura real; reclassificar `24x7-primary`, `24x7-escalation` ou `business-hours`; registrar risco assumido |
| `done when` | cada jornada crítica tiver claim de coverage coerente com a escala real |
| `stop or rollback if` | a empresa trouxer nova evidência de uso real fora de horário que contradiga o rebaixamento |
| `forum de revisão` | monthly de cobertura e capacidade |

### Card 2. Corrigir `SMO -> RMI` Em Incidente Crítico

| Campo | Conteúdo |
|---|---|
| `lane` | `1` |
| `objetivo` | eliminar reroute e severidade instável no intake crítico |
| `owner lider` | `SMO` |
| `co-owners` | `RMI`, `TCT` |
| `open condition` | tickets críticos reabertos, severidade oscilando ou owner inicial difuso |
| `evidencia minima` | 3 tickets recentes, regra atual de classificação e exemplos de reroute |
| `passos` | revisar payload mínimo; definir critérios simples de severidade; ajustar contrato; treinar triage; testar em 1 ou 2 fluxos |
| `done when` | tickets críticos entram com severidade e owner inicial consistentes em amostra recente |
| `stop or rollback if` | o problema real se mostrar fila insuficiente, e não boundary |
| `forum de revisão` | triage operacional unificada |

### Card 3. Fechar Ciclo `SEC <-> IAM <-> HRO`

| Campo | Conteúdo |
|---|---|
| `lane` | `1` |
| `objetivo` | impedir stale access e desligamento sem revogação reconciliada |
| `owner lider` | `IAM` ou `SEC` enquanto `IAM` não ativa |
| `co-owners` | `HRO`, `CAA` |
| `open condition` | falha de JML, stale access ou desligamento sem revogação clara |
| `evidencia minima` | 1 falha real, owner atual do fluxo, 1 evidência de recertificação ou ausência dela |
| `passos` | mapear o ciclo ponta a ponta; fixar owner do fechamento; alinhar evento de RH com revogação; definir exceção e SLA mínimos |
| `done when` | pelo menos 1 desligamento ou concessão sensível fecha com trilha e owner inequívocos |
| `stop or rollback if` | a evidência mostrar caso isolado sem recorrência |
| `forum de revisão` | weekly de controles e exceções + review de onboarding/offboarding |

### Card 4. Segmentar Backlog de `BSR` Por Jornada

| Campo | Conteúdo |
|---|---|
| `lane` | `2` |
| `objetivo` | tirar CRM, billing, RH e reporting do mesmo saco operacional |
| `owner lider` | `BSR` |
| `co-owners` | `TCT`, `CAA`, `SMO` |
| `open condition` | backlog alto e heterogêneo em `BSR` |
| `evidencia minima` | aging, tipos de item, owner atual e ao menos 1 bypass ou divergência recente |
| `passos` | separar itens por jornada; definir owners provisórios; medir aging por subfila; revisar se algum subdomínio já provou dor própria |
| `done when` | backlog passa a ser lido por jornada, não por ferramenta genérica |
| `stop or rollback if` | a fila se mostrar pequena e a dor vier de owner ausente, não de mistura |
| `forum de revisão` | weekly de ownership e debt prioritization |

### Card 5. Separar Fila de Fraude Da Fila de Segurança Infra

| Campo | Conteúdo |
|---|---|
| `lane` | `2` |
| `objetivo` | impedir que fraude manual e alerta de segurança virem massa indiferenciada |
| `owner lider` | `SEC` com `BSR`; `FRO` se ativado |
| `co-owners` | `CAA`, `TCT` |
| `open condition` | casos manuais e alertas técnicos concorrendo na mesma fila |
| `evidencia minima` | tipos de caso, volume mínimo, fila atual e pelo menos 1 impacto de fricção ou perda |
| `passos` | classificar os casos; separar tracking; medir perda/fricção; decidir se cabe chapter ou fila dedicada |
| `done when` | caso manual deixa de competir diretamente com alerta de infra no mesmo fluxo |
| `stop or rollback if` | não houver fila manual real nem decisão humana recorrente |
| `forum de revisão` | review de fraude e fricção ou review de jornada de transação |

### Card 6. Limpeza De Alert Quality

| Campo | Conteúdo |
|---|---|
| `lane` | `3` |
| `objetivo` | reduzir ruído que consome on-call sem aumentar cobertura inútil |
| `owner lider` | `RMI` |
| `co-owners` | `CPO`, `RDE`, donos do serviço |
| `open condition` | on-call saturado por alertas acionáveis duvidosos |
| `evidencia minima` | alertas recentes, runbooks usados e serviço com ou sem SLO atual |
| `passos` | classificar ruído; remover ou agrupar alertas; ligar alerta a runbook; revisar source of truth de SLO |
| `done when` | amostra recente mostrar menos ruído e resposta mais acionável |
| `stop or rollback if` | o problema se mostrar falta de cobertura real e não ruído |
| `forum de revisão` | daily de confiabilidade e incidente |

### Card 7. Aproximar Evidência Do Processo

| Campo | Conteúdo |
|---|---|
| `lane` | `3` |
| `objetivo` | reduzir evidence pack bonito e processo fraco |
| `owner lider` | `CAA` |
| `co-owners` | dono do processo afetado |
| `open condition` | evidência existe, mas exceção ou owner continuam frouxos |
| `evidencia minima` | evidence pack, control map, exceção atual e owner do processo |
| `passos` | mapear onde a prova nasce; remover coleta manual dispensável; fixar owner e data; endurecer expiração de exceção |
| `done when` | ao menos 1 evidência crítica nasce do fluxo com owner e data claros |
| `stop or rollback if` | a origem nativa ainda não existir e a mudança depender de sistema não mapeado |
| `forum de revisão` | weekly de controles e exceções |

### Card 8. Revisar Coverage E Formato Do Time

| Campo | Conteúdo |
|---|---|
| `lane` | `4` |
| `objetivo` | alinhar jornada, horário prometido e topologia do time |
| `owner lider` | `WOM` com `TCT` |
| `co-owners` | `RMI`, `SMO`, `SEC`, `CPO` |
| `open condition` | coverage-mismatch provado ou dependência de herói recorrente |
| `evidencia minima` | escala atual, backlog aging, incidentes fora de horário, carga por domínio |
| `passos` | revisar promessa atual; comparar com uso real; testar simplificação, chapter ou embedded antes de hiring; registrar tradeoff |
| `done when` | a jornada crítica fica com coverage e topologia coerentes com a carga provada |
| `stop or rollback if` | a jornada ainda não estiver provada ou a fila continuar heterogênea |
| `forum de revisão` | monthly de cobertura e capacidade |

### Card 9. Subir Especialização De `R1` Para `R2/R3`

| Campo | Conteúdo |
|---|---|
| `lane` | `5` |
| `objetivo` | transformar capacidade embutida em chapter, fila dedicada ou célula legítima |
| `owner lider` | `TCT` com `WOM` e dono do domínio |
| `co-owners` | `CAA` e times afetados |
| `open condition` | jornada, volume, fila ou perda provados de forma recorrente |
| `evidencia minima` | gatilhos do `R1-R4`, dono temporário, backlog ou fila clara, impacto observado |
| `passos` | validar se `Lane 1` e `Lane 2` já foram tratadas; escolher formato inicial; definir owner, KPI e handoff; abrir piloto controlado |
| `done when` | a especialização sai de tese e opera com owner, escopo e boundaries explícitos |
| `stop or rollback if` | a dor cair após boundary/fila ou se a evidência continuar fraca |
| `forum de revisão` | weekly de ownership e debt prioritization + monthly de cobertura e capacidade |

## Leitura Crítica

- a thread agora não só sabe que intervenção priorizar; ela sabe como abrir a execução dessa intervenção
- isso reduz o risco de cada mudança correta virar iniciativa vaga, sem owner claro nem prova de fechamento
- o principal limite continua sendo o mesmo: os cards estão prontos para uso, mas ainda não foram exercitados com execução real em empresa-alvo

## Melhoria Sobre A Rodada Anterior

- antes a thread sabia sequenciar intervenções corretas
- agora ela também sabe empacotar essas intervenções em cards operacionais executáveis por time
- isso aproxima o modelo de uma linguagem de trabalho real, não só de recomendação
