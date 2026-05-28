# Technology Operations - Specialization Activation Matrix

## Objetivo

Separar readiness de especializacao de ativacao real. Este documento responde a pergunta "quando uma especializacao deixa de ser capacidade embutida e vira time, celula ou fila propria".

Usar [sector-specialization-map.md](sector-specialization-map.md) para o desenho de cada especializacao.
Usar [team-maturity-scorecard.md](team-maturity-scorecard.md) para ver a maturidade atual.
Usar [sector-discovery-questionnaire.md](sector-discovery-questionnaire.md) para coletar as evidencias que destravam ativacao.

## Escala De Estado

- `R0`: ainda so hipotese; sem gatilho real
- `R1`: readiness de desenho; faz sentido conceitualmente
- `R2`: gatilhos apareceram, mas ainda cabe como chapter ou fila embutida
- `R3`: ativacao recomendada como celula propria
- `R4`: ativada e exigindo cobertura, KPI e owner dedicados

## Matriz

| Especializacao | Estado atual da thread | Dono temporario enquanto nao ativa | Gatilhos minimos de ativacao | Evidencia minima exigida | Primeiro formato recomendado | Risco de ativar cedo | Risco de ativar tarde |
|---|---|---|---|---|---|---|---|
| `finops` | `R1` | `CPO` com `TCT` | custo material, forecast ruim, conflito entre custo e resiliencia, gasto sem owner | 3 contas ou servicos criticos sem alocacao clara, 1 anomalia relevante, 1 conflito real custo x performance | chapter em `CPO` antes de time proprio | criar time financeiro sem alavanca operacional | margem vazando sem dono e corte burro em confiabilidade |
| `iam-operations` | `R1` | `SEC` com `CAA` | recertificacao pesada, privilegio sensivel, alto volume de JML, auditoria forte | 1 ciclo de acesso critico mal controlado, 1 evidência de stale access ou excecao vencida, 1 jornada sensivel sem segregacao clara | fila dedicada ou chapter | burocratizar acesso sem melhorar controle | identidade continuar pulverizada e virar risco recorrente |
| `dataops` | `R1` | `DDR` com `Platform` | pipelines criticos, multiplos consumidores, qualidade de dado virando incidente | 1 pipeline critico recorrente, 1 dataset sem owner, 1 falha de dado com impacto operacional | fila dedicada em engenharia de dados | separar cedo demais sem volume | dado seguir sem SLA, lineage e recovery claro |
| `fraud-ops` | `R1` | `SEC` com `BSR` | perda financeira, fila manual constante, falso positivo alto, pressao regulatoria | 1 tipologia de fraude recorrente, 1 fila manual de casos, 1 impacto de perda ou friccao relevante | celula propria ou war-room permanente por dominio | criar ilha de fraude sem ligacao ao negocio | secops absorver fraude mal e normalizar perda |
| `hr-systems-ops` | `R1` | `BSR` com `IAM` | falhas recorrentes em onboarding/offboarding, folha ou people data, multiplos sistemas RH | 1 quebra real de fluxo RH-IAM, 1 excecao de folha/processo, 1 sistema sem owner operacional claro | chapter em business systems | inflar backoffice sem necessidade | erro de people ops seguir invisivel e sensivel |

## Regras De Ativacao

1. nenhuma especializacao deve sair de `R1` para `R3` sem evidencia real de empresa
2. `R2` existe para impedir a falsa escolha entre "nao fazer nada" e "criar time novo"
3. ativar cedo demais e tao ruim quanto ativar tarde demais
4. time ativado sem KPI, owner e handoff claros continua sendo readiness com nome bonito

## Perguntas Criticas

- estamos querendo ativar especializacao porque ha dor real ou porque a empresa quer parecer madura?
- o problema e falta de dominio ou falta de disciplina no time dono atual?
- existe volume suficiente para fila propria ou ainda cabe como chapter?
- a ativacao reduz risco ou so redistribui a confusao?

## Leitura Critica Da Thread

- todas as especializacoes desta thread estao hoje em `R1`
- `fraud-ops` e `iam-operations` tem os gatilhos mais fortes no desenho atual
- `finops`, `dataops` e `hr-systems-ops` estao bem desenhados, mas ainda altamente dependentes de volume e stack reais
- isso e coerente com a evidência da thread: o usuario pediu ambicao setorial e profundidade, mas nao forneceu uma empresa especifica para ativacao

## Melhoria Sobre A Rodada Anterior

- antes as especializacoes estavam bem explicadas, mas ainda misturadas entre readiness e ativacao
- agora ficou explicito o estado atual, o dono temporario e a evidencia minima para sair do desenho e virar estrutura real
