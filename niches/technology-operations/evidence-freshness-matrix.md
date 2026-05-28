# Technology Operations - Evidence Freshness Matrix

## Objetivo

Definir quando a evidência operacional envelhece a ponto de perder poder de sustentação. Este documento responde a pergunta "por quanto tempo um artefato ainda prova alguma coisa antes de virar fotografia velha".

Usar [evidence-promotion-rules.md](evidence-promotion-rules.md) para subir estado.
Usar [evidence-debt-register.md](evidence-debt-register.md) para priorizar lacunas.
Usar [operational-signal-catalog.md](operational-signal-catalog.md) para ligar frescor a sinal.
Usar [maturity-regression-rules.md](maturity-regression-rules.md) para derrubar estado quando a prova apodrecer.

## Regra Central

- evidência sem frescor controlado vira ilusão de controle
- a janela abaixo é referência; sem empresa real, não deve ser tratada como SLA universal
- um artefato pode continuar existindo e ainda assim deixar de provar que o processo está vivo

## Matriz

| Artefato | Owner primário | Frescor de referência | Quando fica fraco | O que deixa de provar | Ação correta |
|---|---|---|---|---|---|
| mapa de jornadas críticas | `TCT` com donos da jornada | trimestral ou por mudança relevante | jornada muda e mapa não muda | criticidade, cobertura e prioridade reais | revalidar jornadas antes de discutir `24x7` ou ativação |
| top sistemas com owner | `TCT` | mensal ou por mudança estrutural | sistema crítico troca de owner ou fica sem dono | boundary e ownership reais | abrir review de ownership imediatamente |
| incident log recente | `RMI` / `SMO` | contínuo; revisão semanal | 30 dias sem atualização confiável em ambiente com incidentes | carga real, handoff falho e remediação viva | reduzir confiança no modelo de operação atual |
| calendário de on-call / cobertura | `WOM`, `RMI`, `SEC`, `SMO` | semanal ou por mudança de escala | rotação mudou e documento não mudou | `24x7` real versus aspiracional | rebaixar claims de cobertura |
| restore drill / prova de recuperação | `DDR` | mensal para store crítico | janela expira sem novo teste | prontidão de recuperação | suspender narrativa de restore confiável |
| checklist de release readiness | `RDE` | por release relevante | reutilizado como template sem prova do caso | prontidão real de mudança | bloquear go/no-go |
| access review / recertificação | `IAM` / `CAA` | mensal ou trimestral conforme risco | exceções vencem sem review | ciclo de acesso e segregação vivos | baixar maturidade de IAM e controle |
| control map | `CAA` | trimestral ou por mudança de processo | processo muda e controle não acompanha | relação entre operação e controle | reabrir mapping e exception review |
| exception log | `CAA` | contínuo; revisão semanal | exceção expira ou fica sem owner | challenge e governance ativos | tratar como falha de controle, não backlog passivo |
| owner por dataset / pipeline | `DOP` / `DDR` | mensal ou por mudança de consumer | dataset muda de uso e owner continua fictício | lineage e accountability reais | segurar promoção de `dataops` |
| billing/showback / alocação de custo | `CPO` / `FNO` | mensal | custo cresce sem owner atualizado | governança de gasto e sensibilidade de margem | segurar narrativa de `finops` maduro |
| break queue / reconciliação | candidato financeiro | diária ou por fechamento | queue some do radar até fechamento falhar | saúde da reconciliação | não promover candidato financeiro |
| evidence pack regulatório | `CAA` / dono do reporte | por janela regulatória | prova existe, mas da janela errada | readiness de reporte | rebaixar aceitação de operação regulatória |
| backlog aging de fila crítica | `SMO` / dono da fila | semanal | fila muda e aging não é recalculado | throughput e capacidade reais | congelar discussão de staffing final |

## Sinais De Evidência Podre

- owner atual não reconhece o artefato como fonte viva
- data da última atualização não bate com a mudança operacional mais recente
- o artefato existe, mas ninguém consegue apontar onde foi usado para decidir algo
- o mesmo artefato contradiz incidentes, backlog ou jornada real
- há screenshot, mas não há trilha, source of truth ou owner

## Perguntas Críticas

- este artefato ainda prova o processo ou só prova que alguém já olhou isso um dia?
- o owner atual reconhece essa evidência como sua?
- a cadência do artefato bate com a velocidade da mudança do domínio?
- estamos tratando ausência de atualização como detalhe administrativo ou como risco estrutural?

## Leitura Crítica

- até aqui a thread estava forte em promoção de evidência, mas ainda não em decomposição de evidência
- isso melhora o modelo porque impede maturidade de vitrine
- o principal limite continua sendo calibrar janelas finas por empresa real

## Melhoria Sobre A Rodada Anterior

- antes o modelo sabia subir confiança; agora sabe quando a prova envelheceu
- isso torna a avaliação mais honesta e menos acumulativa por inércia
