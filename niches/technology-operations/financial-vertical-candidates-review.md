# Technology Operations - Financial Vertical Candidates Review

## Objetivo

Tratar os vacuos verticais expostos em [journey-team-coverage-map.md](journey-team-coverage-map.md) com o mesmo rigor aplicado aos outros dominios. Este documento responde a pergunta "quais celulas financeiras ou regulatorias podem precisar existir alem dos times base e das especializacoes ja desenhadas".

Usar [journey-team-coverage-map.md](journey-team-coverage-map.md) para a origem das lacunas.
Usar [specialization-activation-matrix.md](specialization-activation-matrix.md) como referencia de disciplina de ativacao.
Usar [ownership-boundary-rules.md](ownership-boundary-rules.md) para evitar que estas celulas virem sobreposicao elegante.

## Regra De Leitura

- `E1`: evidencia explicita do usuario nesta thread
- `E2`: consolidado pelos artefatos desta thread
- `E3`: inferencia util, ainda sem dado de empresa real
- `nao evidenciado`: a thread nao trouxe dado suficiente para afirmar

## 1. Payments Operations

| Campo | Consolidacao |
|---|---|
| Missao | operar autorizacao, captura, settlement, reversao e continuidade de transacao critica (`E3`) |
| Responsabilidades | health de transacao, roteamento, falha operacional de pagamento, reconciliacao de fluxo com risco de perda imediata (`E3`) |
| Atividades recorrentes | monitorar taxas de autorizacao, falhas de processamento, retries, filas de excecao e impacto por meio de pagamento (`E3`) |
| Atividades em andamento | nao evidenciado |
| Entregas | mapa de jornada de pagamento, fila de excecoes, relatorio de perda operacional por transacao (`E3`) |
| Dependencias | `RMI`, `CPO`, `DDR`, `SEC`, `FRO`, `TCT` (`E2` e `E3`) |
| Sistemas envolvidos | gateways, adquirencia, ledger operacional, antifraude, conciliation surfaces (`E3`) |
| Riscos | SRE absorver dor de pagamento sem contexto financeiro, perda silenciosa, degradacao em cadeia (`E3`) |
| Bloqueios | nao ha empresa-alvo com stack de pagamento, volume, perda ou jornadas transacionais reais (`E3`) |
| Cadencia operacional | potencialmente `24x7-primary` em operacao financeira sensivel (`E1` para exigencia 24/7, `E3` para a celula) |
| Lacunas de cobertura | hoje a jornada esta distribuida entre `RMI`, `CPO`, `DDR`, `SEC` e `FRO` (`E2`) |
| Pendencias de informacao | meios de pagamento, autorizacao, settlement, chargeback, perda por indisponibilidade, janelas de conciliacao (`E3`) |
| Mudancas desde a ultima rodada | saiu de lacuna nomeada no mapa de jornada para candidata explicita de terceira camada (`E2`) |
| Pergunta critica | a empresa realmente precisa de `payments-operations` ou precisa primeiro parar de esconder pagamento dentro de incidentes tecnicos? |
| Proxima melhoria | so promover se houver jornada de pagamento real, perda sensivel e handoff recorrente quebrando entre times base |

## 2. Reconciliation Operations

| Campo | Consolidacao |
|---|---|
| Missao | garantir que eventos financeiros fecham com consistencia entre origem, processamento e contabilizacao (`E3`) |
| Responsabilidades | conciliacao operacional, break handling, ajuste de discrepancia, rastreabilidade de diferenca (`E3`) |
| Atividades recorrentes | reconciliar lotes, tratar breaks, revisar diferencas, escalar falha de fechamento (`E3`) |
| Atividades em andamento | nao evidenciado |
| Entregas | break queue, aging de reconciliacao, racional de ajuste e trilha de fechamento (`E3`) |
| Dependencias | `DDR`, `BSR`, `CAA`, `DOP`, `TCT` (`E2` e `E3`) |
| Sistemas envolvidos | billing, ERP, ledger, reports, bancos, arquivos de conciliacao (`E3`) |
| Riscos | diferenca financeira descoberta tarde, ownership diluido entre dados, sistema e controle (`E3`) |
| Bloqueios | a thread ainda nao trouxe backlog de break, janela de fechamento ou origem de divergencia real (`E3`) |
| Cadencia operacional | diaria; pode escalar em fechamento ou incidente financeiro (`E3`) |
| Lacunas de cobertura | hoje a reconciliacao fica implícita entre `BSR`, `CAA`, `DDR` e possivelmente `DOP` (`E3`) |
| Pendencias de informacao | processos de fechamento, volume de breaks, tempo de resolucao, relatorio regulatorio dependente (`E3`) |
| Mudancas desde a ultima rodada | a lacuna de `reconciliation-ops` agora deixou de estar escondida dentro de business systems generico (`E2` e `E3`) |
| Pergunta critica | o problema e conciliacao como disciplina operacional ou dado ruim e processo frouxo disfarcados de break financeiro? |
| Proxima melhoria | ativar so se houver fila de break recorrente, impacto de fechamento e dono difuso entre times atuais |

## 3. Finance Systems Operations

| Campo | Consolidacao |
|---|---|
| Missao | operar ERP, billing, cobranca, fiscalidade sistemica e fluxos financeiros de negocio (`E3`) |
| Responsabilidades | integridade de processo financeiro em sistemas, approvals sensiveis, billing continuity, interface com reporting (`E3`) |
| Atividades recorrentes | revisar integrações, excecoes de billing, aprovacoes financeiras, hygiene de configuracao e ownership de fluxo (`E3`) |
| Atividades em andamento | nao evidenciado |
| Entregas | mapa de processo financeiro sistemico, backlog de correcoes, fila de excecoes operacionais (`E3`) |
| Dependencias | `BSR`, `CAA`, `DDR`, `DOP`, `SMO` (`E2` e `E3`) |
| Sistemas envolvidos | ERP, billing, order-to-cash, tax engines, reporting financeiro (`E3`) |
| Riscos | business systems ficar comercial demais e deixar billing/ERP sem dono operacional real (`E2` e `E3`) |
| Bloqueios | nao ha stack financeira concreta nesta thread, nem evidencia de billing ou ERP critico (`E3`) |
| Cadencia operacional | horario estendido ou diario conforme peso do negocio (`E3`) |
| Lacunas de cobertura | `BSR` cobre CRM e aprovacoes, mas billing e ERP ainda nao tem celula explicita (`E2` e `E3`) |
| Pendencias de informacao | ERP atual, billing model, fiscalidade, exceptions, donos de fluxo e dependencia de planilhas (`E3`) |
| Mudancas desde a ultima rodada | o vacuo de `finance-systems-ops` saiu de observacao critica e virou candidata desenhada (`E2`) |
| Pergunta critica | a empresa quer um time financeiro-sistêmico porque o dominio existe ou porque `BSR` foi desenhado amplo demais? |
| Proxima melhoria | mapear quando expandir `BSR` basta e quando billing/ERP exige dominio proprio |

## 4. Regulatory Reporting Operations

| Campo | Consolidacao |
|---|---|
| Missao | operar producao, reconciliacao e entrega de relatorio regulatorio com trilha e repetibilidade (`E3`) |
| Responsabilidades | fechamento de relatorio, fonte de dado, reconciliacao de numero, janela de entrega, excecoes e reruns (`E3`) |
| Atividades recorrentes | validar fonte, rodar conciliacao, tratar divergencia, aprovar entrega e versionar evidencia (`E3`) |
| Atividades em andamento | nao evidenciado |
| Entregas | pack de relatorio, exceptions por janela, trilha de aprovacao e reconciliacao (`E3`) |
| Dependencias | `CAA`, `DOP`, `IAM`, `BSR`, `TCT` (`E2` e `E3`) |
| Sistemas envolvidos | data pipelines, engines de reporte, ERP, repositórios de evidencia (`E3`) |
| Riscos | misturar operacao de relatorio com simples evidence management, esconder erro de numero atras de prova bonita (`E3`) |
| Bloqueios | nao ha tipo de relatorio, janela ou obrigacao regulatoria real informada (`E3`) |
| Cadencia operacional | por janela regulatoria, com reforco forte em datas criticas (`E3`) |
| Lacunas de cobertura | `CAA` cobre o controle, mas nao necessariamente a operacao de producao do relatorio (`E2` e `E3`) |
| Pendencias de informacao | relatorios obrigatorios, janelas, fontes, reconciliações, historico de atraso ou divergencia (`E3`) |
| Mudancas desde a ultima rodada | o vacuo de `regulatory-reporting-ops` saiu de lacuna estrutural para candidata operavel (`E2`) |
| Pergunta critica | o problema dominante e compliance documental ou operacao real de fechamento e entrega? |
| Proxima melhoria | ativar apenas quando existir janela regulatoria critica e reconciliacao operacional recorrente |

## Leitura Consolidada Dos Candidatos

### Melhorou de forma material

- os vacuos financeiros e regulatorios agora deixaram de ser observacao abstrata e viraram candidaturas revisaveis
- o modelo ficou mais honesto sobre o que ainda nao cobre com os times atuais
- cada candidato ja nasce com critica de ativacao, e nao so com descricao de papel

### Continua fraco

- todos os quatro candidatos ainda estao em fase anterior ate mesmo ao `R1` operacional das especializacoes anteriores
- a thread ainda nao tem evidencia suficiente para dizer se estes dominios devem ser times, chapters ou apenas jornadas melhor cobertas pelos times atuais

### O que precisa ser aprofundado

1. separar estado de cada candidato entre `R0` e `R1`
2. decidir quando reforcar times atuais basta e quando a lacuna exige celula nova
3. ligar estas candidaturas a discovery especifico de empresa financeira real

## Melhoria Sobre A Rodada Anterior

- antes a thread apontava as lacunas por jornada
- agora ela tambem mostra como essas lacunas poderiam virar dominios reais sem vender a ativacao cedo demais
