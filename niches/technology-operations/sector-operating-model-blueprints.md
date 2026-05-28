# Technology Operations - Sector Operating Model Blueprints

## Objetivo

Traduzir o modelo em arquiteturas organizacionais por tipo de empresa. Este documento responde a pergunta "como esses times se combinam de forma defensavel em cada setor sem cair em organograma genérico".

Usar [topology-decision-grid.md](topology-decision-grid.md) para o formato de cada dominio.
Usar [journey-team-coverage-map.md](journey-team-coverage-map.md) para as jornadas que puxam o desenho.
Usar [specialization-activation-matrix.md](specialization-activation-matrix.md) e [financial-vertical-candidates-review.md](financial-vertical-candidates-review.md) para ativar ou segurar dominios.
Usar [pilot-readiness-gate.md](pilot-readiness-gate.md) quando houver empresa real.

## Regra De Leitura

- cada blueprint define um modelo-alvo plausivel, nao uma verdade universal
- sem empresa real, o objetivo aqui e reduzir erro de desenho, nao prometer formato final
- blueprint bom organiza por jornada e risco, nao por moda de mercado

## 1. Fintech Orientada A Transacao

### Jornadas que mandam no desenho

- transacao critica
- autenticacao e identidade sensivel
- antifraude e friccao
- billing, settlement e reconciliacao

### Nucleo minimo obrigatorio

| Camada | Estrutura recomendada | Observacao |
|---|---|---|
| comando operacional | `RMI` + `SMO` + `TCT` | `24x7` quase sempre puxa o desenho (`E1`, `E2`) |
| base de plataforma | `CPO` como produto interno | guardrails e recovery precisam ser centrais |
| seguranca | `SEC` com forte interface operacional | nao pode ser so compliance |
| dados e stores | `DDR` | restore e consistencia importam cedo |
| business systems | `BSR` | CRM sozinho nao basta, mas a jornada comercial existe |
| controle | `CAA` | prova e segregacao pesam cedo |

### O que tende a ativar primeiro

| Dominio | Estado inicial mais defensavel | Gatilho de subida |
|---|---|---|
| `fraud-ops` | `R1` ou `R2` | fila manual, perda, falso positivo, decisao humana recorrente |
| `iam-operations` | `R1` | acesso sensivel, recertificacao, JML e auditoria |
| `finops` | `R1` | custo cloud sensivel a margem e conflito com performance |
| `dataops` | `R1` | pipeline e datasets virando jornada critica |
| `payments-operations` | `R0` | so depois de jornada transacional comprovada com handoff quebrado |

### Topologia preferida

| Dominio | Forma recomendada |
|---|---|
| `RMI` | `24x7-command-cell` |
| `CPO` | `platform-as-product` |
| `SEC` | `dual-operating-model` |
| `BSR` | `dual-operating-model` |
| `FRO` | comecar como fila ou celula focada se houver perda real |

### Erros classicos

- chamar qualquer problema de pagamento de incidente tecnico
- secops absorver fraude por falta de dominio proprio
- billing, reconciliacao e ERP ficarem invisiveis sob `BSR`
- declarar `24x7` sem separar jornada de transacao de barulho de suporte

## 2. Financeiro Tradicional Control-Heavy

### Jornadas que mandam no desenho

- relatorio regulatorio
- fechamento e reconciliacao
- identidade e segregacao de funcao
- mudanca com trilha formal

### Nucleo minimo obrigatorio

| Camada | Estrutura recomendada | Observacao |
|---|---|---|
| comando operacional | `TCT`, `SMO`, `RMI` | menos volume que fintech, mais peso em formalidade |
| seguranca e acesso | `SEC` + `IAM` potencialmente cedo | identidade pesa mais cedo que fraude |
| controles | `CAA` forte | nao pode ser time decorativo |
| business systems | `BSR` com chance de split financeiro cedo | CRM costuma ser menor que ERP/billing |
| dados | `DDR` e possivel `DOP` | reconciliacao e fonte de numero importam |

### O que tende a ativar primeiro

| Dominio | Estado inicial mais defensavel | Gatilho de subida |
|---|---|---|
| `iam-operations` | `R1` com tendencia a `R2` | segregacao, privilegio e recertificacao reais |
| `finance-systems-ops` | `R0` ou `R1` | ERP, billing e order-to-cash com owner difuso |
| `regulatory-reporting-ops` | `R0` ou `R1` | janela regulatoria e reconciliacao operacional recorrente |
| `dataops` | `R1` | qualidade, lineage e reporting sustentados por pipeline |

### Topologia preferida

| Dominio | Forma recomendada |
|---|---|
| `CAA` | central forte com evidência distribuida |
| `IAM` | fila dedicada ou chapter cedo |
| `BSR` | central com split por jornada se ERP e billing pesarem |
| `SMO` | centralizado com disciplina forte de fila e change |

### Erros classicos

- confundir controle forte com operacao forte
- manter ERP, billing e reconciliacao sob backlog comercial genérico
- tratar acesso privilegiado como item administrativo
- aceitar relatorio regulatorio como problema so de compliance

## 3. RH / People-Heavy

### Jornadas que mandam no desenho

- onboarding e offboarding
- folha e beneficios
- people data sensivel
- integracao RH x IAM x sistemas internos

### Nucleo minimo obrigatorio

| Camada | Estrutura recomendada | Observacao |
|---|---|---|
| business systems | `BSR` com forte interface people ops | aqui business systems vira backoffice critico |
| acesso e identidade | `SEC` + `IAM` | ciclo de acesso pesa tanto quanto tecnologia |
| controle | `CAA` | privacidade e trilha importam |
| capacidade e modelo | `WOM` | a organizacao muda e pressiona esse dominio com frequencia |

### O que tende a ativar primeiro

| Dominio | Estado inicial mais defensavel | Gatilho de subida |
|---|---|---|
| `hr-systems-ops` | `R1` | HRIS, folha e onboarding/offboarding com acoplamento forte |
| `iam-operations` | `R1` | quando o ciclo de acesso pesa mais que o esperado |

### Topologia preferida

| Dominio | Forma recomendada |
|---|---|
| `BSR` | `dual-operating-model` |
| `HRO` | chapter ou subfila especializada antes de time proprio |
| `IAM` | chapter ou fila dedicada conforme volume |

### Erros classicos

- tratar RH como dominio administrativo sem risco operacional
- offboarding depender de tres times sem um owner de ponta a ponta
- people data espalhado fora do sistema oficial

## 4. Auditoria Intensiva e Ambientes De Forte Evidence Pressure

### Jornadas que mandam no desenho

- evidence refresh
- exception handling
- trilha de change e approval
- reconciliacao entre numero, fonte e prova

### Nucleo minimo obrigatorio

| Camada | Estrutura recomendada | Observacao |
|---|---|---|
| controles | `CAA` como centro nervoso | mas sem tomar execucao do processo |
| control tower | `TCT` | ownership e evidence chain precisam de fonte unica |
| release e change | `RDE` | change com trilha nativa |
| dados | `DOP` ou `DDR` conforme o caso | numero sem fonte vira problema estrutural |

### O que tende a ativar primeiro

| Dominio | Estado inicial mais defensavel | Gatilho de subida |
|---|---|---|
| `iam-operations` | `R1` | trilha, recertificacao e segregacao reais |
| `regulatory-reporting-ops` | `R0` ou `R1` | quando o reporte vira jornada propria |
| `dataops` | `R1` | quando a qualidade e lineage passam a sustentar evidencia critica |

### Topologia preferida

| Dominio | Forma recomendada |
|---|---|
| `CAA` | central forte |
| `RDE` | chapter federado com governance central |
| `DOP` | fila dedicada ou central de dados conforme peso do reporting |

### Erros classicos

- acreditar que evidence pack substitui disciplina operacional
- deixar exception log eterno
- misturar operacao de relatorio com simples challenge de controle

## Grid De Escolha Rapida

| Se o setor parece mais... | Comecar com... | Segurar por enquanto... |
|---|---|---|
| fintech transacional | `RMI`, `SEC`, `CPO`, `DDR`, `CAA`, `BSR`, `FRO` potencial | terceira camada de pagamento sem jornada real |
| financeiro control-heavy | `CAA`, `IAM`, `SMO`, `BSR`, `DDR`, `TCT` | antifraude se nao houver perda ou fila |
| RH heavy | `BSR`, `IAM`, `CAA`, `WOM` | especializacao financeira irrelevante |
| auditoria intensiva | `CAA`, `TCT`, `RDE`, `DOP`/`DDR` | time novo de reporte sem janela real |

## Leitura Critica

- este documento responde melhor ao "qual empresa precisa de quais times e em que formato"
- a maior honestidade e esta: blueprint setorial nao substitui intake real
- mesmo assim, o erro de desenho cai bastante quando a empresa para de usar um modelo unico para setores radicalmente diferentes

## Melhoria Sobre A Rodada Anterior

- antes a thread dizia como desenhar dominios, mas ainda nao como combiná-los por tipo de empresa
- agora existe um operating model de referencia por setor
