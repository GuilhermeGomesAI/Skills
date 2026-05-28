# Technology Operations - Implementation Phases

## Objetivo

Transformar o modelo operacional em sequencia de implantacao. Este documento responde a pergunta "o que entra primeiro, o que pode esperar e como subir maturidade sem criar burocracia vazia".

Usar [team-activity-map.md](team-activity-map.md) para o desenho de times.
Usar [process-raci-matrix.md](process-raci-matrix.md) para ownership de processo.
Usar [24x7-severity-blueprint.md](24x7-severity-blueprint.md) para cobertura e escalacao.
Usar [company-calibration-checklist.md](company-calibration-checklist.md) antes de promover o modelo para empresa real sem evidencias minimas.

## Fase 1 - MVP Operacional

**Meta**
Sair do caos difuso e estabelecer dono, severidade, intake e resposta minima defensavel.

**Capacidades obrigatorias**
- `TCT`, `RMI`, `SMO`, `SEC` e `CPO` claramente identificados
- classificacao de severidade com `P0` a `P4`
- owner por servico, fila ou processo critico
- backlog unico de remediation estrutural
- registro minimo de incidente, change e excecao
- checklist minimo de calibracao da empresa

**Artefatos minimos**
- mapa de times e ownership
- matriz de handoff critica
- runbooks basicos de incidente e rollback
- evidence pack minimo para processos sensiveis

**Nao fazer ainda**
- inventar dez times especializados sem carga real
- prometer SLO sofisticado sem observabilidade confiavel
- abrir CAB pesado em empresa que ainda nao classifica ticket direito

## Fase 2 - Escala Controlada

**Meta**
Reduzir heroismo, estabilizar fluxos recorrentes e introduzir especializacao quando a horizontal nao aguenta.

**Capacidades obrigatorias**
- matriz `RACI` por processo critico
- on-call e escalacao coerentes com severidade
- metricas por fila, release, incidente, acesso e restore
- revisao de capacidade e cobertura
- especializacoes priorizadas por gatilho: `finops`, `iam-operations`, `dataops`, `fraud-ops`, `hr-systems-ops`

**Artefatos minimos**
- `process-raci-matrix.md`
- `24x7-severity-blueprint.md`
- scorecards de evidencias e KPIs
- exception log com expiração real

**Nao fazer ainda**
- transformar qualquer excecao em comite
- copiar modelo de banco grande sem volume ou pressao equivalente
- inflar headcount para compensar falta de padrao e automacao

## Fase 3 - Operacao Regulada

**Meta**
Operar com trilha nativa, segregacao real de funcao e capacidade de sustentar auditoria, crescimento e crise.

**Capacidades obrigatorias**
- evidencias nascendo do fluxo, nao de coleta posterior
- revisao formal de acessos, excecoes e mudancas emergenciais
- restore, rollback e response provados com recorrencia
- score operacional por dominio e por severidade
- split de times onde o risco pede dominio proprio

**Artefatos minimos**
- control maps por processo
- pacotes de evidencias renovados na cadencia correta
- calendarios de recertificacao, restore drill e review de cobertura
- backlog governado por custo de erro, nao por volume de reclamacao

**Nao fazer**
- aceitar renovacao automatica de excecao
- tratar dashboard como substituto de ownership
- fingir segregacao quando a mesma pessoa pede, aprova e executa

## Gatilhos Para Mudar De Fase

| Gatilho | Sinal |
|---|---|
| sair da fase 1 | incidentes ja tem severidade, owner e log; backlog estrutural existe; tickets criticos nao ficam sem rota |
| sair da fase 2 | processos criticos ja tem `RACI`; cobertura e on-call batem com severidade; especializacoes ja nasceram onde havia dor real |
| consolidar fase 3 | auditoria encontra menos ausencia de trilha; excecoes vencidas caem; restore e rollback sao provados; dependencia de heroi diminui |

## Perguntas Criticas

- a empresa esta tentando implantar governanca de fase 3 com maturidade de fase 1?
- a dor real e falta de gente, falta de desenho ou falta de disciplina?
- a especializacao esta sendo criada por necessidade operacional ou por vaidade de estrutura?
- o que ainda depende de uma pessoa especifica para funcionar?

## Melhoria Sobre A Rodada Anterior

- antes havia bom desenho, mas ainda faltava uma ordem de implantacao
- agora existe sequencia para sair de operacao reativa e chegar a operacao regulada
- isso evita o erro comum de copiar estruturas complexas antes de ter ownership e severidade funcionando
