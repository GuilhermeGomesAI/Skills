# Technology Operations - Continuous Review Canvas

## Objetivo

Transformar cada rodada desta thread em revisao acumulativa, comparavel e auditavel. Este documento responde a pergunta "como revisar cada time sem repetir texto generico e sem fingir evidencia que a thread nao trouxe".

Usar [team-activity-map.md](team-activity-map.md) para o desenho dos times.
Usar [process-raci-matrix.md](process-raci-matrix.md) para ownership por processo.
Usar [24x7-severity-blueprint.md](24x7-severity-blueprint.md) para cobertura e severidade.
Usar [company-calibration-checklist.md](company-calibration-checklist.md) quando o objetivo for sair do modelo horizontal e calibrar para uma empresa real.
Usar [baseline-team-review.md](baseline-team-review.md) para a aplicacao inicial deste canvas.
Usar [team-maturity-scorecard.md](team-maturity-scorecard.md) para mostrar se a rodada aumentou maturidade de fato.

## Regra De Evidencia

Cada afirmacao deve ser marcada em uma destas classes:

- `E1`: evidencia explicita da thread
- `E2`: conclusao derivada de artefato criado nesta thread
- `E3`: inferencia util, mas ainda nao comprovada por dado de empresa

Nunca tratar `E3` como se fosse `E1`.

## O Que A Thread Ja Sustenta Como Evidencia

### `E1` confirmado pelo usuario

- o objetivo e atender empresas de `financeiro`, `RH`, `fintech` e `auditoria`
- os papéis humanos reais exigidos incluem `COPS`, `DevOps`, `SRE`, `seguranca`, `banco de dados` e `Salesforce`
- a operacao desejada precisa ser `24/7`
- a resposta nao pode ser simplista
- cada rodada precisa buscar melhoria material e trazer evidencias

### `E2` consolidado nos artefatos desta thread

- existe camada horizontal de times
- existe camada de especializacao por dominio
- existe matriz `RACI` por processo
- existe blueprint de severidade e cobertura
- existe sequencia de implantacao por fase

### `E3` que ainda nao pode virar verdade operacional

- atividades em andamento de uma empresa especifica
- bloqueios reais por time em uma empresa especifica
- topologia final de squads e on-call
- stack real de sistemas, SaaS e bancos
- volumes, SLAs e thresholds definitivos

## Canvas Por Time

Cada rodada deve revisar cada time usando este quadro.

| Campo | O que preencher | Regra |
|---|---|---|
| Time | nome da celula ou especializacao | usar nomenclatura padrao desta thread |
| Missao | porque o time existe | manter estavel ate haver evidencias novas |
| Responsabilidades | o que o time responde operacionalmente | citar processos ou atividades |
| Atividades recorrentes | rotina operacional repetitiva | explicitar cadencia |
| Atividades em andamento | o que esta sendo tratado agora | so preencher com `E1` ou `E2`; se nao houver, marcar `nao evidenciado` |
| Entregas | saidas esperadas ou produzidas | separar saida de atividade de artefato de prova |
| Dependencias | times, processos e superficies necessarios | explicitar handoff |
| Sistemas envolvidos | cloud, CRM, IAM, ITSM, banco, observabilidade etc | se nao houver stack real, marcar superficie generica |
| Riscos | falhas tipicas se o time for fraco | ligar a impacto de negocio |
| Bloqueios | o que impede melhoria ou execucao | nao inventar; se faltar dado, marcar bloqueio de informacao |
| Cadencia operacional | diaria, semanal, mensal, por evento | alinhar com criticidade |
| Lacunas de cobertura | onde o horario e a capacidade nao batem com a demanda | confrontar com blueprint `24x7` |
| Pendencias de informacao | o que falta para sair de modelo generico | ligar ao checklist de calibracao |
| Mudancas desde a ultima rodada | o que foi aprofundado, corrigido ou desafiado | registrar ganho real |
| Pergunta critica | a pergunta que desafia a premissa mais fragil | sempre incluir |
| Proxima melhoria | mudanca concreta de estrutura, ownership ou operacao | precisa ser executavel |

## Rubrica De Qualidade Por Rodada

Uma rodada so melhora de verdade quando sobe em pelo menos 3 dos criterios abaixo:

1. mais ownership explicito
2. mais ligacao entre risco e processo
3. mais clareza de handoff
4. mais honestidade sobre o que ainda nao esta evidenciado
5. mais capacidade de comparacao com a rodada anterior
6. menos linguagem generica e mais regra operacional

## Perguntas Criticas Obrigatorias

- Este time existe porque o negocio precisa ou porque o organograma gosta do nome?
- Existe demanda operacional suficiente para justificar esta celula como time proprio?
- O horario prometido bate com o volume, a severidade e a capacidade real?
- O risco principal do time e tecnico, regulatorio, financeiro ou de desenho organizacional?
- O que este time esta assumindo que outro time faria?

## Anti-patterns

- preencher `atividades em andamento` sem evidencia de empresa real
- confundir sistema envolvido com dono do processo
- declarar bloqueio tecnico quando o bloqueio real e de governance ou informacao
- chamar melhoria de profundidade quando so houve mais texto
- usar `24/7` como adjetivo e nao como compromisso operacional

## Melhoria Sobre A Rodada Anterior

- antes havia um modelo operacional forte, mas ainda faltava um protocolo para cada rodada
- agora existe uma estrutura para comparar progresso, registrar lacunas e separar evidencia de inferencia
- isso reduz o risco de a automacao virar producao de descricao em vez de revisao operacional
