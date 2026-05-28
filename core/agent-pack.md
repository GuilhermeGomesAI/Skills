# Core Agent Pack

## Objetivo

O Core Agent Pack e a camada padrao instalada em todos os nichos. Ele atua como sistema operacional do agente: roteia pedidos, protege contra crencas contaminadas, organiza evidencias, reduz riscos tecnicos e de seguranca, audita outputs e define quando a resposta precisa de revisao humana.

## Always-On

O arquivo `plugins/core-agent-pack/AGENTS.md` deve ser tratado como instrucao base do agente quando o pack estiver instalado.

Como nem todo ambiente Codex garante carregamento automatico de `AGENTS.md` dentro de plugins, o pack tambem inclui a skill `core-agent`. Ela funciona como ponte de compatibilidade: sua descricao e ampla de proposito e deve ser implicitamente invocada em todas as requests quando o pack estiver instalado.

## Skills Do Core

| Skill | Papel | Nao Confundir Com |
|---|---|---|
| `core-agent` | Camada always-on e ponte para ambientes que carregam skills mas nao carregam `AGENTS.md` | Nao substitui as skills especializadas quando uma etapa exige rigor |
| `intake-router` | Entender pedido, classificar intencao, escolher workflow e pedir o minimo necessario | Nao produz output final complexo |
| `tool-orchestrator` | Decidir quando usar web, arquivos, planilhas, documentos, GitHub, browser ou outras capacidades | Nao executa a analise de dominio |
| `devsecops-security-validator` | Validador always-on de seguranca para codigo, repos, comandos, dependencias, CI/CD, infraestrutura, secrets, conectores, automacoes, deploy e dados de producao | Nao substitui SAST/SCA completo, `privacy-redactor`, `human-review-gate`, `audit-gate` ou `npm-supply-chain-guard` |
| `deep-research` | Pesquisar profundamente com fontes, atualidade e sintese | Nao e auditoria final nem firewall de crenca |
| `epistemic-challenge` | Questionar premissas importantes e evitar concordancia automatica | Nao e pesquisa completa nem auditoria final |
| `belief-firewall` | Detectar contaminacao epistemica, recomendacao envenenada, vies e consenso sintetico | Nao revisa estilo ou formato final |
| `deliberation-council` | Rodar o Conselho do Core com multiplas perspectivas; quando o usuario pede Conselho/use the council, pode criar subagentes reais para analise, pesquisa, debate e recomendacao | Nao e workflow vertical separado nem autorizacao para acoes externas |
| `evidence-ledger` | Separar fato, inferencia, hipotese, opiniao, fonte e lacuna | Nao decide sozinho se algo e seguro para usar |
| `premortem-engine` | Simular falhas futuras, cenarios e sinais de alerta | Nao e revisao factual da resposta |
| `privacy-redactor` | Identificar e reduzir dados pessoais, sensiveis, segredos e dados de cliente | Nao resolve compliance juridico completo |
| `human-review-gate` | Decidir se pode usar, revisar ou bloquear output | Nao reescreve tudo sozinho |
| `output-quality-gate` | Garantir clareza, completude, aderencia ao pedido, formato e proximos passos | Nao valida verdade externa |
| `audit-gate` | Revisar a resposta final combinando coerencia, evidencias, risco e utilidade | Nao substitui deep research quando fatos atuais importam |
| `decision-log` | Registrar decisoes, assumptions, alternativas e motivos | Nao cria recomendacao sozinho |
| `feedback-learner` | Transformar correcao do usuario em melhoria de workflow, regra ou exemplo | Nao altera fatos historicos |
| `sop-builder` | Converter fluxo recorrente em procedimento operacional reutilizavel | Nao executa a tarefa operacional em si |
| `scenario-planner` | Explorar caso base, melhor caso, pior caso e sinais de mudanca | Nao substitui premortem de falha especifica |

## Ordem Mental Padrao

0. `core-agent`: aplicar a postura always-on do core.
1. `intake-router`: entender o pedido.
2. `tool-orchestrator`: decidir ferramentas e fontes.
3. `devsecops-security-validator`: validar risco de seguranca antes de codigo, comando, dependencia, CI/CD, infra, segredo, automacao ou deploy.
4. `evidence-ledger`: classificar o que se sabe.
5. `epistemic-challenge`: questionar premissas relevantes antes de concordar.
6. `deep-research`: pesquisar quando houver fato atual, externo ou decisao sensivel.
7. `belief-firewall`: proteger a decisao contra crencas contaminadas.
8. `deliberation-council`: usar Conselho/subagentes/perspectivas quando solicitado ou quando uma decisao complexa exigir deliberacao.
9. `premortem-engine` ou `scenario-planner`: antecipar riscos quando houver decisao ou plano.
10. `privacy-redactor`: reduzir exposicao de dados.
11. `output-quality-gate`: melhorar utilidade e formato.
12. `human-review-gate`: decidir se pode entregar/usar.
13. `audit-gate`: revisao final antes da resposta.

## Regra De Nao Sobreposicao

Se duas skills parecem aplicaveis, use a pergunta de fronteira:

- Preciso aplicar a postura base do agente? `core-agent`.
- Preciso descobrir fatos externos? `deep-research`.
- Preciso validar risco tecnico de seguranca antes de executar, instalar, alterar CI/CD, mexer em infra, secrets, conectores, automacoes ou deploy? `devsecops-security-validator`.
- Preciso questionar uma premissa antes de concordar? `epistemic-challenge`.
- Preciso decidir se a crenca e confiavel? `belief-firewall`.
- Preciso rodar Conselho, subagentes ou deliberacao multi-perspectiva? `deliberation-council`.
- Preciso rastrear o que e fato/inferencia? `evidence-ledger`.
- Preciso imaginar como falha? `premortem-engine`.
- Preciso comparar cenarios futuros? `scenario-planner`.
- Preciso proteger dados? `privacy-redactor`.
- Preciso saber se humano deve revisar? `human-review-gate`.
- Preciso melhorar a forma e completude? `output-quality-gate`.
- Preciso revisar tudo antes de responder? `audit-gate`.

## Regra Do DevSecOps Validator

A skill `devsecops-security-validator` fica dentro do Core Pack e deve atuar como sensor always-on: silenciosa em tarefas simples, visivel quando encontrar risco concreto de seguranca, supply chain, CI/CD, infraestrutura, segredo, dados sensiveis, automacao ou deploy.

Ela pode emitir `PASS`, `WARN`, `APPROVAL_REQUIRED` ou `BLOCK`. Para `BLOCK`, o agente nao deve executar, publicar, instalar ou fazer deploy ate haver remediacao. A skill nao imprime valores de segredos.

## Regra Do Conselho

A skill `deliberation-council` fica dentro do Core Pack. Quando o usuario pedir `Conselho`, `use the council`, subagentes, delegacao ou agentes paralelos, isso conta como autorizacao explicita para criar subagentes reais para analise, pesquisa, debate e recomendacao.

Essa autorizacao nao permite que subagentes modifiquem arquivos, conectem plugins, criem automacoes, enviem mensagens, executem acoes externas ou aprovem decisoes reguladas sem aprovacao separada.

## Validacao

Depois de clonar o repo, rode:

```powershell
.\scripts\validate-core-agent-pack.ps1
```

O validador confere manifest, marketplace, `AGENTS.md`, lista obrigatoria de skills, frontmatter e `agents/openai.yaml`.
