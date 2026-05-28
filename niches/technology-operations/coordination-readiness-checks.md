# Technology Operations - Coordination Readiness Checks

## Objetivo

Verificar se os times realmente conseguem coordenar a operacao sem depender de heroismo. Este documento responde a pergunta "os contratos, ritos e handoffs estao vivos ou so documentados".

Usar [interteam-service-contracts.md](interteam-service-contracts.md) para os contratos.
Usar [operating-rhythm-map.md](operating-rhythm-map.md) para os ritos.
Usar [handoff-failure-pattern-library.md](handoff-failure-pattern-library.md) para detectar degradacao.
Usar [team-maturity-scorecard.md](team-maturity-scorecard.md) para refletir o efeito na maturidade.

## Escala

- `0`: inexistente
- `1`: documentado, mas nao medido
- `2`: medido de forma parcial
- `3`: medido, revisado e usado para correcao

## Checks Base

| Check | O que verificar | Nivel atual da thread | O que falta para subir | Leitura critica |
|---|---|---|---|---|
| contratos com payload minimo | se cada handoff critico tem dados minimos obrigatorios | `2` (`E2`) | empresa real validar campos, excecoes e volumetria | o desenho existe, a prova operacional ainda nao |
| ack e fechamento definidos | se o time prestador confirma e fecha com criterio claro | `2` (`E2`) | tempos reais por jornada e fila | sem calibracao real, o SLA ainda e de referencia |
| escalacao por falha | se contratos quebrados sobem para forum ou owner claro | `2` (`E2`) | historico de quebra real e tratativa observada | esta desenhado, nao comprovado |
| prova de decisao nos ritos | se cada forum produz owner, prazo ou excecao | `2` (`E2`) | atas, tickets ou backlog reais de uma empresa | hoje o rito esta desenhado; falta mostrar a disciplina em uso |
| handoff revisado em cadencia fixa | se as quebras reaparecem em rito proprio | `1` (`E2`) | agenda real, exemplos de reincidencia e correcao | ainda mais conceitual que os contratos |
| jornadas com cobertura coerente | se o horario prometido bate com a jornada critica | `1` (`E1` e `E2`) | jornadas reais, on-call atual e carga observada | uma das premissas mais frageis do modelo |
| dono claro do impacto de negocio | se a perda ou dano nao fica invisivel dentro do incidente tecnico | `1` (`E2` e `E3`) | empresa real com jornada, perda e ownership | o modelo ja denuncia a lacuna, mas ainda nao a fecha |
| diferenca entre controle e operacao | se `CAA` controla sem virar dono da execucao | `2` (`E2`) | prova de excecao, remediation e origem de evidência em uso | bom desenho, falta caso real |

## Sinais De Que A Coordenacao Nao Esta Pronta

- o time sabe o owner tecnico, mas nao sabe o owner da jornada
- forum semanal termina sem backlog ou decisao estruturada
- o mesmo handoff quebra em incidentes, releases e excecoes por motivos parecidos
- o on-call compensa falta de contrato com contexto tribal
- o contrato existe no documento, mas ninguem mede ack, fechamento ou breach

## Perguntas Criticas

- este handoff sobreviveria a troca das pessoas mais experientes?
- a organizacao conseguiria provar por ticket ou log que a coordenacao aconteceu?
- os ritos existem para decidir ou para manter a sensacao de controle?
- o contrato esta reduzindo ambiguidade ou so criando checklist sem dono?

## Melhoria Sobre A Rodada Anterior

- antes a thread ja sabia quais ritos e contratos deveriam existir
- agora ela tambem consegue dizer se a coordenacao esta pronta, parcial ou apenas documentada
- isso melhora a honestidade operacional do modelo
