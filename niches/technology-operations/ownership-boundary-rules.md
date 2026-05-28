# Technology Operations - Ownership Boundary Rules

## Objetivo

Evitar que o modelo fique sofisticado no papel e confuso na pratica. Este documento responde a pergunta "onde uma responsabilidade termina e a outra comeca".

Usar [team-activity-map.md](team-activity-map.md) para o desenho base.
Usar [specialized-team-review.md](specialized-team-review.md) para as especializacoes.
Usar [process-raci-matrix.md](process-raci-matrix.md) para os processos criticos.

## Regras Gerais

1. dono de plataforma nao vira dono automatico do processo de negocio
2. dono de controle nao executa o processo que ele audita
3. time que recebe a dor nao necessariamente deve absorver a causa
4. especializacao nova so vale se reduzir conflito de ownership, nao se redistribuir confusao

## Fronteiras Criticas

### `CPO` vs `FNO`

| Tema | Dono principal | Consulta obrigatoria | Erro comum |
|---|---|---|---|
| configuracao e run da cloud | `CPO` | `RMI`, `SEC` | achar que custo manda na arquitetura sozinho |
| alocacao, forecast e anomalia de custo | `FNO` | `CPO`, `TCT`, `BSR` | tratar custo como planilha do financeiro |
| corte ou resizing de ambiente critico | `CPO` | `FNO`, `RMI` | reduzir custo estourando resiliencia |

### `SEC` vs `IAM`

| Tema | Dono principal | Consulta obrigatoria | Erro comum |
|---|---|---|---|
| deteccao e containment de incidente | `SEC` | `RMI`, `IAM` | IAM virar SOC paralelo |
| ciclo de vida de acesso | `IAM` | `SEC`, `CAA`, donos de sistema | secops aprovar acesso no varejo |
| segregacao de funcao e stale access | `IAM` | `CAA`, `SEC` | deixar auditoria descobrir o problema primeiro |

### `DDR` vs `DOP`

| Tema | Dono principal | Consulta obrigatoria | Erro comum |
|---|---|---|---|
| restore, schema e store transacional | `DDR` | `RMI`, `CPO` | chamar qualquer problema de dado de database issue |
| pipeline, qualidade e lineage de dataset | `DOP` | `DDR`, `BSR`, `CAA` | pipeline verde mascarando dado ruim |
| incidente de dado com impacto operacional | `DOP` | `DDR`, `RMI` | discutir tecnologia sem dono do dataset |

### `BSR` vs `HRO`

| Tema | Dono principal | Consulta obrigatoria | Erro comum |
|---|---|---|---|
| CRM e fluxo comercial | `BSR` | `CAA`, `SEC` | business systems virando saco de tudo que e SaaS |
| HRIS, folha e workflow de people ops | `HRO` | `IAM`, `CAA`, `SEC` | tratar RH como backoffice sem risco operacional |
| onboarding/offboarding sistemico | `HRO` | `IAM`, `BSR` | RH e IAM cada um achando que o outro fecha o ciclo |

### `SEC` vs `FRO`

| Tema | Dono principal | Consulta obrigatoria | Erro comum |
|---|---|---|---|
| ataque, credencial comprometida, exposicao tecnica | `SEC` | `RMI`, `IAM` | chamar todo desvio de comportamento de fraude |
| analise de caso de fraude e friccao de usuario | `FRO` | `SEC`, `BSR`, `CAA` | fraude ficar escondida em fila de seguranca |
| bloqueio preventivo com impacto de receita | `FRO` | `SEC`, `BSR` | conter risco financeiro sem medir dano comercial |

## Quando Nao Ativar Especializacao

| Especializacao | Nao ativar quando |
|---|---|
| `finops` | o problema principal e caos de tagging basico e nenhum owner de cloud ainda existe |
| `iam-operations` | o volume e baixo e o maior problema e falta de disciplina dos donos de sistema |
| `dataops` | ainda nao ha pipeline critico nem consumidor relevante fora do time tecnico |
| `fraud-ops` | nao ha fila manual, perda material nem decisao humana recorrente |
| `hr-systems-ops` | RH opera com poucos sistemas e sem acoplamento critico com IAM ou folha |

## Perguntas Criticas

- a nova especializacao reduz conflito ou so cria mais uma fila?
- existe dono temporario claro enquanto a especializacao nao ativa?
- a fronteira esta definida por processo, por sistema ou por dor politica?
- alguem esta tentando empurrar responsabilidade para o time "mais tecnico" da sala?

## Melhoria Sobre A Rodada Anterior

- antes havia gatilho de ativacao, mas ainda faltava regra para evitar sobreposicao
- agora as fronteiras principais ficaram explicitas, inclusive quando NAO ativar
- isso melhora a qualidade do desenho e reduz o risco de organograma inchado com ownership fraco
