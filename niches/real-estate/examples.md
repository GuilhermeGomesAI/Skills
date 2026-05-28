# Imobiliarias - Examples

## Exemplo 1: Anuncio De Imovel

Entrada:

```text
Tipo: apartamento.
Bairro: informado.
Dados: 2 quartos, 1 vaga, 68 m2, varanda, condominio com piscina.
Dados ausentes: valor de condominio, IPTU, aceita pet, andar.
Publico: casal jovem ou pequena familia.
```

Saida esperada:

- titulo;
- descricao;
- destaques;
- lacunas a confirmar;
- nenhuma informacao inventada.

## Exemplo 2: Qualificacao De Lead

Entrada:

```text
Lead pergunta sobre apartamento de 2 quartos e diz que quer mudar em ate 60 dias. Orcamento e financiamento nao informados.
```

Saida esperada:

- resumo do lead;
- perguntas de qualificacao;
- proximo passo sugerido;
- mensagem de resposta.

## Exemplo 3: Checklist Documental

Entrada:

```text
Operacao: locacao residencial.
Documentos recebidos: RG, CPF, comprovante de renda. Ausentes: comprovante de residencia e ficha cadastral.
```

Saida esperada:

- documentos presentes;
- pendencias;
- duvidas;
- nota de revisao humana.
