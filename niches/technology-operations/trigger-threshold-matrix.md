# Technology Operations - Trigger Threshold Matrix

## Objetivo

Converter sinais em acao. Este documento responde a pergunta "qual evento ou threshold deve disparar escalation, remediation, revisao de cobertura ou discussao de especializacao".

Usar [operational-signal-catalog.md](operational-signal-catalog.md) para os sinais.
Usar [specialization-activation-matrix.md](specialization-activation-matrix.md) para ativacao de especializacoes.
Usar [journey-gap-decision-matrix.md](journey-gap-decision-matrix.md) para lacunas de terceira camada.
Usar [coordination-readiness-checks.md](coordination-readiness-checks.md) para readiness de coordenacao.

## Regra De Leitura

- thresholds abaixo sao gatilhos de referencia
- nao usar numero de referencia como dogma sem contexto de empresa
- o trigger deve sempre disparar uma decisao explicita, nunca apenas "observar"

## Gatilhos De Estrutura e Operacao

| Trigger | Acao imediata | Dono do forum | Possivel desdobramento |
|---|---|---|---|
| 2 ou mais incidentes relevantes com mesma causa em 30 dias | abrir remediation estrutural obrigatoria | `TCT` | repriorizacao de backlog ou redesign de ownership |
| servico critico sem SLO observavel | bloquear classificacao de criticidade plena | `RMI` | acionar `CPO`, `RDE` ou dono do servico |
| restore critico nao testado no periodo esperado | abrir risco formal | `DDR` com `CAA` | suspender narrativa de prontidao |
| excecao vencida sem fechamento | escalacao obrigatoria ao dono do processo | `CAA` | review de governance e possible pause em change |
| jornada critica com time `business-hours` sustentando demanda fora de horario | review de cobertura e capacidade | `WOM` com `TCT` | reforco de escala, simplificacao ou reducao de promessa |
| backlog aging de fila critica fora do limite | review de throughput e triage | `SMO` | ajuste de fila, ownership ou capacidade |
| release relevante sem rollback validado | bloquear janela | `RDE` | escalar para `TCT` se houver pressao de data |
| containment de seguranca com impacto colateral recorrente | review de boundary e contract | `SEC` com `RMI` | endurecer approval, separar fila ou rever coverage |

## Gatilhos De Especializacao

| Trigger | Especializacao candidata | Acao correta antes da ativacao | Leitura critica |
|---|---|---|---|
| acesso sensivel com stale access, recertificacao falha e volume de JML crescendo | `iam-operations` | validar se o problema nao e so disciplina fraca dos donos atuais | se os donos nem cumprem o basico, criar time novo pode mascarar o problema |
| fila manual de fraude com perda ou falso positivo relevante | `fraud-ops` | separar fraude de secops e business systems no tracking | sem fila e perda real, ainda e narrativa |
| pipeline critico falhando e dataset sem owner | `dataops` | provar que nao e so problema de store ou backlog de engenharia | nomear `dataops` cedo demais nao cria owner por si so |
| onboarding/offboarding quebrando junto com IAM e people data | `hr-systems-ops` | provar acoplamento sistemico e nao caso isolado | se o problema e excecao rara, chapter basta |
| custo cloud sem owner, forecast ruim e conflito com performance | `finops` | provar que `CPO` com tagging basico nao resolve | custo sem governance basica ainda nao justifica dominio novo |

## Gatilhos De Terceira Camada

| Trigger | Candidato | Acao correta antes de discutir time | Leitura critica |
|---|---|---|---|
| transacao critica degradando com perda financeira e handoff recorrente quebrado | `payments-operations` | mapear jornada, perda, settlement e owner por etapa | sem jornada real isso e so nome forte |
| billing/ERP com excecoes recorrentes fora de `BSR` | `finance-systems-ops` | provar que CRM e business systems generico nao sustentam mais o fluxo | talvez baste split interno e nao time novo |
| break queue recorrente com aging e impacto de fechamento | `reconciliation-ops` | provar backlog, dono difuso e custo do break | reconciliacao pode ser sintoma, nao dominio |
| relatorio regulatorio com janela critica e reconciliacao manual recorrente | `regulatory-reporting-ops` | separar controle da operacao de producao do relatorio | sem janela real, a celula vira burocracia |

## Gatilhos De Coordinacao

| Trigger | Acao | Dono | O que isso testa |
|---|---|---|---|
| contrato de handoff quebrado 2 vezes no mes | review de contract e owner | forum correspondente | se o payload minimo esta suficiente |
| mesmo tema reaparecendo em 3 ritos | consolidar ownership e reduzir dispersao | `TCT` | se a governanca esta fragmentada |
| owner tecnico definido, mas owner da jornada nao | abrir review de journey coverage | `TCT` com `RMI` | se a operacao entende impacto de negocio |
| ack ou fechamento sem prova | classificar coordenacao como parcial | `SMO`, `RMI` ou dono do contract | se a coordenacao esta viva ou so declarada |

## Leitura Critica

- o modelo agora consegue dizer nao apenas o que observar, mas o que fazer com isso
- a maior fragilidade continua sendo calibrar esses thresholds com volumetria real
- por isso, os triggers aqui sao mais fortes como disciplina de decisao do que como SLO final

## Melhoria Sobre A Rodada Anterior

- antes havia sinais e readiness, mas ainda sem traducao clara para acao
- agora o modelo conecta degradacao a forum, dono e proximo passo
- isso aumenta muito a utilidade operacional da thread
