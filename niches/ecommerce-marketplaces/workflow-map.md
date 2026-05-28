# E-commerce e Marketplaces - Workflow Map

## Objetivo Do Nicho

Ajudar sellers, operadores de marketplace e agencias a transformar entradas operacionais em acoes comerciais revisaveis: listagens melhores, respostas consistentes, leitura de reviews, catalogo limpo, diagnosticos de conversao, campanhas e relatorios.

## Agent Pack 360

| Camada | Arquivo | Funcao |
|---|---|---|
| Prompt de agente | `plugins/seller-ops-pack/AGENTS.md` | Postura, limites, roteamento e formato padrao do agente |
| Orquestrador | `seller-ops` | Escolher workflow certo e combinar skills |
| Skills especializadas | `plugins/seller-ops-pack/skills/*` | Executar trabalhos recorrentes do nicho |
| Regras compartilhadas | `plugins/seller-ops-pack/shared/marketplace-safety.md` | Claims, privacidade, politica e risco |
| Blueprint do nicho | `agent-pack.md` | Arquitetura, auditoria e criterio de completude |

## Workflows Principais

| Workflow | Entrada | Saida | Status | Skill |
|---|---|---|---|---|
| Orquestracao seller ops | Pedido amplo ou misto | Sequencia de workflows e artefatos | Core | `seller-ops` |
| Otimizacao de anuncio | Titulo, descricao, atributos, publico, marketplace | Titulo, bullets, descricao, lacunas e claims para revisar | Core | `marketplace-listing` |
| Resposta a compradores | Pergunta, reclamacao, pedido de devolucao, politica | Resposta, nota interna, dependencia de politica | Core | `buyer-reply` |
| Mineracao de reviews | Reviews, notas, tickets, reclamacoes | Padroes, frequencia, severidade, dono e acoes | Core | `review-mining` |
| Operacao de catalogo | CSV/XLSX, SKUs, atributos, categorias | Problemas, normalizacao, campos faltantes, linhas para revisao | Core | `catalog-ops` |
| Relatorio semanal | Vendas, reviews, estoque, devolucoes, ads, suporte | Resumo, gargalos, top 3 acoes, riscos | Core | `seller-report` |
| Diagnostico de conversao | Trafego, conversao, preco, reviews, fotos, frete | Hipoteses priorizadas, testes e metricas | Advanced | `conversion-diagnostics` |
| Analise de concorrentes | Anuncios/ofertas fornecidos pelo usuario | Comparativo, oportunidades, claims a verificar | Advanced | `competitor-scan` |
| Copy de campanhas | Produto, publico, canal, oferta, objetivo | Variantes de copy, CTA e teste sugerido | Advanced | `ad-copy` |
| Auditoria de risco | Copy, resposta, anuncio, claim, politica, categoria regulada | Claims classificados, risco, safer version, decisao | Guardrail | `policy-risk-audit` |

## Fluxo De Uso Ideal

1. Usar `seller-ops` quando o usuario trouxer um problema amplo.
2. Roteador escolhe uma ou mais skills especializadas.
3. Skills especializadas produzem artefato pronto para uso.
4. `policy-risk-audit` revisa claims sensiveis antes de qualquer saida externa.
5. `seller-report` consolida aprendizados e proximas acoes.

## Fluxo De Maturacao

1. Coletar exemplos sinteticos ou anonimizados por workflow.
2. Testar cada skill com pelo menos 3 cenarios.
3. Marcar falhas de factualidade, tom, politica e privacidade.
4. Ajustar skill ou shared rules.
5. Promover para pack distribuivel quando o conjunto cobrir operacao, venda, gestao e risco.
