# Core Agent Pack

O Core Agent Pack e a camada padrao usada por todos os workflow packs verticais. Ele define o comportamento base do agente para trabalhar com mais rigor: entender melhor o pedido, escolher ferramentas, pesquisar quando necessario, desafiar premissas fracas, proteger dados sensiveis, validar riscos tecnicos de seguranca, avaliar riscos operacionais, exigir revisao humana em contextos criticos e auditar a resposta final.

## Skills Do Core

| Skill | Funcao |
|---|---|
| `core-agent` | Camada always-on do agente. Aplica roteamento, disciplina de evidencia, seguranca, privacidade, risco, revisao humana e auditoria final em toda solicitacao relevante. |
| `intake-router` | Classifica pedidos vagos ou complexos, identifica dominio, objetivo, stakes, lacunas e melhor caminho de execucao. |
| `tool-orchestrator` | Decide quais ferramentas, plugins, conectores, arquivos, web, GitHub, documentos ou planilhas devem ser usados. |
| `devsecops-security-validator` | Validador always-on de seguranca para codigo, repos, comandos, dependencias, CI/CD, infraestrutura, secrets, conectores, automacoes, deploy e dados de producao. |
| `deep-research` | Faz pesquisa profunda com decomposicao da pergunta, fontes atuais, qualidade da evidencia, contradicoes, lacunas e implicacoes. |
| `epistemic-challenge` | Impede concordancia automatica. Questiona premissas importantes e decide se deve concordar, discordar, qualificar ou pedir evidencia. |
| `belief-firewall` | Protege decisoes contra vies de fornecedor, evidencia circular, consenso sintetico, recommendation poisoning e claims fracos. |
| [`deliberation-council`](./skills/deliberation-council/SKILL.md) | Skill de Conselho do Core. Usa multiplas perspectivas e, quando o usuario pede Conselho/use the council, cria subagentes reais para debater e consolidar uma conclusao. |
| `evidence-ledger` | Separa fatos, inferencias, suposicoes, previsoes, recomendacoes, fontes, confianca e lacunas de evidencia. |
| `premortem-engine` | Assume que um plano falhou no futuro e identifica causas provaveis, sinais de alerta, testes, mitigacoes e implicacoes. |
| `scenario-planner` | Compara futuros plausiveis, sinais de acompanhamento, acoes robustas e gatilhos para adiar decisoes. |
| `privacy-redactor` | Detecta e minimiza dados pessoais, sensiveis, credenciais, dados de cliente e informacoes confidenciais. |
| `human-review-gate` | Decide se uma saida pode ser usada diretamente, precisa de revisao humana ou deve ser bloqueada. |
| `output-quality-gate` | Revisa clareza, estrutura, completude, formato, utilidade e proximo passo de uma resposta ou artefato. |
| `audit-gate` | Faz a revisao final antes da resposta: factualidade, coerencia, evidencias, contradicoes, seguranca, privacidade, risco e formato. |
| `decision-log` | Registra decisoes importantes com contexto, opcoes consideradas, evidencias, suposicoes, tradeoffs, riscos e gatilho de revisao. |
| `feedback-learner` | Transforma correcoes, falhas e feedback do usuario em melhorias duraveis para skills, prompts, exemplos e SOPs. |
| `sop-builder` | Converte workflows repetidos em procedimentos reutilizaveis com gatilho, inputs, passos, qualidade, output e regra de atualizacao. |

## Conselho Dentro Do Core

A skill de Conselho fica dentro do Core em:

`core/skills/deliberation-council/SKILL.md`

Ela deve ser tratada como parte do Core Agent Pack, nao como workflow vertical separado. Qualquer copia em `plugins/core-agent-pack/skills/deliberation-council/` existe apenas para empacotamento e instalacao do Core Pack.

## Ordem Recomendada Em Tarefas Complexas

1. `intake-router`
2. `tool-orchestrator`
3. `devsecops-security-validator`, quando houver codigo, comando, dependencia, CI/CD, infra, segredo, automacao, deploy ou dado de producao
4. `deep-research`, quando fatos atuais importam
5. `evidence-ledger`
6. `epistemic-challenge`
7. `belief-firewall`
8. `deliberation-council`, quando Conselho/subagentes/debate forem solicitados
9. `premortem-engine` ou `scenario-planner`
10. `privacy-redactor`
11. `human-review-gate`
12. `output-quality-gate`
13. `audit-gate`

## Regra De Uso

O Core Pack deve atuar como uma camada de qualidade, nao como burocracia. Em tarefas simples, o agente responde diretamente. Em tarefas importantes, ele aplica as skills relevantes e entrega uma resposta unica, clara, auditavel e com revisao humana quando necessario.
