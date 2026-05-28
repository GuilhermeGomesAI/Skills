# Technology Operations - Topology Decision Grid

## Objetivo

Definir como cada dominio deve se organizar: centralizado, embutido, federado ou hibrido. Este documento responde a pergunta "em qual formato cada time funciona melhor sem inflar organograma nem quebrar jornada critica".

Usar [team-activity-map.md](team-activity-map.md) para o desenho dos times.
Usar [journey-team-coverage-map.md](journey-team-coverage-map.md) para a criticidade das jornadas.
Usar [ownership-boundary-rules.md](ownership-boundary-rules.md) para evitar fronteiras confusas.
Usar [company-onboarding-evidence-pack.md](company-onboarding-evidence-pack.md) para validar a topologia em empresa real.

## Modelos De Topologia

| Modelo | Quando faz sentido | Risco se usado cedo demais |
|---|---|---|
| `centralizado-shared-service` | especialidade rara, governance forte, baixa necessidade de contexto local | backlog unico virar gargalo e fila opaca |
| `platform-as-product` | capacidade de padronizar e reduzir toil de varios squads | plataforma virar mais um gate e nao um acelerador |
| `embedded-in-squad` | jornada fortemente dependente de contexto de produto ou negocio | perda de padrao e duplicacao entre squads |
| `federated-chapter` | disciplina tecnica precisa existir em varios times, mas a execucao fica nos dominios | chapter sem autoridade virar comunidade decorativa |
| `dual-operating-model` | governance central com execucao local ou mista | conflito de ownership entre central e embutido |
| `24x7-command-cell` | resposta operacional continua e decisao em minutos importam | custo alto com uso fraco e pouca carga real |

## Eixos De Decisao

| Eixo | Pergunta |
|---|---|
| criticidade da jornada | se isso falhar, o negocio sente em minutos ou em dias? |
| escassez da especialidade | da para espalhar esta capacidade em varios squads sem perder qualidade? |
| necessidade de contexto local | a decisao depende muito de negocio, produto ou operacao especifica? |
| blast radius | erro local pode virar problema transversal? |
| pressao regulatoria | a trilha e a segregacao exigem governance central? |
| variabilidade da demanda | o volume e continuo ou em picos raros? |

## Recomendacao Por Time Base

### Technology Control Tower

| Campo | Recomendacao |
|---|---|
| Topologia primaria | `centralizado-shared-service` |
| Justificativa | ownership, priorizacao estrutural e arbitragem intertimes precisam de visao transversal (`E2`) |
| Quando hibridizar | quando dominios locais comecarem a empurrar backlog estrutural de forma recorrente (`E3`) |
| Anti-pattern | virar PMO sem autoridade e sem acoplamento com `RMI` e `WOM` |

### Cloud and Platform Operations

| Campo | Recomendacao |
|---|---|
| Topologia primaria | `platform-as-product` com operacao central |
| Justificativa | guardrails, IAM de cloud, backup e paved roads escalam melhor como produto interno (`E2`) |
| Quando embutir | quando produto critico exigir especialista muito proximo do squad ou da jornada (`E3`) |
| Anti-pattern | cada squad virar sua propria plataforma ou a plataforma virar burocracia central |

### Release and Delivery Engineering

| Campo | Recomendacao |
|---|---|
| Topologia primaria | `federated-chapter` com governance central |
| Justificativa | release e CI/CD precisam de padrao transversal, mas muito trabalho fica junto dos times de entrega (`E2`) |
| Quando centralizar mais | quando change failure e rollback virarem problema multi-time (`E3`) |
| Anti-pattern | time central tentando operar todos os pipelines no detalhe |

### Reliability and Major Incident

| Campo | Recomendacao |
|---|---|
| Topologia primaria | `24x7-command-cell` com ownership de servico distribuido |
| Justificativa | comando de incidente e disciplina de confiabilidade pedem resposta continua, mas a execucao nao pode sair do dono do servico (`E2`) |
| Quando embutir mais | quando a empresa tiver poucos servicos criticos e baixa rotacao de incidentes (`E3`) |
| Anti-pattern | SRE como time de suporte premium sem dono tecnico no servico |

### Security Operations

| Campo | Recomendacao |
|---|---|
| Topologia primaria | `dual-operating-model` |
| Justificativa | deteccao e containment pedem centro forte; hygiene e remediacao precisam se espalhar pelos donos dos sistemas (`E2`) |
| Quando centralizar mais | em ambiente financeiro sensivel ou com sinais ativos frequentes (`E1` e `E2`) |
| Anti-pattern | secops tentando ser SOC, IAM, fraude e governance ao mesmo tempo |

### Data and Database Reliability

| Campo | Recomendacao |
|---|---|
| Topologia primaria | `centralizado-shared-service` com pontos focais por jornada |
| Justificativa | restore, schema, acesso privilegiado e continuidade de dado sao especialidades raras e perigosas de pulverizar (`E2`) |
| Quando federar | quando datasets e pipelines criticos comecarem a puxar `dataops` proprio (`E2` e `E3`) |
| Anti-pattern | jogar store transacional e problema de dado consumido na mesma fila sem distincao |

### Business Systems and Revenue Operations

| Campo | Recomendacao |
|---|---|
| Topologia primaria | `dual-operating-model` |
| Justificativa | governance sistemica central, mas forte necessidade de contexto de negocio por jornada (`E2`) |
| Quando splitar | quando CRM, billing/ERP, RH ou reporting passarem a competir sem caber no mesmo backlog (`E2` e `E3`) |
| Anti-pattern | business systems virar o saco comum de qualquer SaaS corporativo |

### Service Management Office

| Campo | Recomendacao |
|---|---|
| Topologia primaria | `centralizado-shared-service` |
| Justificativa | severidade, intake e fila precisam de linguagem unica (`E2`) |
| Quando distribuir mais | quando dominios tiverem volume e maturidade para intake especializado sem perder padrao (`E3`) |
| Anti-pattern | fila central mascarando ausencia de ownership nos dominios |

### Controls and Audit Assurance

| Campo | Recomendacao |
|---|---|
| Topologia primaria | `centralizado-shared-service` com evidência distribuida |
| Justificativa | challenge, trilha e excecao pedem independencia; a prova nasce nos dominios (`E2`) |
| Quando reforcar localmente | quando janela regulatoria ou dominio critico exigir champions embutidos (`E3`) |
| Anti-pattern | controle central coletando screenshot de processo que ninguem opera direito |

### Workforce and Operating Model

| Campo | Recomendacao |
|---|---|
| Topologia primaria | `centralizado-shared-service` |
| Justificativa | cobertura, carga e desenho de times exigem visao do sistema inteiro (`E2`) |
| Quando apoiar localmente | em reorganizacao forte, fusao ou dominios com forte especificidade operacional (`E3`) |
| Anti-pattern | discutir headcount sem mudar ownership, jornada ou escopo |

## Recomendacao Por Especializacao

| Especializacao | Topologia inicial recomendada | Quando deixar de ser isso |
|---|---|---|
| `finops` | chapter dentro de `CPO` ou `TCT` | quando custo material, forecast ruim e conflito com resiliencia virarem recorrentes |
| `iam-operations` | fila dedicada ou chapter com `SEC`/`CAA` | quando JML, recertificacao e privilegio sensivel criarem demanda propria |
| `dataops` | fila dedicada em engenharia de dados ou `DDR` | quando pipeline, quality e owner de dataset virarem dominio transversal |
| `fraud-ops` | celula propria so com perda ou fila manual real | quando fraude deixar de ser evento raro e virar jornada recorrente |
| `hr-systems-ops` | chapter dentro de `BSR` com `IAM` | quando HRIS, folha e people lifecycle tiverem acoplamento sistemico forte |

## Triggers De Mudanca De Topologia

| Trigger | Mudanca sugerida |
|---|---|
| backlog central envelhecendo em dominio com alta especificidade | mover parte da execucao para embedded ou chapter |
| padrao fragmentado entre varios squads | reforcar chapter ou central governance |
| especialista unico virando gargalo | centralizar disciplina ou criar cell dedicada |
| jornada critica exigindo resposta fora de horario | revisar se precisa `24x7-command-cell` ou escala reforcada |
| mesmo tema competindo em backlog de sistemas diferentes | separar por jornada ou dominio, nao por ferramenta |

## Perguntas Criticas

- este dominio precisa de contexto local ou de padrao transversal?
- se eu embutir, eu perco governanca; se eu centralizar, eu perco throughput?
- a topologia proposta reduz handoff ou so muda o lugar da fila?
- estamos desenhando times pela jornada ou pelo organograma historico?

## Leitura Critica

- o modelo agora responde melhor ao pedido do usuario sobre squads e papéis sem inventar headcount absoluto
- a maior honestidade aqui e esta: topologia sem contexto real de empresa ainda e desenho, nao prova
- mesmo assim, isso melhora bastante porque deixa claro quando centralizar, federar ou embutir e quando nao fazer isso

## Melhoria Sobre A Rodada Anterior

- antes a thread dizia quais times deveriam existir, mas ainda nao em qual formato organizacional
- agora existe uma grade de decisao de topologia por time e especializacao
- isso reduz o risco de organograma bonito com desenho operacional errado
