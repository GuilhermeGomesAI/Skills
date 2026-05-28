# Technology Operations - Journey Team Coverage Map

## Objetivo

Sair do olhar centrado apenas em times e mostrar como jornadas criticas atravessam ownership, handoff e cobertura. Este documento responde a pergunta "quais times entram em cada jornada e onde a operacao ainda fica descoberta ou confusa".

Usar [baseline-team-review.md](baseline-team-review.md) para o estado atual dos times base.
Usar [specialized-team-review.md](specialized-team-review.md) para o estado atual das especializacoes.
Usar [24x7-severity-blueprint.md](24x7-severity-blueprint.md) para cobertura por severidade.
Usar [ownership-boundary-rules.md](ownership-boundary-rules.md) para resolver colisao entre dominios.

## Evidencia Da Thread Que Define Estas Jornadas

### `E1`

- o usuario pediu cobertura para `financeiro`, `RH`, `fintech` e `auditoria`
- o usuario exigiu papeis humanos reais como `COPS`, `DevOps`, `SRE`, `seguranca`, `banco de dados` e `Salesforce`
- o usuario exigiu operacao `24/7`
- o usuario rejeitou respostas simplistas

### `E2`

- a thread ja consolidou times base, especializacoes, `RACI`, blueprint `24x7`, baseline e scorecard de maturidade

## Como Ler

- `Time lider`: quem carrega a maior responsabilidade operacional na jornada
- `Times de suporte`: quem entra para sustentar decisao, execucao ou controle
- `Especializacao candidata`: especializacao que pode sair de readiness se a jornada mostrar dor real
- `Lacuna exposta`: onde o modelo ainda nao cobre a jornada com precisao suficiente

## Jornadas Criticas

### 1. Disponibilidade de servico ou transacao critica

| Campo | Consolidacao |
|---|---|
| Setores onde pesa mais | `fintech`, `financeiro` |
| Time lider | `RMI` (`E2`) |
| Times de suporte | `SMO`, `CPO`, `DDR`, `SEC`, `TCT` (`E2`) |
| Especializacao candidata | `fraud-ops` ou `finops`, dependendo da natureza do impacto (`E2`) |
| Atividades recorrentes | SLI/SLO, alert quality, runbook, rollback, restore, classification (`E2`) |
| Cobertura esperada | `24x7-primary` (`E1` para exigencia, `E2` para desenho) |
| Evidencia minima | impacto, jornada afetada, owner, timeline, mitigacao (`E2`) |
| Risco principal | tratar jornada financeira critica como incidente tecnico generico (`E2`) |
| Lacuna exposta | o modelo ainda nao tem uma celula vertical explicita de `payments-operations` ou `reconciliation-ops` (`E3`) |
| Pergunta critica | estamos lidando com indisponibilidade de servico ou com operacao financeira critica disfarcada de incidente SRE? |

### 2. Ciclo de identidade e acesso sensivel

| Campo | Consolidacao |
|---|---|
| Setores onde pesa mais | `financeiro`, `RH`, `auditoria` |
| Time lider | `IAM` quando ativado; antes disso, `SEC` com `CAA` (`E2`) |
| Times de suporte | `HRO`, `DDR`, `CPO`, donos de sistema (`E2`) |
| Especializacao candidata | `iam-operations` (`E2`) |
| Atividades recorrentes | JML, recertificacao, privilegio, excecao, stale access (`E2`) |
| Cobertura esperada | horario estendido com escalacao (`E2`) |
| Evidencia minima | aprovacao, expiracao, revogacao, evidencias de recertificacao (`E2`) |
| Risco principal | IAM virar apendice de SecOps e continuar sem ownership de ciclo de vida (`E2`) |
| Lacuna exposta | falta prova de volume e falha real para tirar `iam-operations` de `R1` (`E2` e `E3`) |
| Pergunta critica | o maior risco esta na tecnologia de IAM ou no fato de ninguem fechar o ciclo ponta a ponta? |

### 3. Onboarding, offboarding e people lifecycle

| Campo | Consolidacao |
|---|---|
| Setores onde pesa mais | `RH`, `financeiro` |
| Time lider | `HRO` quando ativado; antes disso, `BSR` com `IAM` (`E2`) |
| Times de suporte | `SEC`, `CAA`, `TCT` (`E2`) |
| Especializacao candidata | `hr-systems-ops` (`E2`) |
| Atividades recorrentes | reconciliar RH-IAM, tratar desligamento, validar people data, revisar excecoes de folha (`E2`) |
| Cobertura esperada | horario comercial com escalacao em janelas criticas (`E2`) |
| Evidencia minima | evento de RH, revogacao, integracao, alteracao sensivel, reconciliacao (`E2`) |
| Risco principal | tratar RH como backoffice administrativo e nao como operacao com risco de acesso e compliance (`E2`) |
| Lacuna exposta | a thread ainda nao prova se o problema dominante e HRIS, IAM ou processo manual (`E3`) |
| Pergunta critica | a dor e de sistema de RH ou de handoff quebrado entre RH, IAM e operacao? |

### 4. CRM, aprovacoes e confianca de reporting

| Campo | Consolidacao |
|---|---|
| Setores onde pesa mais | todos os setores com revenue ou operacao comercial relevante |
| Time lider | `BSR` (`E2`) |
| Times de suporte | `CAA`, `SEC`, `DOP`, `SMO` (`E2`) |
| Especializacao candidata | nenhuma nova na thread; pode haver split futuro de `finance-systems-ops` ou `revops-ops` (`E3`) |
| Atividades recorrentes | approval flow, data hygiene, reconciliacao de report, quote-to-cash (`E2`) |
| Cobertura esperada | horario estendido quando a jornada comercial for critica (`E2`) |
| Evidencia minima | owner do fluxo, approvals, fonte do report, bypasses, backlog admin (`E2`) |
| Risco principal | CRM virar fachada enquanto o processo real roda por email e planilha (`E2`) |
| Lacuna exposta | o modelo cobre CRM, mas ainda nao cobre explicitamente `ERP`, billing ou reconciliacao financeira (`E3`) |
| Pergunta critica | estamos resolvendo integridade do processo ou so administrando o SaaS comercial? |

### 5. Trilha de evidencias e relatorio regulatorio

| Campo | Consolidacao |
|---|---|
| Setores onde pesa mais | `auditoria`, `financeiro` |
| Time lider | `CAA` (`E2`) |
| Times de suporte | `TCT`, `IAM`, `RDE`, `DOP`, `BSR` (`E2`) |
| Especializacao candidata | `dataops` ou `iam-operations`, conforme a origem do gap (`E2`) |
| Atividades recorrentes | evidence refresh, exception management, reconciliacao de fonte, trilha de aprovacao (`E2`) |
| Cobertura esperada | horario comercial com resposta reforcada em janela de auditoria (`E2`) |
| Evidencia minima | control map, owner, prova nativa, expiracao de excecao (`E2`) |
| Risco principal | evidence pack bonito sustentando processo frouxo (`E2`) |
| Lacuna exposta | a thread ainda nao separa `regulatory-reporting-ops` como dominio proprio (`E3`) |
| Pergunta critica | a evidencia nasce do processo ou continua sendo reconstruida depois? |

### 6. Pipeline de dado, dataset critico e decisao operacional

| Campo | Consolidacao |
|---|---|
| Setores onde pesa mais | `fintech`, `auditoria`, empresas data-heavy |
| Time lider | `DOP` quando ativado; antes disso, `DDR` com `Platform` (`E2`) |
| Times de suporte | `BSR`, `CAA`, `RMI` (`E2`) |
| Especializacao candidata | `dataops` (`E2`) |
| Atividades recorrentes | monitorar pipeline, lineage, quality score, owner por dataset (`E2`) |
| Cobertura esperada | escala para pipeline critico; ampliar conforme impacto (`E2`) |
| Evidencia minima | pipeline falho, consumidor afetado, owner, recovery, score de qualidade (`E2`) |
| Risco principal | pipeline "saudavel" entregando dado ruim ou irreconciliavel (`E2`) |
| Lacuna exposta | ainda nao ha diferenciacao entre dado analitico, regulatorio e operacional em empresa real (`E3`) |
| Pergunta critica | a dor principal e disponibilidade do pipeline ou confianca no dado consumido? |

## Lacunas Estruturais Expostas Pelas Jornadas

| Lacuna | Evidencia na thread | Implicacao |
|---|---|---|
| ausencia de `payments-operations` explicito | a jornada de transacao critica distribui ownership entre `RMI`, `CPO`, `DDR`, `SEC` e possivelmente `FRO` (`E2`) | pode haver sobrecarga de SRE para problema que e tambem operacional-financeiro |
| ausencia de `finance-systems-ops` ou `ERP/billing ops` explicito | a jornada de CRM e reporting para em `BSR`, mas billing e reconciliacao nao ganharam celula propria (`E3`) | risco de processos financeiros ficarem escondidos sob business systems generico |
| ausencia de `regulatory-reporting-ops` explicito | `CAA` segura o controle, mas nem todo relatorio regulatorio e so controle (`E3`) | risco de misturar evidence management com operacao de reporte |

## Leitura Critica

- o modelo atual cobre melhor jornadas de confiabilidade, seguranca e controle do que jornadas explicitamente financeiras
- isso nao invalida o modelo; apenas mostra que o pedido do usuario ja esta empurrando o pack para uma terceira camada vertical
- a thread esta sendo honesta: nao esta fingindo que `fraud-ops` substitui `payments-operations`, nem que `BSR` substitui `ERP/billing ops`

## Melhoria Sobre A Rodada Anterior

- antes havia mapa por time e por especializacao, mas faltava a visao por jornada
- agora ficou visivel onde os times realmente se encontram e onde ainda existe vacuo vertical
- isso melhora a critica construtiva porque deixa de parecer que a estrutura atual cobre 100 por cento do problema
