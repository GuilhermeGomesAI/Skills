#!/usr/bin/env bash
set -euo pipefail

CORE_PACK_NAME="core-agent-pack"
PACK="core-agent-pack"
REPOSITORY="rodrigopu/Workflow-Packs-for-Codex"
REF="main"
SOURCE_ROOT=""
SKIP_SKILL_FALLBACK="0"
SKIP_MARKETPLACE="0"
SKIP_CORE_DEPENDENCY="0"

while [ "$#" -gt 0 ]; do
  case "$1" in
    --pack)
      PACK="$2"
      shift 2
      ;;
    --repo)
      REPOSITORY="$2"
      shift 2
      ;;
    --ref)
      REF="$2"
      shift 2
      ;;
    --source-root)
      SOURCE_ROOT="$2"
      shift 2
      ;;
    --skip-skill-fallback)
      SKIP_SKILL_FALLBACK="1"
      shift
      ;;
    --skip-marketplace)
      SKIP_MARKETPLACE="1"
      shift
      ;;
    --skip-core-dependency)
      SKIP_CORE_DEPENDENCY="1"
      shift
      ;;
    *)
      echo "Unknown argument: $1" >&2
      exit 2
      ;;
  esac
done

if ! command -v python3 >/dev/null 2>&1; then
  echo "python3 is required by the installer." >&2
  exit 1
fi

USER_HOME="${HOME:-$(python3 -c 'import os; print(os.path.expanduser("~"))')}"
CODEX_HOME="${CODEX_HOME:-$USER_HOME/.codex}"
PLUGIN_ROOT="${CODEX_PLUGIN_ROOT:-$USER_HOME/plugins}"
MARKETPLACE_PATH="${CODEX_MARKETPLACE_PATH:-$USER_HOME/.agents/plugins/marketplace.json}"
SKILLS_ROOT="$CODEX_HOME/skills"
INSTALL_STATE_ROOT="$CODEX_HOME/workflow-packs"
BACKUP_ROOT="$INSTALL_STATE_ROOT/backups/$(date +%Y%m%d-%H%M%S)"
INSTALLED_PACKS_FILE="$(mktemp)"
REPOSITORY_WORK_DIR_FILE="$(mktemp)"

cleanup_repository_archive() {
  if [ -f "$REPOSITORY_WORK_DIR_FILE" ]; then
    local work_dir
    work_dir="$(cat "$REPOSITORY_WORK_DIR_FILE" 2>/dev/null || true)"
    if [ -n "$work_dir" ] && [ -d "$work_dir" ]; then
      rm -rf "$work_dir"
      echo "Cleaned temporary repository archive."
    fi
    rm -f "$REPOSITORY_WORK_DIR_FILE"
  fi
  rm -f "$INSTALLED_PACKS_FILE"
}
trap cleanup_repository_archive EXIT

normalize_path() {
  python3 -c 'import os,sys; print(os.path.abspath(os.path.expanduser(sys.argv[1])))' "$1"
}

ensure_dir() {
  mkdir -p "$1"
}

marketplace_plugin_path() {
  local pack_name="$1"
  local plugin_target="$2"
  local default_plugin_root
  local current_plugin_root
  default_plugin_root="$(normalize_path "$USER_HOME/plugins")"
  current_plugin_root="$(normalize_path "$PLUGIN_ROOT")"
  if [ "$current_plugin_root" = "$default_plugin_root" ]; then
    printf './plugins/%s\n' "$pack_name"
  else
    normalize_path "$plugin_target"
  fi
}

assert_child_path() {
  local target
  local root
  target="$(normalize_path "$1")"
  root="$(normalize_path "$2")"
  case "$target" in
    "$root"|"$root"/*) ;;
    *)
      echo "Refusing to write outside allowed root. Target=$target Root=$root" >&2
      exit 1
      ;;
  esac
}

backup_existing_path() {
  local path="$1"
  if [ ! -e "$path" ]; then
    return 0
  fi

  ensure_dir "$BACKUP_ROOT"
  local leaf
  local backup
  leaf="$(basename "$path")"
  backup="$BACKUP_ROOT/$leaf"
  if [ -e "$backup" ]; then
    backup="$BACKUP_ROOT/$leaf-$(python3 -c 'import uuid; print(uuid.uuid4().hex)')"
  fi
  cp -R "$path" "$backup"
}

copy_clean() {
  local source="$1"
  local target="$2"
  local allowed_root="$3"

  assert_child_path "$target" "$allowed_root"
  if [ ! -e "$source" ]; then
    echo "Missing source path: $source" >&2
    exit 1
  fi

  backup_existing_path "$target"
  rm -rf "$target"
  mkdir -p "$(dirname "$target")"
  cp -R "$source" "$target"
}

write_post_install_prompt() {
  local pack_name="$1"
  local guide_path="$2"
  local matrix_path="$3"
  local prompt_path="$4"

  cat > "$prompt_path" <<EOF
# Post-Install Setup: $pack_name

After restarting Codex, run this setup request:

\`\`\`
Use the installed $pack_name workflow pack. Read the connection guide at $guide_path and the machine-readable matrix at $matrix_path. Identify the smallest connector/plugin set that improves my actual workflow, explain benefit, data touched, and fallback for each item, ask approval before requesting any connection, and propose automations as drafts only.
\`\`\`

Rules:

- Do not connect tools without explicit approval.
- Do not create, modify, or schedule automations without explicit approval.
- For regulated or high-risk work, keep human review before external actions or conclusions.
EOF
}

get_github_token() {
  if [ -n "${GH_TOKEN:-}" ]; then
    printf '%s' "$GH_TOKEN"
    return 0
  fi
  if [ -n "${GITHUB_TOKEN:-}" ]; then
    printf '%s' "$GITHUB_TOKEN"
    return 0
  fi
  if command -v gh >/dev/null 2>&1; then
    gh auth token 2>/dev/null || true
  fi
}

download_repository_archive() {
  if ! command -v curl >/dev/null 2>&1; then
    echo "curl is required to download the repository archive." >&2
    exit 1
  fi
  if ! command -v unzip >/dev/null 2>&1; then
    echo "unzip is required to extract the repository archive." >&2
    exit 1
  fi

  local work_dir
  local zip_path
  local extract_path
  local token
  work_dir="$(mktemp -d)"
  printf '%s\n' "$work_dir" > "$REPOSITORY_WORK_DIR_FILE"
  zip_path="$work_dir/repo.zip"
  extract_path="$work_dir/repo"
  token="$(get_github_token)"

  local auth_args=()
  if [ -n "$token" ]; then
    auth_args=(-H "Authorization: Bearer $token")
  fi

  if ! curl -fsSL -H "User-Agent: workflow-packs-for-codex-installer" -H "Accept: application/vnd.github+json" "${auth_args[@]}" -o "$zip_path" "https://api.github.com/repos/$REPOSITORY/zipball/$REF"; then
    echo "Could not download $REPOSITORY@$REF. For private repos, run 'gh auth login' first or set GH_TOKEN/GITHUB_TOKEN with repo access." >&2
    exit 1
  fi

  mkdir -p "$extract_path"
  unzip -q "$zip_path" -d "$extract_path"
  find "$extract_path" -mindepth 1 -maxdepth 1 -type d | head -n 1
}

resolve_source_root() {
  if [ -n "$SOURCE_ROOT" ]; then
    normalize_path "$SOURCE_ROOT"
    return 0
  fi

  local script_dir
  script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  if [ -d "$script_dir/plugins/$PACK" ]; then
    printf '%s\n' "$script_dir"
    return 0
  fi

  download_repository_archive
}

install_workflow_pack() {
  local pack_name="$1"
  local as_dependency="${2:-0}"
  local pack_path="$ROOT/plugins/$pack_name"
  local manifest_path="$pack_path/.codex-plugin/plugin.json"
  local skills_path="$pack_path/skills"

  if [ ! -f "$manifest_path" ]; then
    echo "Pack manifest not found: $manifest_path" >&2
    exit 1
  fi
  if [ ! -d "$skills_path" ]; then
    echo "Pack skills folder not found: $skills_path" >&2
    exit 1
  fi

  local manifest_name
  manifest_name="$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1], encoding="utf-8"))["name"])' "$manifest_path")"
  if [ "$manifest_name" != "$pack_name" ]; then
    echo "Pack name mismatch. Requested '$pack_name' but manifest says '$manifest_name'." >&2
    exit 1
  fi

  local category
  category="$(python3 -c 'import json,sys; data=json.load(open(sys.argv[1], encoding="utf-8")); print(data.get("interface", {}).get("category", "Productivity"))' "$manifest_path")"
  local installation_policy="AVAILABLE"
  if [ "$pack_name" = "$CORE_PACK_NAME" ]; then
    installation_policy="INSTALLED_BY_DEFAULT"
  fi

  local plugin_target="$PLUGIN_ROOT/$pack_name"
  if [ "$as_dependency" = "1" ]; then
    echo "Installing required dependency $pack_name to $plugin_target"
  else
    echo "Installing plugin $pack_name to $plugin_target"
  fi
  copy_clean "$pack_path" "$plugin_target" "$PLUGIN_ROOT"

  local guide_path="$plugin_target/shared/connection-automation-guide.md"
  local matrix_source_path="$ROOT/quality/connection-automation-matrix.json"
  local matrix_target_path="$plugin_target/quality/connection-automation-matrix.json"
  if [ -f "$matrix_source_path" ]; then
    mkdir -p "$(dirname "$matrix_target_path")"
    cp "$matrix_source_path" "$matrix_target_path"
  else
    echo "Warning: connection automation matrix not found at $matrix_source_path. Post-install setup will fall back to the guide only." >&2
  fi
  local post_install_prompt_path="$INSTALL_STATE_ROOT/$pack_name.post-install.md"
  write_post_install_prompt "$pack_name" "$guide_path" "$matrix_target_path" "$post_install_prompt_path"

  local installed_skills_file
  installed_skills_file="$(mktemp)"
  if [ "$SKIP_SKILL_FALLBACK" != "1" ]; then
    find "$skills_path" -mindepth 1 -maxdepth 1 -type d | while read -r skill_dir; do
      skill_name="$(basename "$skill_dir")"
      skill_target="$SKILLS_ROOT/$skill_name"
      echo "Installing skill fallback $skill_name to $skill_target"
      copy_clean "$skill_dir" "$skill_target" "$SKILLS_ROOT"
      printf '%s\n' "$skill_name" >> "$installed_skills_file"
    done
  fi

  local marketplace_plugin_path_value
  marketplace_plugin_path_value="$(marketplace_plugin_path "$pack_name" "$plugin_target")"
  if [ "$SKIP_MARKETPLACE" != "1" ]; then
    ensure_dir "$(dirname "$MARKETPLACE_PATH")"
    export MARKETPLACE_PATH PACK_NAME="$pack_name" CATEGORY="$category" INSTALLATION_POLICY="$installation_policy" MARKETPLACE_PLUGIN_PATH="$marketplace_plugin_path_value"
    python3 - <<'PY'
import json
import os
from pathlib import Path

path = Path(os.environ["MARKETPLACE_PATH"])
pack = os.environ["PACK_NAME"]
category = os.environ.get("CATEGORY") or "Productivity"
installation = os.environ.get("INSTALLATION_POLICY") or "AVAILABLE"
plugin_path = os.environ["MARKETPLACE_PLUGIN_PATH"]

if path.exists():
    data = json.loads(path.read_text(encoding="utf-8"))
else:
    data = {
        "name": "workflow-packs-for-codex",
        "interface": {"displayName": "Workflow Packs for Codex"},
        "plugins": [],
    }

data.setdefault("name", "workflow-packs-for-codex")
data.setdefault("interface", {"displayName": "Workflow Packs for Codex"})
plugins = [p for p in data.get("plugins", []) if p.get("name") != pack]
plugins.append({
    "name": pack,
    "source": {"source": "local", "path": plugin_path},
    "policy": {"installation": installation, "authentication": "ON_INSTALL"},
    "category": category,
})
data["plugins"] = plugins
path.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
PY
    echo "Registered marketplace entry for $pack_name at $MARKETPLACE_PATH"
  fi

  local state_path="$INSTALL_STATE_ROOT/$pack_name.installed.json"
  export STATE_PATH="$state_path" PACK_NAME="$pack_name" REPOSITORY REF PLUGIN_TARGET="$plugin_target" CODEX_HOME MARKETPLACE_PATH SKIP_SKILL_FALLBACK INSTALLED_SKILLS_FILE="$installed_skills_file" AS_DEPENDENCY="$as_dependency" GUIDE_PATH="$guide_path" MATRIX_PATH="$matrix_target_path" POST_INSTALL_PROMPT_PATH="$post_install_prompt_path" MARKETPLACE_PLUGIN_PATH="$marketplace_plugin_path_value"
  python3 - <<'PY'
import json
import os
from datetime import datetime, timezone
from pathlib import Path

skills_file = Path(os.environ["INSTALLED_SKILLS_FILE"])
skills = []
if skills_file.exists():
    skills = [line.strip() for line in skills_file.read_text(encoding="utf-8").splitlines() if line.strip()]

state = {
    "pack": os.environ["PACK_NAME"],
    "repository": os.environ["REPOSITORY"],
    "ref": os.environ["REF"],
    "installedAt": datetime.now(timezone.utc).isoformat(),
    "pluginPath": os.environ["PLUGIN_TARGET"],
    "codexHome": os.environ["CODEX_HOME"],
    "marketplacePath": os.environ["MARKETPLACE_PATH"],
    "marketplacePluginPath": os.environ["MARKETPLACE_PLUGIN_PATH"],
    "installedAsDependency": os.environ.get("AS_DEPENDENCY") == "1",
    "skillFallbackInstalled": os.environ.get("SKIP_SKILL_FALLBACK") != "1",
    "skills": skills,
    "connectionAutomationGuidePath": os.environ["GUIDE_PATH"],
    "connectionAutomationMatrixPath": os.environ["MATRIX_PATH"],
    "postInstallPromptPath": os.environ["POST_INSTALL_PROMPT_PATH"],
}
Path(os.environ["STATE_PATH"]).write_text(json.dumps(state, indent=2) + "\n", encoding="utf-8")
PY
  printf '%s\n' "$pack_name" >> "$INSTALLED_PACKS_FILE"
  echo "Install state for $pack_name: $state_path"
  echo "Post-install setup prompt for $pack_name: $post_install_prompt_path"
}

ROOT="$(resolve_source_root)"

ensure_dir "$CODEX_HOME"
ensure_dir "$PLUGIN_ROOT"
ensure_dir "$SKILLS_ROOT"
ensure_dir "$INSTALL_STATE_ROOT"

if [ "$PACK" != "$CORE_PACK_NAME" ] && [ "$SKIP_CORE_DEPENDENCY" != "1" ]; then
  echo "Core dependency enabled: installing $CORE_PACK_NAME before $PACK."
  install_workflow_pack "$CORE_PACK_NAME" "1"
elif [ "$PACK" != "$CORE_PACK_NAME" ]; then
  echo "Warning: skipping core dependency. Vertical packs are designed to run with $CORE_PACK_NAME installed." >&2
fi

install_workflow_pack "$PACK" "0"

echo ""
echo "Installed pack(s): $(paste -sd ', ' "$INSTALLED_PACKS_FILE")"
echo "Restart Codex to pick up new plugins and skills, then run the generated post-install setup prompt."
if [ -d "$BACKUP_ROOT" ]; then
  echo "Backup created: $BACKUP_ROOT"
fi
