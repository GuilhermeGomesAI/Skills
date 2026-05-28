# Technology Operations - Sector Discovery Questionnaire

## Objetivo

Converter o [company-calibration-checklist.md](company-calibration-checklist.md) em discovery utilizavel por setor. Este documento responde a pergunta "o que perguntar primeiro para sair do modelo horizontal e calibrar uma empresa real sem entrevista vaga".

Usar [baseline-team-review.md](baseline-team-review.md) para comparar o que ja esta sustentado.
Usar [team-maturity-scorecard.md](team-maturity-scorecard.md) para medir se a calibracao realmente aumentou maturidade.
Usar [specialization-activation-matrix.md](specialization-activation-matrix.md) para decidir se a especializacao deve ser ativada ou continuar como readiness.

## Regra De Uso

- priorizar perguntas que destravam severidade, ownership, cobertura e especializacao
- nao coletar dado porque "pode ser interessante"; coletar porque muda desenho
- marcar cada resposta como `E1` quando vier explicitamente da empresa
- se a resposta nao vier, nao preencher por analogia com outra empresa

## Blocos Comuns A Qualquer Setor

### 1. Jornadas criticas

1. Quais 3 jornadas param receita, risco ou operacao se ficarem indisponiveis por 30 minutos?
2. Quais jornadas precisam de resposta fora de horario comercial?
3. Qual jornada tem maior custo de erro silencioso, nao apenas indisponibilidade?

### 2. Stack e ownership

1. Quais sao os 10 sistemas mais criticos?
2. Quem responde por cada um hoje?
3. Onde existem sistemas sem owner claro ou com owner informal?

### 3. Operacao recente

1. Quais foram os 5 incidentes, falhas de release ou excecoes mais relevantes dos ultimos 90 dias?
2. Quais filas vivem em aging alto?
3. Onde existe retrabalho manual recorrente?

### 4. Cobertura

1. Quem atende fora de horario hoje?
2. Isso acontece por on-call estruturado, improviso ou terceirizacao?
3. Qual tempo de resposta e aceitavel por jornada critica?

### 5. Pressao de controle

1. Quais processos exigem trilha formal de aprovacao?
2. Onde a auditoria mais pressiona?
3. Quais excecoes vivem sendo renovadas?

## Fintech

### Perguntas nucleares

1. Qual jornada de pagamento, onboarding, antifraude ou ledger realmente justifica `24x7-primary`?
2. O que hoje separa incidente de seguranca, fraude e indisponibilidade operacional?
3. Onde existem decisoes manuais que seguram perda financeira ou liberam transacao?
4. Qual porcentagem do custo cloud esta alocada por produto, cliente ou transacao?
5. Em qual ponto a confiabilidade esta em guerra aberta com margem?

### O que estas respostas destravam

- ativacao ou nao de `fraud-ops`
- ativacao ou nao de `finops`
- calibracao de `RMI`, `SEC` e `BSR`
- regra real de `P0/P1` para pagamento e onboarding

### Sinais de alerta

- fraude tratada como subfila de secops sem ownership proprio
- custo cloud discutido so pelo financeiro
- `24/7` declarado sem jornada de pagamento ou onboarding claramente mapeada

## Financeiro Tradicional

### Perguntas nucleares

1. Quais jornadas de fechamento, conciliacao, autorizacao ou relatorio regulatorio nao podem falhar?
2. Onde a segregacao de funcao e mais sensivel hoje?
3. Qual acesso privilegiado gera maior risco regulatorio?
4. Quais excecoes de controle estao sempre prorrogadas?
5. O que depende de processo manual porque o sistema nao sustenta o controle?

### O que estas respostas destravam

- ativacao ou nao de `iam-operations`
- peso real de `CAA` e `SMO`
- formalidade de approvals, recertificacao e changes emergenciais

### Sinais de alerta

- trilha forte de papel e fraca de processo real
- acesso sensivel aprovado por conveniencia operacional
- varias jornadas criticas tratadas como backoffice sem cobertura adequada

## RH / People-heavy

### Perguntas nucleares

1. Quais erros em onboarding, offboarding, folha ou beneficios causam maior dano?
2. Onde existe desencontro entre RH, IAM, folha e sistemas de people data?
3. O que ainda roda por planilha paralela?
4. Qual evento de RH exige resposta em janela curta?
5. Onde people data tem mais risco de privacidade ou alteracao indevida?

### O que estas respostas destravam

- ativacao ou nao de `hr-systems-ops`
- peso real de `IAM` com RH
- cobertura critica em janelas de folha ou desligamento

### Sinais de alerta

- desligamento sem revogacao comprovada
- erro de folha tratado como excecao isolada e nao falha sistemica
- people data espalhado fora de sistema oficial

## Auditoria Intensiva

### Perguntas nucleares

1. Quais evidencias hoje nascem do processo e quais ainda sao montadas depois?
2. Onde a auditoria encontra mais excecao, falta de owner ou controle decorativo?
3. Qual tipo de mudanca emergencial mais rompe a trilha?
4. Quais relatorios dependem de conciliacao manual?
5. Qual processo parece formalmente controlado, mas operacionalmente frouxo?

### O que estas respostas destravam

- nivel real de peso de `CAA`
- necessidade de `dataops` ou `iam-operations`
- rigor de gates de change, evidence refresh e exception expiry

### Sinais de alerta

- evidencia de screenshot sem rastro de decisao
- excecao renovada automaticamente
- processo "controlado" que continua dependendo de heroi

## Como Transformar Resposta Em Mudanca De Desenho

| Resposta encontrada | Mudanca de desenho sugerida |
|---|---|
| varias jornadas criticas fora de horario | revisar `24x7-primary` e escala por dominio |
| muitos sistemas sem owner | reforcar `TCT` e mapear ownership antes de especializar |
| acesso e recertificacao com pressao alta | avaliar ativacao de `iam-operations` |
| perda financeira manualmente contida | avaliar ativacao de `fraud-ops` |
| custo cloud sem alocacao | avaliar ativacao de `finops` |
| falhas frequentes em fluxo de RH | avaliar ativacao de `hr-systems-ops` |
| pipeline de dado sustentando operacao ou auditoria | avaliar ativacao de `dataops` |

## Melhoria Sobre A Rodada Anterior

- antes havia checklist generico de calibracao
- agora existe discovery por setor com perguntas que destravam decisoes concretas
- isso reduz o risco de entrevistas longas que produzem contexto, mas nao mudam desenho
