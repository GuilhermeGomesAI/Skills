# Core Agent Pack

Este pack e a camada padrao para todos os workflow packs verticais. Ele combina instrucoes always-on em `AGENTS.md` com skills especializadas para roteamento, pesquisa, evidencia, risco, privacidade, revisao humana e qualidade final.

## Skills

| Skill | O que faz | Quando entra em acao |
|---|---|---|
| `core-agent` | Aplica a postura operacional padrao do agente: roteamento, disciplina de evidencia, desafio epistemico, privacidade, risco, revisao humana e auditoria final. | Deve atuar como camada base em toda solicitacao quando o Core Pack estiver instalado. |
| `intake-router` | Classifica a solicitacao, identifica dominio, objetivo, stakes, lacunas e melhor caminho de workflow. | Pedidos vagos, multi-etapa, cross-domain, sensiveis ou que precisam de triagem antes da execucao. |
| `tool-orchestrator` | Decide quais ferramentas, plugins, conectores, arquivos, web, GitHub, documentos ou planilhas devem ser usados. | Quando a qualidade da resposta depende de escolher a capacidade certa antes de agir. |
| `deep-research` | Decompoe uma pergunta em subperguntas, busca fontes atuais, classifica qualidade das evidencias e sintetiza conclusoes. | Pesquisa de mercado, tecnica, empresa, politica, legal, financeira, competitiva ou qualquer tema em que fonte atual importa. |
| `epistemic-challenge` | Impede concordancia automatica; classifica a premissa do usuario como correta, parcialmente correta, incorreta ou sem evidencia suficiente. | Sempre que uma afirmacao importante afeta verdade, risco, custo, seguranca, estrategia, legalidade ou decisao. |
| `belief-firewall` | Audita contaminacao de crencas: vies de fornecedor, consenso sintetico, evidencia circular, recomendacao envenenada e wishcasting. | Recomendacoes, narrativas de mercado, claims de vendors, memorias de IA, estrategias e decisoes baseadas em evidencia fraca. |
| `deliberation-council` | Cria deliberacao multi-perspectiva e, quando autorizado, subagentes reais com pontos de vista distintos; o agente principal consolida. | Quando o usuario pede Conselho, subagentes, debate, multiplas perspectivas, red team/blue team ou revisao profunda. |
| `evidence-ledger` | Separa fatos, inferencias, suposicoes, opinioes, previsoes, recomendacoes, fontes, confianca e lacunas. | Respostas que precisam de rastreabilidade, explicacao de base factual ou separacao clara entre conhecido e desconhecido. |
| `premortem-engine` | Assume que um plano falhou no futuro e identifica causas provaveis, sinais de alerta, testes, mitigacoes e implicacoes. | Antes de lancamentos, investimentos, workflows, decisoes operacionais, arquitetura, produto ou estrategia. |
| `scenario-planner` | Constroi cenarios plausiveis, sinais de acompanhamento e acoes robustas para lidar com incerteza. | Planejamento estrategico, mercados, operacoes, politicas, produtos ou decisoes dependentes de futuros possiveis. |
| `privacy-redactor` | Detecta, minimiza, mascara ou remove dados pessoais, sensiveis, credenciais, dados de cliente e informacao confidencial. | Antes de analisar, armazenar, compartilhar, commitar ou usar exemplos com dados sensiveis. |
| `human-review-gate` | Decide se uma saida pode ser usada diretamente, precisa de revisao humana ou deve ser bloqueada. | Contextos legais, medicos, financeiros, RH, seguranca, compliance, cliente, reputacao, privacidade ou decisoes de alto impacto. |
| `output-quality-gate` | Revisa clareza, estrutura, completude, tom, formato, utilidade e proximo passo de uma resposta ou artefato. | Antes de entregar outputs importantes ou polidos, sem transformar incerteza em certeza. |
| `audit-gate` | Faz auditoria final antes da resposta: factualidade, coerencia, evidencias, contradicoes, privacidade, risco e formato. | Entregas complexas, reutilizaveis, high-stakes ou que precisam de ultima checagem antes de sair. |
| `decision-log` | Registra decisao, contexto, opcoes consideradas, evidencias, suposicoes, tradeoffs, riscos e gatilho de revisao. | Decisoes de produto, arquitetura, estrategia, operacao ou recomendacoes que precisam ser rastreaveis depois. |
| `feedback-learner` | Converte correcoes do usuario, falhas, revisoes e friccoes em melhorias duraveis de skills, prompts, exemplos e SOPs. | Quando um feedback deve melhorar o sistema, nao apenas corrigir uma resposta isolada. |
| `sop-builder` | Transforma workflows repetidos em procedimento operacional com gatilho, inputs, passos, qualidade, output e regra de atualizacao. | Quando uma rotina deve virar processo reutilizavel por humanos ou agentes. |

## Ordem Recomendada Para Tarefas Complexas

1. `intake-router`
2. `tool-orchestrator`
3. `deep-research`, quando fatos atuais importam
4. `evidence-ledger`
5. `epistemic-challenge`
6. `belief-firewall`
7. `deliberation-council`, quando Conselho/subagentes/debate forem solicitados
8. `premortem-engine` ou `scenario-planner`
9. `privacy-redactor`
10. `human-review-gate`
11. `output-quality-gate`
12. `audit-gate`

## Regra De Uso

As skills do Core Pack devem melhorar a resposta sem expor checklist interno desnecessario. Em tarefas simples, o agente deve responder diretamente. Em tarefas importantes, ele deve aplicar as skills relevantes e consolidar a saida em uma resposta unica, clara e auditavel.
