# Technology Operations - Recurring Review Packet

## Objetivo

Padronizar cada rodada desta thread em um pacote unico de comparacao, decisao e disciplina de notificacao. Este documento responde a pergunta "como esta automacao prova que melhorou de verdade e quando vale interromper o usuario com um update".

Usar [continuous-review-canvas.md](continuous-review-canvas.md) para a leitura por time.
Usar [baseline-team-review.md](baseline-team-review.md) para a linha de base.
Usar [team-maturity-scorecard.md](team-maturity-scorecard.md) para maturidade comparavel.
Usar [pilot-steering-board.md](pilot-steering-board.md) para decisoes liberadas, proibidas e focos atuais.
Usar [evidence-debt-register.md](evidence-debt-register.md) para bloqueios.
Usar [maturity-regression-rules.md](maturity-regression-rules.md) e [evidence-freshness-matrix.md](evidence-freshness-matrix.md) para regressao.

## Regra Central

- rodada boa nao e a que escreve mais; e a que destrava uma decisao, rebaixa uma ilusao ou reduz uma ambiguidade
- se a rodada nao muda steering, evidencia, bloqueio ou ownership, ela provavelmente nao merece `NOTIFY`
- a exigencia de melhorar `50%` por entrega deve ser tratada como ganho material por eixo, nao como inflacao de texto

## Estrutura Obrigatoria Da Rodada

Cada rodada deve conseguir preencher estes blocos.

### 1. Tese Da Rodada

- qual lacuna principal esta sendo atacada
- por que ela importa agora
- qual decisao pode mudar se a lacuna for tratada

### 2. Delta Desde A Rodada Anterior

| Eixo | Estado anterior | Estado atual | Tipo de ganho | Evidencia |
|---|---|---|---|---|
| ownership | o que estava difuso | o que ficou mais claro | clarificacao ou sem ganho | `E1`, `E2` ou `E3` |
| handoff | o que era generico | o que virou contrato, trigger ou check | operacionalizacao ou sem ganho | `E1`, `E2` ou `E3` |
| cobertura | o que era aspiracional | o que ficou mais defensavel ou foi rebaixado | calibracao ou regressao honesta | `E1`, `E2` ou `E3` |
| especializacao | o que parecia candidato | o que ficou freado ou mais plausivel | disciplina de ativacao ou sem ganho | `E1`, `E2` ou `E3` |
| capacidade | o que era discurso de squad | o que virou regra de topologia ou intervencao | maturacao ou sem ganho | `E1`, `E2` ou `E3` |

### 3. Mudancas Por Time

Usar apenas para campos que realmente mudaram.

| Time | Campo alterado | Antes | Agora | Classe | Leitura critica |
|---|---|---|---|---|---|
| `RMI` | exemplo | estado anterior | estado novo | `E2` | por que isso importa |

Se nao houver mudanca por time com base defensavel, registrar explicitamente:

- `nenhuma mudanca estrutural por time sustentada nesta rodada`

### 4. Decisoes

Separar o que a rodada liberou do que ela precisou proibir.

| Tipo | Decisao | Por que agora | O que ainda faltaria para mudar isso |
|---|---|---|---|
| liberada | exemplo | a rodada destravou algo | condicao para subir mais |
| proibida | exemplo | a rodada provou que seria cedo demais | condicao minima para reconsiderar |

### 5. Regressao E Risco De Teatro

| Item | Sinal de regressao ou teatro | Acao correta |
|---|---|---|
| `24/7` | cobertura mais declarada do que provada | rebaixar claim e pedir jornada |
| especializacao | nome forte sem fila ou perda | voltar para `R1` |
| staffing | pressao por headcount sem carga | congelar numerologia |
| controle | evidencia sem owner de processo | rebaixar maturidade de controle |

### 6. Board De Bloqueios Atualizado

Listar apenas os 3 a 5 bloqueios que ainda travam mais decisoes. Se o bloqueio nao muda a fila de decisoes, ele nao deve ficar no topo por inercia.

### 7. Proxima Melhoria Executavel

- uma mudanca concreta de estrutura, handoff, governanca, evidencia ou regra de decisao
- deve ser pequena o suficiente para caber na proxima rodada
- deve dizer o que ficara mais dificil de fingir depois dela

## Teste De Ganho Material

Uma rodada so pode alegar melhoria forte se atingir pelo menos 3 dos criterios abaixo:

1. reduziu uma ambiguidade que travava uma decisao do steering board
2. promoveu uma conclusao de `E3` para `E2` ou rebaixou uma conclusao fraca de forma honesta
3. deixou um anti-pattern mais dificil de sobreviver no modelo
4. conectou um time ou dominio a um bloqueio mais especifico
5. transformou uma recomendacao vaga em regra operacional reutilizavel
6. melhorou a disciplina de `NOTIFY` versus `DONT_NOTIFY`

Se nao atingir 3 criterios, a rodada ainda pode ser util, mas nao deve ser vendida como salto de `50%`.

## Regra De Notificacao

### Usar `NOTIFY` somente quando houver pelo menos um destes fatos

- nova decisao relevante liberada
- regressao importante detectada
- bloqueio principal repriorizado
- novo protocolo, gate ou regra que mude a forma de ler as proximas rodadas
- descoberta de que uma linha forte do modelo estava adiantada demais

### Usar `DONT_NOTIFY` quando

- a rodada so reescreveu o que ja existia
- houve expandir de texto sem alterar steering, bloqueio, evidencia ou regressao
- a mudanca foi apenas organizacional e nao muda a leitura do piloto

## Perguntas Criticas Obrigatorias

- esta rodada destravou decisao ou so melhorou a estetica do modelo?
- o maior ganho foi de verdade operacional ou de conforto narrativo?
- algum dominio continua parecendo maduro demais para a evidencia que tem?
- se esta rodada sumisse, o piloto perderia alguma capacidade real de decisao?

## Melhoria Sobre A Rodada Anterior

- antes a thread tinha canvas, baseline, scorecard e steering
- agora ela tambem tem um protocolo de rodada que mede delta, regressao e disciplina de notificacao
- isso reduz o risco de a automacao confundir frequencia com progresso
