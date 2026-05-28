# Technology Operations - Maturity Regression Rules

## Objetivo

Definir quando o modelo deve perder confiança, maturidade ou estado de ativação. Este documento responde a pergunta "o que faz um time, especialização, contrato ou operating model regredir".

Usar [evidence-promotion-rules.md](evidence-promotion-rules.md) para promoção.
Usar [evidence-freshness-matrix.md](evidence-freshness-matrix.md) para evidência envelhecida.
Usar [coordination-readiness-checks.md](coordination-readiness-checks.md) para coordenação.
Usar [operating-model-acceptance-gates.md](operating-model-acceptance-gates.md) para aceitação do modelo.

## Regra Central

1. maturidade não é acumulativa por default
2. estado sobe com prova e cai com contradição, apodrecimento ou perda de rito
3. regressão não é punição; é proteção contra confiança falsa

## Regressão De Evidência

| Situação | Regressão correta | Motivo |
|---|---|---|
| evidência de empresa envelheceu além da janela de referência | `E1 -> E3` até revalidação | fato antigo não sustenta desenho atual |
| artefato da thread não foi confirmado em empresa real, mas vinha sendo tratado como fato de campo | `E1 -> E2` ou `E3` | confusão entre modelo e realidade |
| duas fontes reais se contradizem sem owner que resolva | congelar promoção e marcar como `E3` | a verdade operacional está em disputa |

## Regressão De Maturidade Por Time

| Condição | Regressão correta |
|---|---|
| owner atual de sistemas críticos deixa de ser conhecido | `3 -> 2` ou `2 -> 1` conforme impacto |
| jornada crítica perde dono técnico ou de negócio | derrubar maturidade do time que sustentava a jornada |
| handoff recorrente quebra e continua sem correção | coordenação `3 -> 2` ou `2 -> 1` |
| rito existe no documento, mas deixa de produzir decisão e owner | maturidade operacional do domínio cai um nível |
| evidência essencial do domínio fica stale | time não pode continuar no topo de maturidade |

## Regressão De Coordenação

| Situação | Regressão correta |
|---|---|
| contrato existe, mas payload mínimo não é mais exigido | `2 -> 1` |
| ack e fechamento param de ser rastreáveis | `2 -> 1` ou `3 -> 2` |
| breach recorrente sem review ou correção | `3 -> 1` em caso grave |
| owner da jornada continua difuso em stress scenario real | coordenação não sobe e pode regredir |

## Regressão De Especialização

| Estado atual | Situação | Regressão correta |
|---|---|---|
| `R3` ou `R4` | fila some, volume cai e o time continua existindo por inércia | `R4 -> R3` ou `R3 -> R2` |
| `R2` | dor se mostra resolvível pelo time atual com ownership corrigido | `R2 -> R1` |
| `R1` | lacuna era só narrativa sem jornada real | `R1 -> R0` |
| qualquer estado | owner temporário desaparece e ninguém assume o domínio | cair um nível imediatamente |

## Regressão De Candidatos De Terceira Camada

| Candidato | Situação | Regressão correta |
|---|---|---|
| `payments-operations` | jornada transacional não se confirma ou o handoff some após correção em `RMI` | volta a `R0` |
| `finance-systems-ops` | billing/ERP se mostram absorvíveis por split interno de `BSR` | não promover ou regredir |
| `reconciliation-ops` | breaks desaparecem após correção de dado/processo | candidato perde força |
| `regulatory-reporting-ops` | janela regulatória não é recorrente ou continua sendo puro tema de controle | manter em `R0` |

## Regressão Dos Gates

| Gate | Cai quando... |
|---|---|
| `G1` | top sistemas ou jornadas deixam de ter owner claro |
| `G2` | backlog, cobertura ou incidentes recentes deixam de ser rastreáveis |
| `G3` | especialização perde prova de dor recorrente ou contrato/rito correspondente some |
| `A2` | stress scenarios deixam de passar com remediação clara |
| `A3` | owner técnico e owner de negócio deixam de estar separados e comprovados |
| `A4` | domínio ativado perde fila, KPI, rito ou prova de carga real |

## Perguntas Críticas

- estamos mantendo um estado alto porque a estrutura existe no organograma ou porque a operação continua provando esse estado?
- esse time ainda merece existir como domínio separado?
- qual evidência recente contradiz a confiança que estamos dizendo ter?
- estamos com medo de regredir o modelo porque isso expõe que a maturidade era frágil?

## Leitura Crítica

- este documento fecha uma lacuna importante: até aqui a thread sabia promover, mas não sabia recuar
- isso deixa o modelo mais crível porque maturidade agora pode ser perdida
- o principal limite continua sendo observar regressão em campo, não só simulá-la

## Melhoria Sobre A Rodada Anterior

- antes o modelo corria o risco de virar escada que só sobe
- agora ele admite drift, envelhecimento de prova e desativação de domínio
- isso aumenta bastante a qualidade crítica da thread
