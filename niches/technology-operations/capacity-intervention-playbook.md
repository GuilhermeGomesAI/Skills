# Technology Operations - Capacity Intervention Playbook

## Objetivo

Definir o que fazer quando a capacidade nao bate com a ambicao operacional. Este documento responde a pergunta "quando contratar, reorganizar, simplificar, automatizar ou reduzir promessa".

Usar [operational-signal-catalog.md](operational-signal-catalog.md) para sinais de pressao.
Usar [trigger-threshold-matrix.md](trigger-threshold-matrix.md) para gatilhos.
Usar [topology-decision-grid.md](topology-decision-grid.md) para ajustar o formato do time.
Usar [evidence-promotion-rules.md](evidence-promotion-rules.md) para nao subir maturidade sem prova.

## Regra Central

- capacidade insuficiente nem sempre significa contratar
- contratar sem corrigir ownership, jornada ou handoff quase sempre compra custo antes de comprar melhoria

## Tipos De Intervencao

| Intervencao | Quando considerar primeiro | Risco se usada errado |
|---|---|---|
| `reorganizar ownership` | quando o problema e dono difuso ou fila mal roteada | parecer barato e nao resolver sobrecarga real |
| `simplificar promessa` | quando a cobertura prometida excede a capacidade comprovada | ser lido como falta de ambicao em vez de realismo operacional |
| `automatizar ou padronizar` | quando toil, excecao repetida e setup manual dominam | automatizar caos e acelerar erro |
| `criar chapter/fila dedicada` | quando demanda recorrente nao cabe mais no backlog atual | fragmentar cedo demais |
| `contratar pontualmente` | quando ha gargalo de especialidade ou carga persistente com desenho ja razoavel | inflar custo sem resolver raiz |
| `criar time novo` | quando jornada, volume e risco provam dominio proprio | transformar falta de disciplina em organograma |

## Playbooks Por Sintoma

### 1. On-call saturado

| Se o sinal for... | Intervencao mais correta | O que testar antes de contratar |
|---|---|---|
| ruido de alerta alto | reduzir ruido e melhorar runbooks | qualidade de alerta, SLO, rollback |
| incidentes recorrentes mesma causa | remediation estrutural | backlog estrutural e ownership |
| jornada critica sem cobertura real | rever promessa ou reforcar escala | jornada, horario, capacidade atual |

### 2. Backlog central envelhecendo

| Se o sinal for... | Intervencao mais correta | O que testar antes de contratar |
|---|---|---|
| fila com temas heterogeneos | separar por jornada ou dominio | `BSR`, `SMO` e especializacoes candidatas |
| poucos especialistas concentrando tudo | chapter, queue dedicada ou treinamento local | escassez real da habilidade |
| trabalho repetitivo e manual | padronizar ou automatizar | paved roads, templates, workflow |

### 3. Excecao e controle virando rotina

| Se o sinal for... | Intervencao mais correta | O que testar antes de contratar |
|---|---|---|
| excecao vencida recorrente | endurecer governance e owner | ciclo de exception, prova de compensacao |
| evidencia manual demais | aproximar dono da prova do processo | fonte nativa e ritos de controle |
| auditoria pressionando varios dominios | reforcar champions locais antes de time novo | natureza real dos findings |

### 4. Business systems sobrecarregado

| Se o sinal for... | Intervencao mais correta | O que testar antes de contratar |
|---|---|---|
| CRM, RH e billing competindo na mesma fila | separar backlog por jornada | split interno antes de novo time |
| billing/ERP puxando excecao recorrente | avaliar `finance-systems-ops` | stack, owner e backlog reais |
| HRIS/IAM puxando incidentes e people data sensivel | avaliar `hr-systems-ops` | acoplamento sistemico real |

### 5. Especializacao sendo pedida cedo demais

| Se o sinal for... | Intervencao mais correta | O que testar antes de contratar |
|---|---|---|
| discurso forte e fila fraca | segurar ativacao | volume, impacto e owner temporario |
| dor causada por dono frouxo no time atual | corrigir ownership | boundary e contract antes de split |
| jornada existe, mas carga ainda e baixa | usar chapter ou fila dedicada | repeticao, SLA, criticidade |

## Regras De Escalada De Capacidade

1. primeiro corrigir ownership difuso
2. depois corrigir rotina e padrao
3. depois verificar se a promessa operacional esta acima da capacidade
4. so entao decidir entre hiring, chapter ou time novo

## Perguntas Criticas

- estamos tentando comprar capacidade para um desenho que ainda e ruim?
- a dor e falta de pessoas ou excesso de ambiguidade?
- a automacao vai reduzir toil real ou so esconder fila?
- a promessa de `24/7` esta maior que a necessidade real da jornada?

## Leitura Critica

- este playbook responde melhor a ambicao do usuario sobre squads e pessoas sem inventar numerologia de headcount
- a maior honestidade aqui e reconhecer que, sem empresa real, nao ha numero correto de pessoas; ha apenas intervencao mais ou menos defensavel
- isso melhora muito o modelo porque evita transformar "mais gente" na resposta default

## Melhoria Sobre A Rodada Anterior

- antes a thread sabia quando havia pressao; agora sabe como intervir sem saltar direto para hiring ou reorg cosmetica
- isso traz a discussao de capacidade para um nivel mais senior e mais defensavel
