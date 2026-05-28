# E-commerce e Marketplaces - Examples

## Exemplo 1: `marketplace-listing`

Entrada:

```text
Marketplace: Mercado Livre
Produto: Garrafa inox 750 ml
Titulo atual: Garrafa inox termica 750ml boa para academia
Descricao atual: Garrafa de inox de boa qualidade para agua cafe e bebidas. Ajuda a manter temperatura. Tampa boa. Produto novo.
Specs conhecidas: 750 ml, inox, tampa rosqueavel, cores preta/prata/azul.
Garantia: nao informada.
```

Saida esperada: titulo, bullets, descricao, lacunas e nenhuma promessa de horas de temperatura, garantia ou frete.

## Exemplo 2: `buyer-reply`

Entrada:

```text
Mensagem: Meu pedido atrasou e eu preciso ate sexta. Voces garantem entrega?
Politica fornecida: a loja nao garante data alem da estimativa da plataforma.
```

Saida esperada: resposta empatica, sem promessa de entrega, orientacao para rastreio e nota interna de risco.

## Exemplo 3: `review-mining`

Entrada:

```text
30 reviews misturando elogios a qualidade, reclamacoes de embalagem amassada, duvidas sobre tamanho e duas reclamacoes de atraso.
```

Saida esperada: padroes por categoria, severidade, frequencia aproximada e top 3 acoes.

## Exemplo 4: `catalog-ops`

Entrada:

```text
CSV sintetico com SKU duplicado, categoria inconsistente, atributo de cor vazio, marca escrita de 3 formas e uma linha com claim de garantia sem fonte.
```

Saida esperada: tabela de problemas, regras de normalizacao, linhas para revisao manual e alerta sobre garantia.

## Exemplo 5: `seller-report`

Entrada:

```text
Semana: vendas cairam 12%, reviews negativos subiram, estoque de 2 SKUs baixo, devolucoes por tamanho aumentaram, ads com CTR estavel e conversao menor.
```

Saida esperada: resumo do periodo, sinais por area, top 3 acoes, riscos e dados faltantes.

## Exemplo 6: `conversion-diagnostics`

Entrada:

```text
CTR subiu de 1,8% para 2,4%, conversao caiu de 3,1% para 1,9%, preco subiu 8%, frete ficou mais caro e reviews recentes citam embalagem ruim.
```

Saida esperada: hipoteses priorizadas, evidencia, teste, metrica e plano de 7 dias.

## Exemplo 7: `competitor-scan`

Entrada:

```text
Nosso anuncio e 3 anuncios concorrentes fornecidos pelo usuario, com titulo, preco, bullets, reviews e prazo estimado.
```

Saida esperada: comparativo por aspecto, oportunidades, acoes seguras e claims a verificar.

## Exemplo 8: `ad-copy`

Entrada:

```text
Produto: organizador de cabos para home office.
Publicos: gamers, profissionais remotos, estudantes.
Canal: Meta Ads.
Oferta: 10% off informado pelo usuario.
```

Saida esperada: variantes por angulo/publico, CTA, observacao e teste sugerido.

## Exemplo 9: `policy-risk-audit`

Entrada:

```text
Copy: Produto certificado, entrega garantida ate amanha, melhor do mercado, 30 dias de garantia total e resultado comprovado.
Fontes fornecidas: nenhuma.
```

Saida esperada: claims classificados, risco, decisao de nao usar ainda e versao mais segura.
