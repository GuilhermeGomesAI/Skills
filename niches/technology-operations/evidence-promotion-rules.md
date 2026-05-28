# Technology Operations - Evidence Promotion Rules

## Objetivo

Definir quando uma observacao sobe de hipotese para conclusao sustentada. Este documento responde a pergunta "o que precisa acontecer para um item sair de `E3`, um time subir de maturidade ou uma especializacao sair de readiness".

Usar [continuous-review-canvas.md](continuous-review-canvas.md) para a classificacao `E1/E2/E3`.
Usar [company-onboarding-evidence-pack.md](company-onboarding-evidence-pack.md) para a coleta dos artefatos.
Usar [team-maturity-scorecard.md](team-maturity-scorecard.md) para maturidade por time.
Usar [specialization-activation-matrix.md](specialization-activation-matrix.md) para estados `R0-R4`.

## Regras Gerais

1. `E3` nao sobe so porque a hipotese parece sofisticada
2. um artefato isolado nao basta quando a mudanca implica time novo, cobertura nova ou promessa `24x7`
3. conclusao forte exige pelo menos duas fontes coerentes quando o risco de erro estrutural e alto
4. ausencia de evidência e um dado; nao preencher o vazio por analogia

## Promocao De Evidencia

| De | Para | Requisito minimo | Exemplo |
|---|---|---|---|
| `E3` | `E2` | derivacao consistente de artefatos ja construidos nesta thread | candidatos financeiros surgirem do mapa de jornada |
| `E3` | `E1` | fato vindo explicitamente da empresa-alvo ou do usuario sobre a empresa | jornada critica, stack, incidente, backlog, owner atual |
| `E2` | `E1` | confirmacao por artefato real de empresa quando o item impacta desenho operativo | provar que billing e ERP realmente existem como dominio proprio |

## Promocao De Maturidade Por Time

| Nivel atual | Sobe para | Condicao minima |
|---|---|---|
| `0` | `1` | papel e responsabilidade descritos com regra operacional minima |
| `1` | `2` | ownership, handoff, cobertura e evidência desenhados de forma coerente |
| `2` | `3` | pelo menos 1 jornada real, 1 sistema real com owner e 1 caso recente provando o desenho |

## Promocao De Coordenacao

| Nivel atual | Sobe para | Condicao minima |
|---|---|---|
| `1` | `2` | contrato documentado com payload, ack e fechamento definidos |
| `2` | `3` | ao menos 2 ocorrencias reais mostrando uso, medicao e correcao por breach |

## Promocao De Especializacao

| Estado | Sobe para | Condicao minima |
|---|---|---|
| `R0` | `R1` | lacuna consistente e papel desenhado com fronteira razoavel |
| `R1` | `R2` | ao menos 1 jornada real com dor recorrente e 1 owner temporario claro |
| `R2` | `R3` | fila ou volume recorrente, impacto real e incapacidade clara do time atual de absorver com disciplina |
| `R3` | `R4` | owner dedicado, fila/KPI, cobertura definida e ritos operacionais ativos |

## Promocao De Candidatos De Terceira Camada

| Candidato | Para sair de `R0` | Para chegar a `R1` de forma defensavel |
|---|---|---|
| `payments-operations` | jornada de pagamento real com perda ou handoff recorrente quebrado | stack de pagamento, owner por etapa e historico de incidente ou excecao |
| `reconciliation-ops` | fila de break recorrente | impacto de fechamento, aging, dono difuso e processo atual insuficiente |
| `finance-systems-ops` | billing/ERP recorrendo a bypass, excecao ou ownership difuso | stack financeira clara, backlog recorrente e limite explicito de `BSR` |
| `regulatory-reporting-ops` | janela regulatoria critica com reconciliacao manual ou retrabalho recorrente | relatorios obrigatorios, atraso/divergencia recente e separacao clara entre controle e producao |

## O Que Nao Promove Evidencia

- workshop conceitual sem dados de empresa
- opiniao forte de lider sem artefato minimo
- analogia com outra empresa
- problema grave, mas unico, sem repeticao nem impacto demonstrado
- documento bonito produzido pela propria thread sem confirmacao externa

## Perguntas Criticas

- esta promocao muda o desenho ou so aumenta nossa confianca subjetiva?
- estamos subindo um estado porque temos dor real ou porque queremos legitimar um time novo?
- existe prova suficiente para dizer que o time atual nao consegue absorver o dominio com disciplina?
- se essa evidência cair amanha, qual conclusao precisara voltar um passo?

## Leitura Critica

- a thread agora tem uma regra clara para sair de plausibilidade e entrar em conclusao
- isso reduz o risco de maturidade inflada e ativacao prematura
- o principal limite continua sendo a disponibilidade de evidência real, nao de modelos melhores

## Melhoria Sobre A Rodada Anterior

- antes a thread sabia o que faltava coletar, mas nao tinha regra explicita de promocao
- agora existe criterio para subir evidência, maturidade, coordenacao e especializacao
- isso deixa o modelo mais disciplinado e menos vulneravel a entusiasmo estrutural
