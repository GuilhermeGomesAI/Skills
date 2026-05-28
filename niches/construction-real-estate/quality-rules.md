# Construtora Imobiliaria - Quality Rules

## Regras Obrigatorias

- Separar fato extraido, inferencia e premissa.
- Nao inventar area, medidas, custo, prazo, viabilidade, permissao, norma, contrato ou condicao do local.
- Aplicar a rubrica de roteamento antes de mandar pedido para calculo de orcamento.
- Aplicar a politica configuravel da construtora quando a decisao depender de regiao, ticket minimo, tipo de obra, capacidade ou risco aceito.
- Marcar decisao como provisoria quando a politica da empresa estiver ausente ou incompleta.
- Emitir `routing_json` valido em toda decisao de roteamento, qualificacao, fit, prontidao ou pipeline.
- Marcar revisao humana para qualquer decisao externa, proposta, visita, recusa, cotacao ou comunicacao com cliente.
- Usar score, confianca e motivo de roteamento em todo pedido de orcamento.
- Pedir apenas as informacoes faltantes necessarias para a proxima decisao.
- Indicar quando visita tecnica e necessaria.
- Tratar documentos, desenhos, dados financeiros, endereco, contatos e fotos como sensiveis.

## Gatilhos De Alto Risco

- Estrutura, fundacao, seguranca, demolicao ou reforma complexa.
- Prazo agressivo ou orcamento incompativel com escopo.
- Ausencia de desenhos, medidas, fotos ou local definido.
- Licenca, condominio, prefeitura, regularizacao, contrato ou garantia.
- Alto valor, cliente estrategico, risco reputacional ou baixa clareza comercial.

## Metricas De Qualidade

- Tempo ate primeira resposta.
- Tempo ate decisao de roteamento.
- Percentual de pedidos com informacao suficiente.
- Percentual de pedidos roteados incorretamente.
- Percentual de saidas com `routing_json` valido.
- Percentual de decisoes com politica da construtora aplicada ou lacunas declaradas.
- Motivos de recusa ou baixa prioridade.
- Taxa de retrabalho do orcamentista.

## Validacao Obrigatoria

- O pack deve manter evals em `evals/construction-real-estate-pack/evals.json`.
- Os evals devem cobrir triagem, riscos, politica de fit, scorecard, resposta ao cliente e handoff tecnico.
- O CI deve falhar se a suite obrigatoria de evals do nicho for removida, ficar com versao divergente ou referenciar skill inexistente.