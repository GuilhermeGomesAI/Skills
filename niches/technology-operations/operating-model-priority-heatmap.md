# Technology Operations - Operating Model Priority Heatmap

## Objetivo

Consolidar onde o modelo esta mais forte, mais fraco e mais perigoso. Este documento responde a pergunta "quais dominios merecem ataque primeiro quando a empresa entrar em calibracao real".

Usar [baseline-team-review.md](baseline-team-review.md) para a leitura por time.
Usar [team-maturity-scorecard.md](team-maturity-scorecard.md) para maturidade.
Usar [coordination-readiness-checks.md](coordination-readiness-checks.md) para coordenacao.
Usar [evidence-debt-register.md](evidence-debt-register.md) para o custo de faltar contexto.
Usar [operating-model-acceptance-gates.md](operating-model-acceptance-gates.md) para saber o que trava a aceitacao.

## Escalas

- `Prioridade`
  - `P0`: atacar primeiro no piloto
  - `P1`: atacar cedo, mas nao antes dos blocos estruturais
  - `P2`: aprofundar depois de jornada, owner e cobertura minimamente claros
- `Exposicao`
  - `alta`: o dominio pode distorcer jornadas criticas cedo
  - `media`: o dominio pesa, mas depende de contexto setorial
  - `baixa`: o dominio e importante, mas nao e o gargalo inicial do desenho

## Heatmap Dos Times Base

| Time | Nota atual | Pressao de evidÃªncia | Prontidao de coordenacao | Exposicao | Prioridade | Leitura critica | Primeiro ataque recomendado |
|---|---|---|---|---|---|---|---|
| `RMI` | `1.6` | `D1` | `2` | alta | `P0` | e o dominio mais maduro no desenho, mas tambem o mais perigoso de validar mal por causa do `24/7` e das jornadas criticas | validar jornadas, on-call atual e dois incidentes reais |
| `SEC` | `1.6` | `D1/D2` | `2` | alta | `P0` | forte no papel, mas risco alto de misturar seguranca, IAM e fraude sem contexto real | validar fontes de alerta, tempos de triagem e fronteira com IAM/fraude |
| `SMO` | `1.4` | `D1` | `2` | alta | `P0` | intake e severidade podem mascarar ou ordenar bem toda a operacao | validar filas, aging, SLA e classificacao real |
| `TCT` | `1.2` | `D1` | `2` | alta | `P0` | se ownership real nao aparecer, o resto do modelo vira sofisticacao sem ancora | provar owners atuais e backlog estrutural vivo |
| `BSR` | `1.2` | `D1/D2` | `1-2` | alta | `P0` | e um dos dominios mais frágeis porque pode esconder CRM, billing, RH e reporting num backlog unico | separar backlog e jornada antes de discutir novos dominios |
| `CAA` | `1.4` | `D1/D2` | `2` | alta | `P1` | controle esta forte, mas pode parecer mais maduro do que a operacao que ele deveria provar | validar exception log, control map e evidence source reais |
| `DDR` | `1.4` | `D1/D2` | `2` | media-alta | `P1` | restore e schema estao bem desenhados, mas o modelo ainda pode encerrar crise antes da reconciliacao de negocio | validar restore recente, stores criticos e owner funcional do consumo |
| `CPO` | `1.4` | `D1/D3` | `2` | media-alta | `P1` | boa estrutura, mas sem stack real cloud/platform o desenho pode centralizar ou embutir errado | provar cloud accounts, IAM de cloud, backup e custo sem owner |
| `WOM` | `1.0` | `D1` | `1` | media-alta | `P1` | o dominio mais dependente de empresa real; sem topologia e carga, qualquer discussao de squads e fraca | coletar squads atuais, cobertura e dependencia de individuos-chave |
| `RDE` | `1.4` | `D1` | `2` | media | `P1` | pipelines e release parecem maduros, mas ainda sem prova de rollout, approval e rollback reais | validar duas releases recentes e um rollback ou go/no-go real |

## Heatmap Das Especializacoes

| Especializacao | Estado atual | Pressao de evidÃªncia | Exposicao | Prioridade | Leitura critica | Primeiro ataque recomendado |
|---|---|---|---|---|---|---|
| `iam-operations` | `R1` | `D2` | alta | `P0` | uma das especializacoes mais plausiveis de subir rapido em financeiro, RH e auditoria | validar JML, stale access e recertificacao |
| `fraud-ops` | `R1` | `D2` | alta em fintech | `P0` | forte candidato em fintech, mas perigoso de ativar por narrativa de risco sem fila real | validar perda, fila manual e falso positivo |
| `hr-systems-ops` | `R1` | `D2` | media-alta em RH heavy | `P1` | pode subir cedo quando RH, IAM e folha se cruzam forte | validar HRIS, onboarding/offboarding e folha |
| `dataops` | `R1` | `D2` | media-alta | `P1` | importante quando dado vira jornada, mas facil chamar de `dataops` algo que e so backlog de engenharia | validar pipeline critico, dataset owner e falha de qualidade |
| `finops` | `R1` | `D3` | media | `P2` | util, mas ainda nao e o primeiro gargalo estrutural sem custo e margem reais | provar gasto sem owner e conflito custo x resiliencia |

## Heatmap Dos Candidatos De Terceira Camada

| Candidato | Estado atual | Pressao de evidÃªncia | Exposicao | Prioridade | Leitura critica | Primeiro ataque recomendado |
|---|---|---|---|---|---|---|
| `payments-operations` | `R0` | `D1` | alta em fintech/pagamento | `P1` | lacuna real de jornada, mas ainda perigosa de transformar cedo em time | validar jornada de pagamento, perda e handoff quebrado |
| `finance-systems-ops` | `R0` | `D1` | media-alta em financeiro | `P1` | pode virar dominio real ou simplesmente revelar que `BSR` esta mal segmentado | provar stack de billing/ERP e backlog proprio |
| `reconciliation-ops` | `R0` | `D2` | media | `P2` | pode ser sintoma de dado ou processo, nao dominio proprio | validar break queue e impacto de fechamento |
| `regulatory-reporting-ops` | `R0` | `D2` | media-alta em regulado | `P1` | plausivel em ambiente regulado, mas so com janela e reconciliacao reais | validar reporte, janela critica e diferenca entre controle e producao |

## Leitura Consolidada

### Onde atacar primeiro

1. `RMI`
2. `SEC`
3. `SMO`
4. `TCT`
5. `BSR`

### Por que estes cinco primeiro

- concentram as jornadas mais criticas
- distorcem mais rapidamente a leitura de `24/7`
- sem eles bem calibrados, o resto do modelo herda confusao de owner, severidade, fila e jornada

### O que continua fraco

- a thread continua sem observacao de campo, entao a heatmap ainda e orientada por risco de desenho e nao por carga observada
- `WOM` continua com nota baixa nao porque o dominio seja fraco, mas porque depende demais de empresa real
- varios candidatos financeiros ainda podem cair de prioridade se a empresa real nao confirmar stack e jornada

## Melhoria Sobre A Rodada Anterior

- antes havia muitos artefatos bons, mas faltava uma visao unica de prioridade
- agora a thread sabe quais dominios merecem o primeiro ataque em um piloto real
- isso reduz o risco de sofisticar zonas menos urgentes enquanto a fundacao continua frouxa
