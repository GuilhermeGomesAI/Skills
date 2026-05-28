#!/usr/bin/env bash
set -euo pipefail

ROOT="${1:-$(pwd)}"
PACK="${2:-core-agent-pack}"
REPOSITORY="${3:-rodrigopu/Workflow-Packs-for-Codex}"
REF="${4:-main}"
SOURCE_INSTALLER="$ROOT/install.sh"

if [ ! -f "$SOURCE_INSTALLER" ]; then
  echo "Missing installer: $SOURCE_INSTALLER" >&2
  exit 1
fi

assert_path_exists() {
  if [ ! -e "$1" ]; then
    echo "Missing $2: $1" >&2
    exit 1
  fi
}

temp_root="$(mktemp -d)"
cleanup() {
  rm -rf "$temp_root"
}
trap cleanup EXIT

installer_dir="$temp_root/installer"
codex_home="$temp_root/.codex"
plugin_root="$temp_root/plugins"
marketplace_path="$temp_root/.agents/plugins/marketplace.json"
mkdir -p "$installer_dir"
cp "$SOURCE_INSTALLER" "$installer_dir/install.sh"
chmod +x "$installer_dir/install.sh"

output_file="$temp_root/install-output.txt"
CODEX_HOME="$codex_home" \
CODEX_PLUGIN_ROOT="$plugin_root" \
CODEX_MARKETPLACE_PATH="$marketplace_path" \
bash "$installer_dir/install.sh" --pack "$PACK" --repo "$REPOSITORY" --ref "$REF" > "$output_file" 2>&1
cat "$output_file"

if ! grep -q "Cleaned temporary repository archive" "$output_file"; then
  echo "Remote installer did not report cleanup of the downloaded private repository archive." >&2
  exit 1
fi

state_path="$codex_home/workflow-packs/$PACK.installed.json"
assert_path_exists "$plugin_root/$PACK" "$PACK plugin"
assert_path_exists "$state_path" "$PACK install state"
assert_path_exists "$marketplace_path" "marketplace"

python3 - "$state_path" "$marketplace_path" "$PACK" "$REPOSITORY" "$REF" <<'PY'
import json
import os
import sys
from pathlib import Path

state_path = Path(sys.argv[1])
marketplace_path = Path(sys.argv[2])
pack = sys.argv[3]
repository = sys.argv[4]
ref = sys.argv[5]
state = json.loads(state_path.read_text(encoding="utf-8"))
if state.get("repository") != repository:
    raise SystemExit(f"State repository mismatch. Expected={repository} Found={state.get('repository')}")
if state.get("ref") != ref:
    raise SystemExit(f"State ref mismatch. Expected={ref} Found={state.get('ref')}")
for key in ["connectionAutomationGuidePath", "connectionAutomationMatrixPath", "postInstallPromptPath"]:
    value = state.get(key)
    if not value or not Path(value).exists():
        raise SystemExit(f"Missing state path {key}: {value}")
marketplace = json.loads(marketplace_path.read_text(encoding="utf-8"))
entry = next((p for p in marketplace.get("plugins", []) if p.get("name") == pack), None)
if not entry:
    raise SystemExit(f"Marketplace missing {pack}")
source_path = entry.get("source", {}).get("path")
if source_path != state.get("marketplacePluginPath"):
    raise SystemExit("Marketplace path and state marketplacePluginPath differ.")
if not Path(source_path).exists():
    raise SystemExit(f"Marketplace source path does not exist: {source_path}")

for token_name in ["GH_TOKEN", "GITHUB_TOKEN"]:
    token = os.environ.get(token_name)
    if not token:
        continue
    for path in [state_path, marketplace_path]:
        if token in path.read_text(encoding="utf-8"):
            raise SystemExit(f"Token leaked into {path}")
PY

echo "Private repository shell install smoke test passed for $PACK@$REF."
