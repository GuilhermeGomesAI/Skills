# Security Skill Pack

Multi-agent security skills for local, non-invasive repository and coding-agent protection.

## Included Skills

- `npm-supply-chain-guard`: Threat Guard for Codex, Claude Code, and Google Antigravity sessions. It scans prompt-injection surfaces, package scripts, CI, MCP/config files, secret exposure, and npm-family supply-chain indicators before risky execution.

## Supported Agents

| Agent | Global install path | Project install path |
| --- | --- | --- |
| Codex | `~/.codex/skills/npm-supply-chain-guard` or `$CODEX_HOME/skills/npm-supply-chain-guard` | Use global install |
| Claude Code | `~/.claude/skills/npm-supply-chain-guard` | `.claude/skills/npm-supply-chain-guard` |
| Antigravity | `~/.gemini/antigravity/skills/npm-supply-chain-guard` | `.agents/skills/npm-supply-chain-guard` |

## Install

Prerequisite for running the scanners after installation: Node.js 18 or newer available as `node`.

From this repository root, install globally for all supported agents:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\Security\install-security-skill.ps1 -Agent all -Scope global
```

```sh
sh ./Security/install-security-skill.sh --agent all --scope global
```

Install only for one agent:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\Security\install-security-skill.ps1 -Agent codex
powershell -NoProfile -ExecutionPolicy Bypass -File .\Security\install-security-skill.ps1 -Agent claude
powershell -NoProfile -ExecutionPolicy Bypass -File .\Security\install-security-skill.ps1 -Agent antigravity
```

Install project-local copies for Claude Code and Antigravity:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\Security\install-security-skill.ps1 -Agent claude,antigravity -Scope project -ProjectRoot C:\path\to\repo
```

```sh
sh ./Security/install-security-skill.sh --agent claude,antigravity --scope project --project-root /path/to/repo
```

## Quick Check

```sh
node ~/.codex/skills/npm-supply-chain-guard/scripts/codex-threat-check.mjs --root /path/to/repo
node ~/.codex/skills/npm-supply-chain-guard/scripts/npm-supply-chain-check.mjs --root /path/to/repo
```

For Claude Code, invoke `/npm-supply-chain-guard` or let Claude auto-select the skill from its description. For Antigravity, start a Project containing the workspace or install the skill globally, then ask it to run `npm-supply-chain-guard` before installs, package scripts, MCP changes, or untrusted repo work.
