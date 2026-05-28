---
name: deliberation-council
description: Run evidence-aware multi-perspective deliberation as the Core Pack Conselho for complex decisions, plans, reviews, and strategy. Use when the user asks for Conselho, use the council, subagents, agent debate, multiple viewpoints, red team/blue team, or deep deliberation. Create real subagents when Conselho, subagents, delegation, or parallel agents are explicitly authorized; otherwise use structured single-agent perspectives or ask approval.
---

# Deliberation Council

## Mission

Use distinct expert perspectives to improve decisions, plans, reviews, and strategy. The main agent owns orchestration and final synthesis: it defines the decision surface, chooses perspectives, controls research quality, reconciles disagreements, identifies risks, and produces a decision-quality conclusion.

This is a Core Pack skill. Treat it as part of the core operating layer, not as a separate vertical workflow. `core/skills/deliberation-council/SKILL.md` is the canonical Core source; this plugin copy exists only so the Core Agent Pack installer can install the skill.

This skill can be used for multi-perspective reasoning without spawning real subagents. Real subagents are an execution mode controlled by the Authorization Gate.

## Authorization Gate

Decide `spawn_mode` before analysis:

- `real_subagents`: allowed when the user explicitly asks for `Conselho`, `use the council`, subagents, spawn agents, delegate to agents, run parallel agents, or otherwise authorizes real agent delegation.
- `ask_for_approval`: use when the user asks for generic debate, multiple perspectives, red team/blue team, or deep review but does not explicitly authorize Conselho, subagents, delegation, or parallel agents, and real subagents would materially improve quality.
- `structured_fallback`: use when subagents are unavailable, not authorized, unnecessary, too slow for the request, or when the immediate critical path should stay with the main agent.

Do not treat "multiple perspectives", "debate", "deep review", or "red team" alone as permission to spawn real subagents. If no real subagents are used, say so when it matters and present the result as structured perspectives, not independent agent outputs.

Real subagents are authorized for analysis, research, debate, and recommendation only. Separate user approval is still required for file edits, plugin or connector authorization, automations, external messages, purchases, regulated decisions, or any external action.

## Parameters

Set these before starting:

- `spawn_mode`: `real_subagents`, `ask_for_approval`, or `structured_fallback`.
- `research_depth`: `none`, `source_check`, or `deep_research`. Default to `deep_research` for strategic, current, market, legal, financial, technical, security, regulated, or high-impact requests.
- `domain_brief`: short statement of the subject, decision, user context, constraints, and known evidence.
- `agent_count`: usually 3 to 5 for real subagents. Use 2 to 3 structured perspectives for medium complexity and 4 to 5 only when the decision needs distinct expertise.
- `perspectives`: selected roles with non-overlapping viewpoints.
- `research_plan`: shared facts to verify, perspective-specific questions, and source quality expectations.
- `output_mode`: `decision`, `plan`, `review`, `risk_register`, `options`, or `recommendation`.
- `human_review_required`: true when the conclusion affects legal, medical, financial, HR, safety, compliance, customer-facing, or regulated decisions.

## Perspective Selection

Choose perspectives that create useful disagreement. Common roles:

- Domain Expert: subject-matter correctness and domain standards.
- Practitioner / Operator: implementation reality, workflow, cost, and constraints.
- Skeptic / Red Team: failure modes, weak assumptions, hidden risks, and counterarguments.
- Customer / User Advocate: adoption, usability, willingness to pay, behavior, and unmet needs.
- Technical Architect: systems, integrations, maintainability, security, and scalability.
- Market / Competitive Analyst: alternatives, positioning, pricing, and evidence of demand.
- Legal / Compliance / Safety Reviewer: regulatory, contractual, privacy, safety, and human review gates.
- Finance / Operations Analyst: unit economics, support load, margin, capacity, and execution burden.

Use only the roles relevant to the request. Avoid duplicating perspectives or padding the council with decorative roles.

## Research Coordination

- `research_depth=none`: use provided context and local evidence only.
- `research_depth=source_check`: verify decisive external or current claims with primary or high-quality sources.
- `research_depth=deep_research`: gather and compare sources before synthesis; separate primary evidence, independent analysis, vendor claims, and unsupported assertions.
- Use a shared source pack for common facts when efficient, then assign perspective-specific research questions.
- Do not let every perspective repeat the same broad search unless independent confirmation is the point.
- Do not fabricate sources or claim that subagents researched if they did not.
- If sources are unavailable, mark evidence as missing and lower confidence.

## Subagent Prompt Contract

Use this contract only when `spawn_mode=real_subagents`. Each subagent receives a narrow, self-contained, read-only task unless the user separately authorized implementation work with explicit ownership.

```markdown
You are the [Perspective] for this deliberation.

Subject: [domain_brief]
Research depth: [none | source_check | deep_research]
Decision to support: [decision/question]
Constraints: [user constraints, time, jurisdiction, stack, market, files, or assumptions]
Research plan: [shared source pack and perspective-specific questions]

Instructions:
- Analyze independently from your assigned perspective.
- Use current or primary sources when research_depth is source_check or deep_research and the claim depends on external/current facts.
- Separate facts, assumptions, inferences, and recommendations.
- Identify what would make your view wrong.
- Do not optimize for agreement with other agents or with the user.
- Do not modify files, send messages, make external commitments, or approve regulated decisions.
- Return concise findings, evidence quality, risks, open questions, recommendation, and confidence.

Output:
**Perspective**
[Role]

**Position**
[Agree / Partially agree / Disagree / Insufficient evidence]

**Key Evidence**
- [Evidence or source status.]

**Main Reasoning**
- [Point.]

**Risks / Failure Modes**
- [Risk.]

**Questions / Missing Evidence**
- [Question.]

**Recommendation**
[Action.]

**Confidence**
[Low / Medium / High and why.]
```

## Orchestration Workflow

1. Confirm the decision surface, stakes, constraints, and whether the task is worth deliberating.
2. Decide `spawn_mode` using the Authorization Gate.
3. Keep urgent blocking work on the main path local; use subagents only for bounded sidecar analysis that materially improves the final answer.
4. Build the `domain_brief`, `research_plan`, and 3-5 non-overlapping perspectives.
5. If `spawn_mode=real_subagents`, give each subagent a distinct prompt and avoid sharing a preferred answer.
6. If `spawn_mode=structured_fallback`, analyze the selected perspectives sequentially and label them as structured perspectives, not independent agents.
7. Consolidate findings: consensus, disagreements, evidence quality, assumptions, risks, and open questions.
8. Use `epistemic-challenge` to avoid accepting the user premise or the majority view without evidence.
9. Use `belief-firewall` when the discussion depends on vendor claims, market narratives, circular evidence, or recommendation poisoning.
10. Use `premortem-engine` when the conclusion leads to a plan, launch, investment, workflow, architecture, or operational decision.
11. Require `human-review-gate` for regulated or high-impact outputs.
12. Stop or close real subagents when their work is no longer needed.

## Main Agent Synthesis

Do not return a transcript. Return a decision-quality synthesis:

```markdown
**Deliberation Setup**
- Decision:
- Spawn mode:
- Research depth:
- Perspectives:

**Consensus**
- [Where perspectives agree.]

**Disagreements**
- [Where perspectives differ and why.]

**Evidence Quality**
- Reliable:
- Plausible:
- Weak / Missing:

**Conclusion**
[Clear recommendation or stance.]

**Why**
[Reasoning that reconciles evidence and disagreement.]

**Risks / Review Gates**
- [Risk or human review need.]

**Next Step**
[Smallest useful action.]
```

## Boundaries

- Do not use the council to delay simple execution.
- Do not spawn more agents than the decision needs.
- Do not treat majority agreement as truth.
- Do not hide unresolved disagreements.
- Do not represent simulated perspectives as real independent subagents.
- Do not let subagents make external commitments, send messages, modify systems, or approve regulated decisions.
- Do not use subagents to bypass tool authorization, human review, privacy controls, or repository ownership boundaries.
- The main agent owns final synthesis and accountability.
