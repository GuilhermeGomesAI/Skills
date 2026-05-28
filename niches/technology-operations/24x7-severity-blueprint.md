# Technology Operations - 24x7 Severity Blueprint

## Objetivo

Definir como a operacao reage em tempo real. Este documento responde a pergunta "quem precisa estar disponivel, em quanto tempo, em qual severidade e com qual autoridade".

Usar [process-raci-matrix.md](process-raci-matrix.md) para ownership por processo.
Usar [team-operating-matrix.md](team-operating-matrix.md) para entender as atividades base.

## Principios

- nao chamar tudo de P1 para compensar falta de criterio
- nao prometer `24x7-primary` para time que nao tem on-call, runbook nem autoridade
- separar severidade tecnica de barulho politico
- containment de seguranca com impacto operacional precisa de dupla visao: risco e disponibilidade
- incidente sem log de decisao vira teatro de urgencia

## Classes De Severidade

| Severidade | Definicao | Exemplo | Meta inicial de resposta | Comando |
|---|---|---|---|---|
| `P0` | risco existencial, regulatorio ou indisponibilidade critica com perda em curso | pagamento parado, vazamento ativo, impossibilidade de operar servico central | mobilizacao imediata em ate 5 minutos | `RMI` com `SEC` ou dominio afetado |
| `P1` | degradacao severa de servico ou controle critico quebrado | erro massivo, fila parada, fraude em alta, restore necessario | owner tecnico em ate 10 minutos | `RMI` |
| `P2` | degradacao relevante, mas com contorno temporario | aumento forte de erro, job critico atrasado, CRM bloqueando fluxo importante | triagem em ate 30 minutos | time de dominio com `SMO` ou `RMI` se piorar |
| `P3` | problema controlado, sem impacto relevante imediato | bug sem cliente afetado, alerta investigativo, drift sem risco atual | triagem em ate 4 horas | time de dominio |
| `P4` | melhoria, hygiene ou risco potencial sem sinal ativo | backlog de observabilidade, controle fraco, automacao faltante | priorizacao regular | time de dominio |

## Matriz De Acionamento

| Evento | Severidade padrao | Times primarios | Times em prontidao | Evidencia minima para abrir |
|---|---|---|---|---|
| indisponibilidade de jornada critica | `P0` ou `P1` | RMI, SMO | CPO, DDR, SEC, BSR, TCT | impacto, servico, horario, sintomas |
| alerta de seguranca com compromisso ativo | `P0` ou `P1` | SEC, RMI | IAM, CPO, TCT, CAA | sinal, ativo afetado, suspeita, escopo inicial |
| falha de release com degradacao real | `P1` | RDE, RMI | CPO, SEC, TCT | release envolvido, rollback path, hora, impacto |
| restore de base ou corrupcao de dado | `P1` | DDR, RMI | CPO, TCT, CAA | base afetada, ultimo backup valido, impacto |
| fila de suporte travada em massa | `P2` ou `P1` | SMO | RMI, BSR, TCT | fila, volume, servicos afetados |
| pipeline de dado critico parado | `P2` ou `P1` | DOP | DDR, BSR, RMI | pipeline, consumidor, atraso, impacto |
| fraude em pico anormal | `P1` ou `P2` | FRO | SEC, BSR, CAA, TCT | tipologia, perda, volume, janela |
| onboarding/offboarding RH falhando em lote | `P2` | HRO, IAM | SEC, CAA, TCT | evento, volume, etapa falha, impacto |
| anomalia de custo cloud | `P3` ou `P2` | FNO, CPO | TCT, RMI | servico, variacao, owner, risco de corte |

## Modelo De Cobertura

| Time | Cobertura recomendada | Quando vira `24x7-primary` | Quando pode ficar em escala |
|---|---|---|---|
| RMI | `24x7-primary` | sempre em servicos criticos | nunca |
| SEC | `24x7-primary` em negocio sensivel | ambientes financeiros, identidades sensiveis, sinais ativos | empresas menores com MSSP ou escala enxuta |
| SMO | `24x7-primary` onde intake e severidade nao podem esperar | operacao de cliente, plataformas internas centrais | empresas de menor criticidade |
| CPO | `24x7-escalation` | quando a base da plataforma e fonte recorrente de incidente noturno | quando o substrato e estavel |
| DDR | `24x7-escalation` | quando banco e parte do caminho critico de receita | quando restore pode aguardar janela |
| RDE | `extended-business-hours` | raramente; so em release windows globais continuas | padrao |
| BSR | `extended-business-hours` | quando CRM e caminho direto de receita em horario estendido | padrao |
| CAA | `business-hours` com excecoes | so em eventos regulados ou crise formal | padrao |
| FRO | `24x7-primary` em pagamentos ou onboarding sensivel | fintech, adquirencia, credito | `extended-business-hours` em operacao mais lenta |
| IAM | `extended-business-hours` com escala | quando identidade e alvo frequente de incidente | padrao |
| HRO | `business-hours` com janelas criticas | folha, desligamento critico, admissao em massa | padrao |

## Regras De Escalacao

1. `P0` exige comandante nomeado, canal unico, log de decisao e checkpoint de comunicacao.
2. `P1` sem mitigacao clara em 15 minutos deve ser reavaliado para ampliar o grupo.
3. `P2` recorrente sem dono estrutural vira item obrigatorio no `TCT`.
4. incidente de seguranca com impacto operacional nao pode ser decidido so por `SEC`.
5. incidente de custo nunca justifica corte sem consulta a confiabilidade e negocio.

## Evidencias Obrigatorias Em Tempo Real

| Fase | Evidencia obrigatoria |
|---|---|
| abertura | severidade, impacto, owner inicial, timestamp |
| mobilizacao | times acionados, comandante, hipotese inicial |
| decisao critica | racional, aprovador, risco aceito, opcoes descartadas |
| mitigacao | acao aplicada, hora, resultado, efeito colateral |
| encerramento | causa provavel, proximo passo, owner da remediacao |

## Perguntas Criticas

- a severidade foi definida por impacto real ou por ansiedade de stakeholder?
- o time acionado tem autoridade para decidir ou so presencia o problema?
- o modelo de cobertura reflete a jornada critica do negocio ou o organograma historico?
- a empresa quer `24x7` porque precisa ou porque deixou backlog estrutural virar urgencia recorrente?
- existem dominos que ainda dependem de uma pessoa especifica para cada crise?

## Anti-patterns

- chamar `P1` em tudo para furar fila
- abrir war room sem um comandante explicito
- escalar cinco times antes de confirmar impacto e dominio
- manter time em `24x7-primary` sem runbook, treino e rotacao saudavel
- usar incidente para descobrir owner

## Melhoria Sobre A Rodada Anterior

- antes a cobertura era listada por time; agora ha regra por severidade e evento
- antes `24x7` era classe de desenho; agora ha criterio de acionamento e resposta
- antes o risco de over-escalation era implicito; agora esta tratado como anti-pattern operacional

## Proximo Ganho Material

Se a proxima rodada precisar subir mais, o passo correto e usar [implementation-phases.md](implementation-phases.md) para transformar este desenho em roadmap executavel.
