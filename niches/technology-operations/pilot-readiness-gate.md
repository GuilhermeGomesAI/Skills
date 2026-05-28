# Technology Operations - Pilot Readiness Gate

## Objetivo

Definir quando uma empresa ja forneceu evidência suficiente para um piloto de calibracao operacional serio. Este documento responde a pergunta "ja temos base para sair de hipotese e comecar um desenho validado por empresa".

Usar [company-intake-template.md](company-intake-template.md) para a coleta.
Usar [evidence-promotion-rules.md](evidence-promotion-rules.md) para promocao de estado.
Usar [coordination-readiness-checks.md](coordination-readiness-checks.md) para readiness de coordenacao.

## Gate

### `G0` - Nao pronto

**Caracteristicas**
- jornadas criticas nao definidas
- top sistemas sem owner
- incidentes ou filas recentes ausentes
- cobertura fora de horario descrita so por percepcao

**Leitura**
- qualquer tentativa de definir `24x7`, especializacao ou headcount aqui seria chute sofisticado

### `G1` - Pronto para calibracao inicial

**Minimo necessario**
- 3 jornadas criticas preenchidas
- top 10 sistemas com owner atual
- 5 incidentes, falhas ou excecoes recentes
- topologia atual de times e cobertura preenchidas
- pelo menos 3 anexos de evidencia

**O que ja pode acontecer**
- revisar topologia real
- validar `24x7` versus escala
- testar se especializacoes continuam em `R1` ou sobem para `R2`

### `G2` - Pronto para redesenho operacional

**Minimo necessario**
- tudo do `G1`
- backlog aging de filas criticas
- dados reais de acesso/JML ou fraude ou pipeline ou billing, conforme o setor
- ao menos 1 jornada com owner de negocio e owner tecnico claramente distintos

**O que ja pode acontecer**
- redesenhar ownership e filas
- ajustar topologia centralizado/embutido/federado
- abrir remediation estrutural por jornada

### `G3` - Pronto para ativacao de dominios

**Minimo necessario**
- tudo do `G2`
- prova de repeticao de dor em pelo menos 1 dominio candidato
- contrato ou forum real mostrando falha de coordenacao recorrente
- evidência suficiente para subir pelo menos uma especializacao de `R1` para `R2` ou `R3`

**O que ja pode acontecer**
- ativar chapter, fila dedicada ou celula propria
- revisar capacidade com menos especulacao
- discutir terceira camada vertical com base real

## Regras De Reprovacao

- se o intake tiver sistemas sem owner, o gate nao sobe acima de `G1`
- se nao houver historico recente, o gate nao sobe acima de `G1`
- se `24x7` for declarado sem jornada critica e sem cobertura atual, o gate volta um passo
- se a empresa pedir time novo sem backlog, fila, impacto ou repeticao, a ativacao nao sobe

## Perguntas Criticas

- estamos querendo pilotar um modelo ou validar uma narrativa?
- a empresa quer ajuda operacional ou legitimacao para uma estrutura que ela ja decidiu?
- os anexos sustentam mesmo as respostas do intake?
- existe algum dominio sendo inflado por politica interna e nao por jornada real?

## Leitura Critica

- este gate ajuda a thread a saber quando parar de desenhar e quando comecar a validar
- o maior ganho aqui e disciplinar a entrada em campo
- o maior risco continua sendo aceitar `G1` incompleto como se fosse `G2`

## Melhoria Sobre A Rodada Anterior

- antes havia onboarding e promocao de evidência, mas ainda faltava um gate operacional unico
- agora a thread sabe quando uma empresa esta pronta para calibracao, redesenho ou ativacao real
