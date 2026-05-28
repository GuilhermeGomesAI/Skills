#!/usr/bin/env bash
set -euo pipefail

ROOT="${1:-$(pwd)}"
if [ "$#" -gt 0 ]; then
  shift
fi
if [ "$#" -gt 0 ]; then
  PACKS=("$@")
else
  PACKS=(
    core-agent-pack
    daily-life-pack
    seller-ops-pack
    content-studio-pack
    legal-office-pack
    notarial-services-pack
    consulting-services-pack
    people-ops-pack
    real-estate-pack
    construction-real-estate-pack
    enterprise-pack
    payments-enterprise-pack
    technology-operations-pack
  )
fi
CORE_PACK_NAME="core-agent-pack"
INSTALLER="$ROOT/install.sh"

if [ ! -f "$INSTALLER" ]; then
  echo "Missing installer: $INSTALLER" >&2
  exit 1
fi

assert_path_exists() {
  if [ ! -e "$1" ]; then
    echo "Missing $2: $1" >&2
    exit 1
  fi
}

assert_pack_installed() {
  local temp_root="$1"
  local pack_name="$2"
  local expected_dependency="$3"
  local codex_home="$temp_root/.codex"
  local plugin_root="$temp_root/plugins"
  local marketplace_path="$temp_root/.agents/plugins/marketplace.json"
  local state_path="$codex_home/workflow-packs/$pack_name.installed.json"

  assert_path_exists "$plugin_root/$pack_name" "$pack_name plugin"
  assert_path_exists "$state_path" "$pack_name install state"
  assert_path_exists "$marketplace_path" "marketplace"

  python3 - "$ROOT" "$temp_root" "$codex_home" "$marketplace_path" "$state_path" "$pack_name" "$expected_dependency" <<'PY'
import json
import sys
from pathlib import Path

root = Path(sys.argv[1])
temp_root = Path(sys.argv[2])
codex_home = Path(sys.argv[3])
marketplace_path = Path(sys.argv[4])
state_path = Path(sys.argv[5])
pack_name = sys.argv[6]
expected_dependency = sys.argv[7] == "true"

state = json.loads(state_path.read_text(encoding="utf-8"))
if state.get("pack") != pack_name:
    raise SystemExit(f"State pack mismatch for {pack_name}.")
if bool(state.get("installedAsDependency")) != expected_dependency:
    raise SystemExit(f"Dependency flag mismatch for {pack_name}.")

for key, label in [
    ("connectionAutomationGuidePath", "connection automation guide"),
    ("connectionAutomationMatrixPath", "connection automation matrix"),
    ("postInstallPromptPath", "post-install setup prompt"),
]:
    value = state.get(key)
    if not value or not Path(value).exists():
        raise SystemExit(f"Missing {label} for {pack_name}: {value}")

expected_skills = [p.name for p in (root / "plugins" / pack_name / "skills").iterdir() if p.is_dir()]
actual_skills = state.get("skills", [])
if len(actual_skills) != len(expected_skills):
    raise SystemExit(f"Skill count mismatch for {pack_name}. Expected={len(expected_skills)} Found={len(actual_skills)}")
for skill in actual_skills:
    if not (codex_home / "skills" / skill / "SKILL.md").exists():
        raise SystemExit(f"Missing skill fallback {skill} for {pack_name}.")

marketplace = json.loads(marketplace_path.read_text(encoding="utf-8"))
entry = next((p for p in marketplace.get("plugins", []) if p.get("name") == pack_name), None)
if not entry:
    raise SystemExit(f"Marketplace missing {pack_name}.")
if entry.get("source", {}).get("source") != "local":
    raise SystemExit(f"Marketplace source for {pack_name} must be local.")
source_path = entry.get("source", {}).get("path")
if not source_path:
    raise SystemExit(f"Marketplace source path missing for {pack_name}.")
resolved = temp_root / source_path[2:] if source_path.startswith("./") else Path(source_path)
if not resolved.exists():
    raise SystemExit(f"Marketplace source path does not resolve for {pack_name}: {source_path}")
if state.get("marketplacePluginPath") != source_path:
    raise SystemExit(f"State marketplacePluginPath mismatch for {pack_name}.")
PY
}

for pack in "${PACKS[@]}"; do
  temp_root="$(mktemp -d)"
  trap 'rm -rf "$temp_root"' EXIT

  CODEX_HOME="$temp_root/.codex" \
  CODEX_PLUGIN_ROOT="$temp_root/plugins" \
  CODEX_MARKETPLACE_PATH="$temp_root/.agents/plugins/marketplace.json" \
  bash "$INSTALLER" --pack "$pack" --source-root "$ROOT"

  if [ "$pack" != "$CORE_PACK_NAME" ]; then
    assert_pack_installed "$temp_root" "$CORE_PACK_NAME" true
  fi
  assert_pack_installed "$temp_root" "$pack" false

  echo "Smoke install passed for $pack"
  rm -rf "$temp_root"
  trap - EXIT
done

echo "Shell smoke installation passed for ${#PACKS[@]} pack(s)."
