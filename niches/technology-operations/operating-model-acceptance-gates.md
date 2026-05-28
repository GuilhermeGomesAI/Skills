# Technology Operations - Operating Model Acceptance Gates

## Objetivo

Definir quando o desenho operacional pode ser considerado aceitavel para avancar de fase. Este documento responde a pergunta "o que precisa estar verdadeiro para dizer que o modelo ja e defensavel o suficiente".

Usar [operating-model-stress-scenarios.md](operating-model-stress-scenarios.md) para os testes.
Usar [pilot-readiness-gate.md](pilot-readiness-gate.md) para a prontidao da empresa.
Usar [coordination-readiness-checks.md](coordination-readiness-checks.md) para medir a coordenacao.
Usar [evidence-promotion-rules.md](evidence-promotion-rules.md) para evitar subir estado sem base.

## Gates

### `A0` - Desenho Ainda Nao Aceitavel

**Caracteristicas**
- ownership ainda difuso em jornadas criticas
- `24x7` mais declarado do que provado
- handoffs sem payload minimo
- especializacao pedida sem volume, fila ou impacto reais

**Leitura**
- o modelo pode ser promissor, mas ainda nao deveria ser apresentado como operating model pronto

### `A1` - Aceitavel Para Discussao Estruturada

**Minimo necessario**
- times base definidos com missao, responsabilidades e handoffs
- `RACI` por processo critico
- contratos intertimes desenhados
- sinais e triggers definidos

**O que isso permite**
- discutir desenho com lideranca
- comparar opcoes de topologia
- levantar lacunas com mais rigor

### `A2` - Aceitavel Para Piloto De Calibracao

**Minimo necessario**
- empresa em `G1` ou acima no [pilot-readiness-gate.md](pilot-readiness-gate.md)
- ao menos 3 contratos criticos aplicados a jornadas reais
- ao menos 2 stress scenarios com resultado `passou-com-remediacao` ou melhor
- checks de coordenacao majoritariamente em `2`

**O que isso permite**
- pilotar o modelo em uma empresa real
- validar topologia, coverage e dominio embutido versus central

### `A3` - Aceitavel Para Redesenho Operacional

**Minimo necessario**
- empresa em `G2`
- ao menos 1 jornada com owner tecnico e owner de negocio distintos e comprovados
- ao menos 1 especializacao candidata com base para subir de estado
- falhas de handoff tratadas com evidencia de correcao

**O que isso permite**
- redesenhar filas, ownership e operating rhythm
- ajustar staffing shape com menos especulacao

### `A4` - Aceitavel Para Ativacao De Dominio

**Minimo necessario**
- empresa em `G3`
- pelo menos uma especializacao ou candidato de terceira camada com evidência suficiente para promocao
- stress scenario correspondente sem owner difuso
- rito, contrato e sinal ja existentes para o dominio

**O que isso permite**
- ativar chapter, fila dedicada, celula ou dominio proprio
- revisar capacidade com base em carga real

## Criterios De Rejeicao

- se o stress scenario principal falhar por owner difuso, o gate nao sobe
- se a empresa nao provar jornadas criticas, o gate nao sobe acima de `A1`
- se a pressao por time novo vier sem fila, perda ou backlog recorrente, o gate para em `A2`
- se `24x7` continuar sendo aspiracao e nao cobertura real, nao validar staffing forte

## Perguntas Criticas

- estamos aceitando o modelo porque ele parece sofisticado ou porque ele passou nos testes certos?
- o desenho esta aguentando conflito de ownership ou so ficou bonito no papel?
- existe alguma especializacao sendo empurrada por politica interna e nao por jornada?
- a empresa esta pronta para redesenho ou ainda esta em coleta de verdade basica?

## Leitura Critica

- a thread agora consegue dizer nao apenas "o que desenhar", mas "quando isso e bom o bastante"
- isso e importante porque freia celebracao prematura de maturidade
- o principal limite continua sendo validacao real por empresa, nao qualidade conceitual do modelo

## Melhoria Sobre A Rodada Anterior

- antes havia gate de piloto e promocao de evidência, mas ainda faltava gate de aceite do proprio operating model
- agora o modelo pode ser avaliado com mais rigor antes de ser vendido como pronto
