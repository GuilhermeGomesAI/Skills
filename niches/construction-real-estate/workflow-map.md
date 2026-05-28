# Construtora Imobiliaria - Workflow Map

## Objetivo

Reduzir o tempo medio de atendimento e roteamento de pedidos de orcamento de obras, preservando qualidade tecnica, controle comercial e revisao humana.

## Fluxo Principal

1. Entrada do pedido: email, formulario, WhatsApp exportado, CRM, planilha ou documento.
2. Extracao de escopo: tipo de obra, local, area, prazo, documentos, budget signal e restricoes.
3. Scorecard: fit comercial, clareza de escopo, prontidao do cliente, capacidade e risco.
4. Roteamento:
   - seguir para calculo do orcamento;
   - pedir informacoes faltantes;
   - agendar visita tecnica;
   - baixa prioridade/recusar;
   - revisao humana obrigatoria.
5. Handoff: engenharia, orcamentista, comercial, visita, fornecedor ou gestor.
6. Follow-up: resposta ao cliente, fornecedor, CRM/pipeline e proxima acao.

## Decisoes Padrao

- `proceed_to_budget_calculation`: pronto para orcamentista.
- `request_missing_information`: falta dado bloqueante.
- `route_to_site_visit`: visita necessaria antes do calculo.
- `decline_or_low_priority`: fora do foco, risco alto ou baixo fit.
- `human_review_required`: risco tecnico, legal, seguranca, contrato, prazo ou valor relevante.

## Skills Principais

- `budget-request-triage`
- `scope-extraction`
- `qualification-scorecard`
- `budget-intake-checklist`
- `budget-calculation-readiness`
- `client-reply-draft`
- `site-visit-planner`
- `preliminary-cost-assumptions`
- `engineering-handoff`
- `project-risk-screening`

## Resultado Esperado

Um agente que organiza a entrada, reduz retrabalho, evita pedidos ruins no time de orcamento e entrega proxima acao clara para comercial, engenharia ou cliente.
