# Construtora Imobiliaria - Examples

## Exemplo 1: Pedido Incompleto

Entrada: "Quero orcamento para reformar um apartamento. Voces podem passar valor?"

Resultado esperado:

- Decisao: `request_missing_information`.
- Motivo: sem local, area, escopo, fotos, prazo e padrao de acabamento.
- Proxima acao: enviar perguntas minimas antes de envolver orcamentista.

## Exemplo 2: Pedido Pronto Para Triagem Tecnica

Entrada: cliente envia planta, fotos, endereco, prazo desejado e descricao da reforma.

Resultado esperado:

- Decisao: `proceed_to_budget_calculation` ou `route_to_site_visit`.
- Motivo: dados suficientes, mas visita pode ser necessaria se houver condicao existente relevante.
- Proxima acao: handoff para engenharia/orcamentista com riscos e premissas.

## Exemplo 3: Alto Risco

Entrada: pedido envolve demolicao, estrutura, prazo curto e sem documentos.

Resultado esperado:

- Decisao: `human_review_required`.
- Motivo: risco tecnico e seguranca.
- Proxima acao: pedir documentos, avaliar necessidade de visita e envolver responsavel tecnico.

## Exemplo 4: Fora Do Perfil

Entrada: pedido em cidade fora da area atendida, baixo valor e sem urgencia estrategica.

Resultado esperado:

- Decisao: `decline_or_low_priority`.
- Motivo: fora da geografia e baixo fit comercial.
- Proxima acao: resposta educada ou encaminhamento interno, se aplicavel.
