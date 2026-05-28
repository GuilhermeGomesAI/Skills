# Technology Operations - Evidence Debt Register

## Objetivo

Priorizar o que falta saber para este modelo sair de desenho forte e virar leitura operacional de empresa real. Este documento responde a pergunta "qual ausencia de evidencia mais atrapalha as proximas decisoes".

Usar [company-calibration-checklist.md](company-calibration-checklist.md) para a lista completa de informacoes.
Usar [journey-team-coverage-map.md](journey-team-coverage-map.md) para entender quais jornadas sofrem com cada divida.
Usar [financial-vertical-candidates-review.md](financial-vertical-candidates-review.md) para os candidatos de terceira camada.

## Escala

- `D1`: bloqueia calibracao critica de jornada ou cobertura
- `D2`: bloqueia ativacao de especializacao ou time vertical
- `D3`: melhora desenho, mas nao impede decisoes principais

## Registro Prioritario

| Divida de evidencia | Nivel | Afeta mais | Decisao bloqueada | O que hoje esta em `E3` por causa disso | Evidencia minima para baixar a divida | Leitura critica |
|---|---|---|---|---|---|---|
| jornadas criticas reais por setor | `D1` | `RMI`, `SMO`, `TCT`, journeys financeiras | definicao real de `24x7-primary`, `P0/P1` e ordem de remediation | cobertura final, severidade real, priorizacao de times | 3 jornadas criticas com impacto de negocio claro | sem isso, `24/7` vira ambicao sem alvo |
| stack financeira real de pagamento, billing e ERP | `D1` | `BSR`, candidatos financeiros, `DDR`, `DOP` | decidir se existe vacuo real de `payments`, `finance systems` ou `reconciliation` | times financeiros de terceira camada | top sistemas financeiros e owner atual | hoje o modelo sabe que existe um vacuo possivel, mas nao se ele e estrutural ou imaginado |
| historico recente de incidentes e falhas | `D1` | `RMI`, `SEC`, `SMO`, `DDR` | calibrar score de maturidade e cobertura real | atividades em andamento, bloqueios reais, carga operacional | 5 incidentes, falhas de release ou excecoes recentes | sem historico, toda atividade em andamento continua sendo extrapolacao |
| topologia atual de times e on-call | `D1` | `WOM`, `RMI`, `SEC`, `SMO` | validar se o desenho proposto cabe na capacidade existente | split/fusao de times, follow-the-sun, centralizado vs embedded | squads atuais, shared services, cobertura fora de horario | sem isso, o modelo pode pedir times melhores para uma organizacao que nem fecha a cobertura basica |
| ciclo real de identidade e acesso | `D2` | `IAM`, `SEC`, `CAA`, `HRO` | sair de `R1` em `iam-operations` | JML real, stale access, segregacao de funcao | 1 jornada critica de acesso, 1 stale access ou excecao vencida, 1 evidência de recertificacao | sem isso, o dominio IAM parece importante, mas ainda nao prova que merece fila propria |
| fila manual de fraude, perda e falso positivo | `D2` | `FRO`, `SEC`, `BSR` | decidir se `fraud-ops` sobe para `R2` ou `R3` | caso de uso real de celula antifraude | 1 tipologia recorrente, 1 fila manual, 1 impacto de perda ou friccao | sem perda ou fila real, fraude pode ser so narrativa de risco |
| pipeline critico, dataset owner e falha de qualidade | `D2` | `DOP`, `DDR`, `CAA`, `BSR` | decidir se `dataops` fica embutido ou ativa | diferenca entre problema de pipeline e problema de store ou consumo | 1 pipeline critico, 1 dataset sem owner ou falha de qualidade com impacto | sem isso, `dataops` corre o risco de virar nome elegante para backlog difuso |
| processos de RH com acoplamento sistemico real | `D2` | `HRO`, `IAM`, `BSR` | decidir se `hr-systems-ops` precisa existir | peso real de onboarding/offboarding e folha | 1 falha RH-IAM, 1 excecao de folha/processo, 1 sistema RH critico | sem acoplamento real, RH pode continuar como subdominio e nao como celula |
| janelas, relatorios e pressao regulatoria especifica | `D2` | `CAA`, candidatos regulatorios, `DOP`, `IAM` | diferenciar controle generico de operacao regulatoria propria | necessidade de `regulatory-reporting-ops` | tipo de relatorio, janela, atraso ou divergencia recente | sem obrigacao real, criar dominio regulatorio seria antecipacao vazia |
| backlog real de breaks ou conciliacao | `D2` | `DDR`, `BSR`, candidatos financeiros | decidir se `reconciliation-ops` existe como dominio | fila e aging de reconciliacao | 1 break queue recorrente, impacto de fechamento, dono difuso | sem break real, reconciliacao pode ser so sintoma de dado ou processo frouxo |
| volumes, economics e custo de cloud alocado | `D3` | `FNO`, `CPO`, `TCT` | decidir se `finops` fica em `R1` ou sobe | sensibilidade de margem e conflito custo x resiliencia | 3 servicos sem alocacao ou forecast ruim | importante, mas hoje nao bloqueia a estrutura base tanto quanto jornadas e stack |

## Top 5 Dividas Mais Caras

1. jornadas criticas reais por setor
2. stack financeira real de pagamento, billing e ERP
3. historico recente de incidentes e falhas
4. topologia atual de times e on-call
5. janelas, relatorios e pressao regulatoria especifica

## Leitura Critica

- a maior parte da divida ainda nao e tecnica; e contextual
- isso prova que o limite atual do modelo nao e falta de estrutura, e sim falta de empresa-alvo
- continuar desenhando mais times sem reduzir estas dividas seria piora disfarcada de profundidade

## Melhoria Sobre A Rodada Anterior

- antes a thread sabia que faltavam dados, mas nao priorizava o custo de nao saber
- agora existe uma fila explicita do que impede o modelo de sair de `E3`
- isso melhora a governanca da propria automacao
