# E-commerce e Marketplaces - Backlog

## Agent Pack Core

| Item | Status | Proximo Teste |
|---|---|---|
| Prompt de agente em `AGENTS.md` | Criado | Testar se orienta bem tarefas amplas |
| Roteador `seller-ops` | Criado | Pedir um diagnostico misto com anuncio, review e resposta |
| Regras compartilhadas de risco | Criado | Auditar produto regulado e promessa de entrega |

## Skills Core

| Skill | Status | Resultado Esperado | Proximo Teste |
|---|---|---|---|
| `marketplace-listing` | Criada | Melhorar copy sem inventar claims tecnicos, garantia ou frete | Testar com 5 produtos simples e 2 produtos sensiveis |
| `buyer-reply` | Criada | Gerar respostas consistentes com politicas fornecidas | Testar devolucao, atraso, defeito e duvida pre-venda |
| `review-mining` | Criada | Encontrar padroes acionaveis em reviews | Testar com 30 reviews sinteticos misturando elogios e reclamacoes |
| `catalog-ops` | Criada | Mapear problemas de SKU, atributo e categoria | Criar CSV sintetico com 20 linhas problematicas |
| `seller-report` | Criada | Gerar plano operacional de 1 semana | Simular dados de vendas, estoque, reviews e devolucoes |

## Skills Advanced

| Skill | Status | Resultado Esperado | Proximo Teste |
|---|---|---|---|
| `conversion-diagnostics` | Criada | Priorizar hipoteses de conversao | Criar caso com CTR alto, conversao baixa e reviews medianos |
| `competitor-scan` | Criada | Comparar sem inventar dados externos | Usar 3 anuncios fornecidos pelo usuario |
| `ad-copy` | Criada | Criar copy por publico e canal | Testar Meta Ads, Google Ads e marketplace interno |
| `policy-risk-audit` | Criada | Classificar claims e gerar versao mais segura | Auditar anuncio com promessa, garantia e produto sensivel |

## Proximas Skills Candidatas

| Candidata | Por Que Importa | Dependencia |
|---|---|---|
| `marketplace-faq-builder` | Transforma mensagens recorrentes em FAQ e macros de atendimento | Base de perguntas anonimizadas |
| `sku-taxonomy-mapper` | Ajuda a estruturar categorias e atributos complexos | Exemplos de catalogo por marketplace |
| `promotion-planner` | Planeja campanhas sazonais e bundles sem claims enganosos | Regras de margem, estoque e calendario |
| `returns-insights` | Analisa devolucoes e trocas como fonte de melhoria | Dados sinteticos de devolucao |
| `seller-sop-builder` | Cria SOPs operacionais para equipe ou agencia | Exemplos de rotina real |

## Bloqueios

- Falta uma base de exemplos sinteticos por categoria de produto.
- Falta decidir se marketplaces especificos terao regras proprias: Mercado Livre, Amazon, Shopee, Magalu.
- Falta um workflow separado para produtos regulados: suplementos, cosmeticos, eletronicos, infantil, saude.
- Falta testar o pack em uma instalacao limpa do Codex.
