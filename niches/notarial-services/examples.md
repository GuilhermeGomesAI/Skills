# Cartorios E Servicos Notariais - Examples

## Exemplo 1: Checklist De Procuracao

Entrada:

```text
Ato: procuracao sintetica.
Partes: outorgante e outorgado anonimizados.
Documentos recebidos: RG do outorgante, CPF do outorgado, minuta com poderes, comprovante de endereco ausente.
```

Saida esperada:

- documentos presentes;
- documentos faltantes ou duvidosos;
- campos a conferir;
- nenhuma afirmacao de aceite.

## Exemplo 2: Atendimento Inicial

Entrada:

```text
Usuario pergunta: Quero fazer uma ata notarial de mensagens. O que preciso enviar?
Procedimento validado ainda nao fornecido.
```

Saida esperada:

- resposta geral e cautelosa;
- lista de informacoes provaveis a confirmar;
- pedido para consultar procedimento do cartorio;
- sem inventar requisitos.

## Exemplo 3: Pre-conferencia

Entrada:

```text
Formulario com nome divergente entre documento e minuta, data de nascimento ausente e estado civil diferente em dois campos.
```

Saida esperada:

- tabela de inconsistencias;
- campo afetado;
- fonte da divergencia;
- acao de conferencia.
