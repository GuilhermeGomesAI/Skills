# Technology Operations - Assumption Challenge Log

## Objetivo

Registrar as premissas mais fortes deste modelo e o que poderia derruba-las. Este documento responde a pergunta "quais conclusoes estao corretas hoje, mas ainda dependem de premissas que uma empresa real pode contradizer".

Usar [continuous-review-canvas.md](continuous-review-canvas.md) para diferenciar `E1`, `E2` e `E3`.
Usar [evidence-debt-register.md](evidence-debt-register.md) para ver quais fatos reduziriam cada premissa.

## Premissas

| Premissa | Base atual | O que pode enfraquecer ou inverter | O que mudaria no desenho | Leitura critica |
|---|---|---|---|---|
| a operacao precisa de `24/7` significativo | `E1`: o usuario exigiu isso explicitamente | jornadas reais mostrarem que parte relevante pode operar por escala e nao por plantao permanente | reduzir `24x7-primary` em varios dominios e reforcar `24x7-escalation` | hoje a exigencia e legitima, mas ainda esta mais forte no desejo do que na prova por jornada |
| especializar melhora a operacao | `E1` e `E2`: o usuario pediu depth e o modelo mostrou varios dominios | discovery mostrar que o problema principal e dono frouxo em time existente | reforcar ownership e nao criar time novo | time novo e remedio ruim para disciplina ruim |
| `BSR` consegue sustentar CRM e parte de processos comerciais/financeiros | `E2`: o pack cobre CRM e revenue systems | stack financeira mostrar billing, ERP e conciliacao muito mais pesados que CRM | split para `finance-systems-ops` ou dominio parecido | `BSR` pode ter nascido comercial demais para alguns contextos financeiros |
| `CAA` consegue carregar controle e readiness de auditoria | `E2`: o modelo deu forte peso a evidencias e excecoes | janelas regulatorias e operacao de relatorio mostrarem que controle e producao devem separar | criar operacao regulatoria propria ou reforcar `DOP` e donos da fonte | controle bonito nao substitui operacao de reporte |
| `fraud-ops` e separado de `SEC` em ambientes financeiros relevantes | `E2`: fronteiras e journeys apontam essa separacao | baixa escala, pouca perda ou dominio de fraude inexistente | manter fraude embutida em `SEC` ou `BSR` | separar cedo demais cria ilha de risco sem volume |
| `IAM` merece peso crescente em financeiro, RH e auditoria | `E2`: `RACI`, jornadas e fronteiras reforcam isso | volume de acesso baixo e poucos sistemas sensiveis | manter disciplina de acesso nos donos atuais com apoio de `SEC`/`CAA` | nem todo problema de acesso merece celula propria |
| jornadas financeiras puras exigem terceira camada futura | `E2` e `E3`: mapa por jornada expôs vacuos em payments, billing/ERP e reporte | empresa real mostrar que esses fluxos ja cabem bem em times atuais com dono forte | reforcar teams atuais em vez de criar celulas novas | nomear a lacuna nao prova que ela precisa virar time |

## Perguntas Criticas Permanentes

- esta premissa veio de evidencia da thread ou de desenho sofisticado demais?
- se a empresa-alvo contradisser isso, qual documento do modelo quebra primeiro?
- estamos defendendo a estrutura certa ou a estrutura mais impressionante?
- existe alguma premissa sendo sustentada mais pelo pedido de ambicao do usuario do que por dados operacionais?

## Top 3 Premissas Mais Frageis Hoje

1. jornadas financeiras puras exigem terceira camada futura
2. a operacao precisa de `24/7` significativo em varios dominios e nao so em poucos
3. `BSR` e suficiente como guarda-chuva ate aparecer stack financeira real

## Melhoria Sobre A Rodada Anterior

- antes a thread criticava o modelo ao longo dos textos
- agora a critica estrutural esta registrada como premissa passivel de refutacao
- isso dificulta autoenganar o modelo com a propria ambicao
