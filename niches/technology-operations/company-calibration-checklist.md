# Technology Operations - Company Calibration Checklist

## Objetivo

Explicitar o que falta para transformar este modelo em verdade operacional de uma empresa especifica. Este documento responde a pergunta "quais informacoes minimas precisamos antes de afirmar atividades em andamento, bloqueios reais, sistemas exatos e cobertura final".

Usar [continuous-review-canvas.md](continuous-review-canvas.md) para as rodadas continuas.
Usar [sector-specialization-map.md](sector-specialization-map.md) para decidir especializacoes.
Usar [implementation-phases.md](implementation-phases.md) para sequenciar a implantacao.

## Evidencia Que A Thread Ja Tem

### `E1`

- os setores-alvo sao `financeiro`, `RH`, `fintech` e `auditoria`
- as funcoes obrigatorias incluem `COPS`, `DevOps`, `SRE`, `seguranca`, `banco de dados` e `Salesforce`
- a operacao desejada precisa ser `24/7`
- o usuario quer postura critica, evidencias e melhoria agressiva por rodada

## O Que Ainda Falta Para Falar De Empresa Real

### 1. Jornadas criticas do negocio

**O que coletar**
- quais fluxos realmente param receita, risco ou operacao
- exemplos: pagamento, onboarding, folha, fechamento, CRM, relatorio regulatorio

**Por que importa**
- sem jornada critica, `P0` e `P1` viram opiniao

**Decisoes que isso libera**
- `24x7-primary`
- prioridade de especializacao
- ordem de remediacao

### 2. Inventario de sistemas e ownership atual

**O que coletar**
- cloud, bancos, CRM, IAM, ITSM, observabilidade, ERP, HRIS, SIEM, pipeline de dados
- owner atual por sistema ou processo

**Por que importa**
- a thread hoje sustenta superficies genericas, nao stack real

**Decisoes que isso libera**
- handoffs corretos
- coverage real
- risco de concentracao

### 3. Topologia de times atual

**O que coletar**
- squads, shared services, chapters, on-call, terceirizacao, follow-the-sun

**Por que importa**
- sem isso, `Workforce and Operating Model` continua hipotese de desenho

**Decisoes que isso libera**
- split ou fusao de times
- centralizado vs embedded
- carga por funcao

### 4. Pressao regulatoria e de auditoria

**O que coletar**
- setores regulados, tipo de auditoria, segregacao de funcao, requisitos de trilha

**Por que importa**
- sem isso, `Controls and Audit` pode ficar superdimensionado ou subdimensionado

**Decisoes que isso libera**
- nivel de formalidade
- exigencia de evidencias nativas
- gates de acesso e change

### 5. Historico operacional recente

**O que coletar**
- incidentes, falhas de release, restore tests, excecoes, atrasos de onboarding/offboarding, backlog aging

**Por que importa**
- sem historico, nao existe `atividade em andamento` nem `bloqueio real`

**Decisoes que isso libera**
- foco de remediation
- severidade real
- times sobrecarregados

### 6. Modelo de cobertura atual

**O que coletar**
- quem responde fora de horario
- tempos reais de resposta
- se ha runbook, pager, rotacao e autoridade

**Por que importa**
- o usuario pediu `24/7`, mas a thread ainda nao prova qual parte precisa de `24x7-primary`

**Decisoes que isso libera**
- desenho de on-call
- `24x7-primary` vs `24x7-escalation`
- risco de over-promise

### 7. Volume e economics

**O que coletar**
- custo de cloud, volume transacional, backlog por fila, numero de acessos, volume de fraude, complexidade de people ops

**Por que importa**
- especializacao sem volume suficiente cria estrutura cara e oca

**Decisoes que isso libera**
- quando criar `finops`, `fraud-ops`, `iam-operations`, `dataops`, `hr-systems-ops`

## Sinais De Que O Modelo Ainda Esta Generico Demais

- nenhum sistema foi nomeado alem de categorias
- nenhum owner real foi identificado por nome ou funcao existente
- nao existe historico de incidente ou fila
- a empresa pede `24/7` sem explicar qual jornada morre fora de horario
- ha pedido de especializacao sem gatilho de risco, volume ou regulacao

## Evidencia Minima Para Sair Do Generico

| Bloco | Minimo necessario |
|---|---|
| negocio | 3 jornadas criticas e seus impactos |
| sistemas | top 10 sistemas com owner atual |
| operacao | 5 incidentes ou falhas recentes |
| cobertura | on-call atual e horarios reais |
| controle | 5 processos com evidencia ou ausencia de evidencia |
| capacidade | squads atuais, shared services e principais gargalos |

## Perguntas Criticas

- esta empresa realmente precisa de todos os times propostos ou esta pedindo ambicao sem volume?
- qual jornada justifica o pedido de `24/7`?
- existe mais risco hoje em falta de especializacao ou em excesso de fragmentacao?
- a empresa quer ownership real ou apenas nomes fortes para parecer madura?

## Melhoria Sobre A Rodada Anterior

- antes o material estava forte em desenho, mas podia induzir falsa sensacao de especificidade
- agora ficou explicito o que ja esta sustentado pela thread e o que ainda depende de calibracao de empresa real
- isso melhora a qualidade da critica e reduz o risco de recomendacao decorativa
