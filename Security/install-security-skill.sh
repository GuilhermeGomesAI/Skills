#!/usr/bin/env sh
set -eu

agent="all"
scope="global"
project_root="$(pwd)"

while [ "$#" -gt 0 ]; do
  case "$1" in
    --agent)
      agent=$(printf '%s' "$2" | tr '[:upper:]' '[:lower:]' | tr -d '[:space:]')
      shift 2
      ;;
    --scope)
      scope=$(printf '%s' "$2" | tr '[:upper:]' '[:lower:]' | tr -d '[:space:]')
      shift 2
      ;;
    --project-root)
      project_root="$2"
      shift 2
      ;;
    *)
      echo "Unknown argument: $1" >&2
      exit 2
      ;;
  esac
done

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
skill_name="npm-supply-chain-guard"
skill_source="$script_dir/$skill_name"

if [ ! -f "$skill_source/SKILL.md" ]; then
  echo "Skill source not found: $skill_source" >&2
  exit 2
fi

validate_agents() {
  old_ifs=$IFS
  IFS=,
  for name in $agent; do
    case "$name" in
      all|codex|claude|antigravity) ;;
      *)
        echo "Invalid agent: $name. Use one or more of: all, codex, claude, antigravity." >&2
        IFS=$old_ifs
        exit 2
        ;;
    esac
  done
  IFS=$old_ifs
}

copy_skill() {
  target_parent="$1"
  target_path="$target_parent/$skill_name"
  mkdir -p "$target_parent"
  rm -rf "$target_path"
  cp -R "$skill_source" "$target_parent/"
  printf ' - %s\n' "$target_path"
}

contains_agent() {
  case ",$agent," in
    *",$1,"*|*,all,*) return 0 ;;
    *) return 1 ;;
  esac
}

warn_node_if_missing() {
  if ! command -v node >/dev/null 2>&1; then
    echo "Warning: Node.js was not found on PATH. The skill is installed, but scanner scripts require Node.js 18 or newer to run." >&2
  fi
}

validate_agents

echo "Installed $skill_name to:"

if [ "$scope" = "global" ]; then
  if contains_agent codex; then
    codex_home="${CODEX_HOME:-$HOME/.codex}"
    copy_skill "$codex_home/skills"
  fi
  if contains_agent claude; then
    copy_skill "$HOME/.claude/skills"
  fi
  if contains_agent antigravity; then
    copy_skill "$HOME/.gemini/antigravity/skills"
  fi
elif [ "$scope" = "project" ]; then
  if contains_agent codex; then
    echo "Codex project-local skill discovery is not assumed; install Codex globally instead." >&2
    exit 2
  fi
  if contains_agent claude; then
    copy_skill "$project_root/.claude/skills"
  fi
  if contains_agent antigravity; then
    copy_skill "$project_root/.agents/skills"
  fi
else
  echo "Invalid scope: $scope" >&2
  exit 2
fi

warn_node_if_missing
