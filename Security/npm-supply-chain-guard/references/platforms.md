# Platform Compatibility

## Codex

- Global skill path: `~/.codex/skills/npm-supply-chain-guard`.
- If `CODEX_HOME` is set, use `$CODEX_HOME/skills/npm-supply-chain-guard`.
- Codex discovers the skill from `SKILL.md` frontmatter and loads the body when the request matches the description.

## Claude Code

- Global skill path: `~/.claude/skills/npm-supply-chain-guard`.
- Project skill path: `.claude/skills/npm-supply-chain-guard`.
- Invoke directly with `/npm-supply-chain-guard` or let Claude load it automatically.
- When invoking scripts from inside Claude Code, prefer `${CLAUDE_SKILL_DIR}/scripts/...` if the variable is available; otherwise resolve the installed skill folder explicitly.

## Antigravity

- Global skill path: `~/.gemini/antigravity/skills/npm-supply-chain-guard`.
- Project skill path: `.agents/skills/npm-supply-chain-guard`.
- Legacy `.agent/skills` may still be present in older workspaces, but `.agents/skills` is the preferred project path.
- Antigravity Projects restrict agent file access to Project folders by default. Install project-local skills inside the Project folder or grant access deliberately before scanning external paths.

## Cross-Agent Rules

- Keep this skill as a plain Agent Skills folder: `SKILL.md`, `scripts/`, `references/`, and optional agent metadata.
- Do not rely on one agent's proprietary path variable in shared instructions.
- Always run scanner scripts by absolute path when the current working directory is uncertain.
- Do not add package installs, postinstall hooks, or auto-executing lifecycle behavior to make the skill portable.
