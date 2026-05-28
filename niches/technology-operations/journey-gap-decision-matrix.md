# Technology Operations - Journey Gap Decision Matrix

## Objetivo

Decidir o que fazer quando uma jornada critica fica mal coberta: reforcar um time atual, ativar especializacao existente ou criar uma celula de terceira camada. Este documento responde a pergunta "quando corrigir o desenho atual e quando admitir que falta um dominio novo".

Usar [journey-team-coverage-map.md](journey-team-coverage-map.md) para identificar a lacuna.
Usar [financial-vertical-candidates-review.md](financial-vertical-candidates-review.md) para os candidatos da terceira camada.
Usar [specialization-activation-matrix.md](specialization-activation-matrix.md) para as especializacoes existentes.

## Regra De Decisao

1. primeiro perguntar se o problema e de ownership fraco no time atual
2. depois perguntar se uma especializacao existente resolve
3. so entao avaliar terceira camada
4. nunca criar celula nova para esconder falta de disciplina no desenho atual

## Matriz

| Lacuna observada | Primeira hipotese correta | Segunda hipotese | Terceira camada so se... | Erro comum |
|---|---|---|---|---|
| incidente tecnico com perda financeira | reforcar `RMI` com jornada e handoff financeiros | ativar `fraud-ops` ou `finops` conforme a dor | houver operacao de transacao ou settlement que vive quebrando o handoff | criar `payments-operations` sem jornada real definida |
| CRM confiavel, mas billing e cobranca quebrando | ampliar `BSR` ou separar subdominio financeiro | revisar `DOP` e `CAA` se o gap for dado ou controle | existir billing/ERP com dono difuso e excecoes recorrentes | chamar qualquer caos financeiro de `finance systems` |
| relatorio regulatorio com prova bonita e numero ruim | reforcar `CAA` com `DOP` e dono da fonte | ativar `dataops` ou `iam-operations` conforme raiz | houver operacao recorrente de fechamento e entrega regulatoria | criar `regulatory-reporting-ops` para maquiar ausencia de processo |
| breaks financeiros recorrentes | reforcar ownership entre `DDR`, `BSR`, `CAA` | ativar `dataops` se o problema for lineage/quality | houver fila de reconciliacao com aging e impacto de fechamento | criar `reconciliation-ops` sem processo de fechamento claro |

## Estados Recomendados Hoje

| Candidato | Estado recomendado hoje | Racional |
|---|---|---|
| `payments-operations` | `R0` | a lacuna existe, mas ainda sem empresa de pagamento real ou jornada transacional confirmada |
| `reconciliation-ops` | `R0` | sem fila de break, sem fechamento observado e sem ERP real informado |
| `finance-systems-ops` | `R0` | existe vacuo entre CRM e billing/ERP, mas ainda sem stack ou excecao concreta |
| `regulatory-reporting-ops` | `R0` | a lacuna foi exposta, mas ainda sem janela ou obrigacao regulatoria especifica |

## Perguntas Criticas

- estamos diante de um problema de jornada ou de um time tentando empurrar sua parte?
- a nova celula reduziria handoff ou so acrescentaria mais uma aprovacao?
- a ausencia de stack real ja nao deveria nos impedir de falar em ativacao?
- estamos nomeando um dominio real ou romantizando uma lacuna?

## Melhoria Sobre A Rodada Anterior

- antes havia candidatos verticais, mas faltava uma regra para dizer "ainda nao"
- agora a thread consegue apontar vacuo, desenhar candidato e ao mesmo tempo segurar a ativacao com disciplina
