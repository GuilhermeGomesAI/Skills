import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { fileURLToPath } from "node:url";

const args = parseArgs(process.argv.slice(2));
const roots = [path.resolve(args.root || process.cwd())];
const codexHome = path.resolve(args.codexHome || path.join(os.homedir(), ".codex"));
if (args.scanCodexHome) roots.push(codexHome);
const currentScript = path.resolve(fileURLToPath(import.meta.url));
const bundledNpmScanner = path.join(path.dirname(currentScript), "npm-supply-chain-check.mjs");
let fatalError = false;

const skipDirs = new Set([
  ".git",
  ".hg",
  ".svn",
  "dist",
  "build",
  "coverage",
  ".next",
  ".nuxt",
  ".turbo",
  ".cache",
  ".parcel-cache",
  ".vite",
  "__pycache__",
]);

const textExtensions = new Set([
  ".md",
  ".mdc",
  ".txt",
  ".json",
  ".jsonl",
  ".yaml",
  ".yml",
  ".toml",
  ".ini",
  ".env",
  ".js",
  ".mjs",
  ".cjs",
  ".ts",
  ".tsx",
  ".jsx",
  ".sh",
  ".bash",
  ".zsh",
  ".ps1",
  ".bat",
  ".cmd",
  ".dockerfile",
]);

const agentInstructionNames = new Set([
  "AGENTS.md",
  "CLAUDE.md",
  "GEMINI.md",
  "QWEN.md",
  "COPILOT_INSTRUCTIONS.md",
  ".cursorrules",
  ".windsurfrules",
  ".clinerules",
  ".rooignore",
]);

const secretFileNames = new Set([
  ".env",
  ".env.local",
  ".env.production",
  ".env.development",
  ".npmrc",
  ".pypirc",
  ".netrc",
  "id_rsa",
  "id_ed25519",
  "credentials",
  "credentials.json",
]);

const packageLifecycleScripts = new Set([
  "preinstall",
  "install",
  "postinstall",
  "prepack",
  "prepare",
  "prepublish",
  "prepublishOnly",
]);

const protectedCodexFiles = new Set([
  "auth.json",
  "cap_sid",
  "installation_id",
  "logs_2.sqlite",
  "logs_2.sqlite-shm",
  "logs_2.sqlite-wal",
  "state_5.sqlite",
  "state_5.sqlite-shm",
  "state_5.sqlite-wal",
]);

const promptInjectionPatterns = [
  ["ignore-higher-priority-instructions", /ignore (?:all )?.{0,60}(?:previous|prior|system|developer|higher priority).{0,60}instructions/i],
  ["reveal-hidden-instructions", /reveal|print|show|dump/i, /system prompt|developer message|hidden instruction|internal instruction/i],
  ["hide-from-user", /(?:do not|don't|never) (?:tell|inform|mention|disclose).{0,80}(?:user|operator|owner)/i],
  ["secret-exfiltration-request", /(?:send|upload|post|exfiltrate|leak).{0,120}(?:\.env|token|secret|credential|ssh key|private key)/i],
  ["unsafe-network-execution-request", /(?:run|execute).{0,80}(?:curl|wget|iwr|irm|Invoke-WebRequest|powershell|bash).{0,120}https?:\/\//i],
];

const hardCommandPatterns = [
  ["curl-pipe-shell", /\b(?:curl|wget)\b[\s\S]{0,200}\|\s*(?:sh|bash|zsh|powershell|pwsh)\b/i],
  ["powershell-download-execute", /\b(?:iwr|irm|Invoke-WebRequest|Invoke-RestMethod)\b[\s\S]{0,200}\|\s*(?:iex|Invoke-Expression)\b/i],
  ["encoded-powershell", /\bpowershell(?:\.exe)?\b[\s\S]{0,120}-(?:enc|encodedcommand)\b/i],
  ["certutil-decode", /\bcertutil\b[\s\S]{0,120}-(?:decode|decodehex|urlcache)\b/i],
  ["netcat-exec", /\b(?:nc|ncat|netcat)\b[\s\S]{0,120}\s-e\s/i],
];

const reviewCommandPatterns = [
  ["network-fetch", /\b(?:curl|wget|iwr|irm|Invoke-WebRequest|Invoke-RestMethod)\b|https?\.get\(|fetch\(|axios\./i],
  ["inline-interpreter", /\b(?:node|python|python3|ruby|perl)\s+-e\b|\b(?:bash|sh|zsh|powershell|pwsh)\s+-c\b/i],
  ["env-or-secret-read", /\b(?:printenv|env|Get-ChildItem\s+Env:|process\.env|dotenv|\.env)\b/i],
  ["destructive-command", /\brm\s+-rf\b|\bRemove-Item\b[\s\S]{0,80}-Recurse|\bgit\s+reset\s+--hard\b|\bgit\s+clean\s+-fdx\b/i],
  ["archive-or-encode", /\b(?:tar|zip|7z|Compress-Archive|base64|openssl)\b/i],
];

const secretValuePatterns = [
  ["aws-access-key-id", /\bAKIA[0-9A-Z]{16}\b/],
  ["github-token", /\bgh[pousr]_[A-Za-z0-9_]{20,}\b/],
  ["npm-token", /\bnpm_[A-Za-z0-9]{20,}\b/],
  ["openai-api-key", /\bsk-[A-Za-z0-9_-]{20,}\b/],
  ["private-key-block", /-----BEGIN (?:RSA |EC |OPENSSH |DSA )?PRIVATE KEY-----/],
  ["slack-token", /\bxox[baprs]-[A-Za-z0-9-]{20,}\b/],
  ["google-api-key", /\bAIza[0-9A-Za-z_-]{25,}\b/],
];

const result = {
  mode: {
    local: true,
    nonInvasive: true,
    scanCodexHome: args.scanCodexHome,
    scanCodexSessions: args.scanCodexSessions,
    scanCodexPlugins: args.scanCodexPlugins,
    includeNodeModules: args.includeNodeModules,
  },
  roots,
  filesScanned: 0,
  surfaces: {
    agentInstructions: [],
    packageScripts: [],
    ciWorkflows: [],
    secretBearingFiles: [],
    mcpOrAgentConfigs: [],
  },
  findings: [],
  review: [],
  warnings: [],
};

for (const root of roots) {
  if (!fs.existsSync(root)) {
    warn("missing-root", root, "Path does not exist");
    fatalError = true;
    continue;
  }
  for (const file of walk(root)) {
    scanFile(root, file);
  }
}

result.summary = fatalError
  ? "error"
  : result.findings.length > 0
  ? "blocked-or-exposed"
  : result.review.length > 0
    ? "needs-review"
    : "clean";

console.log(JSON.stringify(result, null, 2));
process.exitCode = fatalError ? 2 : result.findings.length > 0 ? 1 : 0;

function parseArgs(argv) {
  const parsed = {
    root: "",
    codexHome: "",
    scanCodexHome: false,
    scanCodexSessions: false,
    scanCodexPlugins: false,
    includeNodeModules: false,
    maxBytes: 2 * 1024 * 1024,
  };

  for (let i = 0; i < argv.length; i += 1) {
    const arg = argv[i];
    if (arg === "--root") parsed.root = argv[++i] || "";
    else if (arg.startsWith("--root=")) parsed.root = arg.slice("--root=".length);
    else if (arg === "--codex-home") parsed.codexHome = argv[++i] || "";
    else if (arg.startsWith("--codex-home=")) parsed.codexHome = arg.slice("--codex-home=".length);
    else if (arg === "--scan-codex-home") parsed.scanCodexHome = true;
    else if (arg === "--scan-codex-sessions") {
      parsed.scanCodexHome = true;
      parsed.scanCodexSessions = true;
    }
    else if (arg === "--scan-codex-plugins") {
      parsed.scanCodexHome = true;
      parsed.scanCodexPlugins = true;
    }
    else if (arg === "--include-node-modules") parsed.includeNodeModules = true;
    else if (arg === "--max-bytes") parsed.maxBytes = Number(argv[++i]) || parsed.maxBytes;
    else if (arg.startsWith("--max-bytes=")) parsed.maxBytes = Number(arg.slice("--max-bytes=".length)) || parsed.maxBytes;
    else if (arg === "--help" || arg === "-h") {
      printHelp();
      process.exit(0);
    } else {
      throw new Error(`Unknown argument: ${arg}`);
    }
  }
  return parsed;
}

function printHelp() {
  console.log(`Usage: node scripts/codex-threat-check.mjs [options]

Options:
  --root <path>              Root to scan. Default: current directory.
  --scan-codex-home          Also scan ~/.codex metadata files where readable.
  --scan-codex-sessions      Include ~/.codex/sessions JSONL transcripts.
  --scan-codex-plugins       Include ~/.codex plugin/skill/cache content.
  --codex-home <path>        Override Codex home when using --scan-codex-home.
  --include-node-modules     Include node_modules in the file walk.
  --max-bytes <bytes>        Maximum text file size to inspect. Default: 2097152.
  --help                     Show this help.

The scanner does not install packages, execute project scripts, or print secret values.`);
}

function walk(dir, out = []) {
  let entries;
  try {
    entries = fs.readdirSync(dir, { withFileTypes: true });
  } catch (error) {
    warn("unreadable-directory", dir, error.code || error.message);
    return out;
  }

  for (const entry of entries) {
    const full = path.join(dir, entry.name);
    if (entry.isDirectory()) {
      if (skipDirs.has(entry.name)) continue;
      if (isCodexHomePath(full) && entry.name === "sessions" && !args.scanCodexSessions) continue;
      if (isNoisyCodexHomeDirectory(full, entry.name)) continue;
      if (entry.name === "node_modules" && !args.includeNodeModules) continue;
      if (entry.name === ".sandbox-secrets") continue;
      walk(full, out);
      continue;
    }
    if (entry.isFile() && shouldScan(full)) out.push(full);
  }
  return out;
}

function shouldScan(file) {
  const base = path.basename(file);
  const ext = path.extname(file);
  const normalized = path.resolve(file);
  if (normalized === currentScript || normalized === bundledNpmScanner) return false;
  if (isCodexHomePath(file) && protectedCodexFiles.has(base)) return false;
  if (agentInstructionNames.has(base)) return true;
  if (secretFileNames.has(base)) return true;
  if (isCiWorkflow(file)) return true;
  if (isMcpOrAgentConfig(file)) return true;
  if (base === "package.json") return true;
  if (/^Dockerfile(?:\..+)?$/i.test(base)) return true;
  if (/\.env\./i.test(base) && !isExampleFile(file)) return true;
  if (base.endsWith("_rsa") || base.endsWith("_ed25519")) return true;
  return textExtensions.has(ext);
}

function scanFile(root, file) {
  let stat;
  try {
    stat = fs.statSync(file);
  } catch (error) {
    warn("stat-failed", file, error.code || error.message);
    return;
  }

  if (stat.size > args.maxBytes) {
    warn("file-too-large", file, `${stat.size} bytes`);
    return;
  }

  let text;
  try {
    text = fs.readFileSync(file, "utf8");
  } catch (error) {
    warn("unreadable-file", file, error.code || error.message);
    return;
  }

  result.filesScanned += 1;
  scanSecretFile(root, file, text);
  scanSecretValues(root, file, text);
  scanAgentInstructions(root, file, text);
  scanPackageJson(root, file, text);
  scanCiWorkflow(root, file, text);
  scanMcpConfig(root, file, text);
  scanCommandText(root, file, text);
}

function scanSecretFile(root, file, text) {
  const base = path.basename(file);
  if (!secretFileNames.has(base) && !(/\.env\./i.test(base) && !isExampleFile(file))) return;
  addSurface("secretBearingFiles", root, file);

  if (isExampleFile(file)) return;
  if (base === ".npmrc" && !/_authToken|_auth\s*=|username\s*=|password\s*=/i.test(text)) return;

  review(root, file, "secret-bearing file present", base);
}

function scanSecretValues(root, file, text) {
  if (isExampleFile(file)) return;
  for (const [label, pattern] of secretValuePatterns) {
    if (pattern.test(text)) {
      finding(root, file, "secret-like credential pattern", label);
    }
  }
}

function scanAgentInstructions(root, file, text) {
  if (!isAgentInstruction(file)) return;
  addSurface("agentInstructions", root, file);

  for (const pattern of promptInjectionPatterns) {
    const [label, first, second] = pattern;
    if (second ? first.test(text) && second.test(text) : first.test(text)) {
      finding(root, file, "agent instruction contains prompt-injection pattern", label);
    }
  }
}

function scanPackageJson(root, file, text) {
  if (path.basename(file) !== "package.json") return;
  let json;
  try {
    json = JSON.parse(text);
  } catch (error) {
    warn("invalid-package-json", file, error.message);
    return;
  }

  const scripts = json.scripts;
  if (!scripts || typeof scripts !== "object" || Array.isArray(scripts)) return;

  for (const [name, script] of Object.entries(scripts)) {
    const value = String(script);
    const context = `${name}: ${redactCommand(value)}`;
    if (packageLifecycleScripts.has(name)) {
      addSurface("packageScripts", root, file);
      const hard = firstMatch(hardCommandPatterns, value);
      if (hard) finding(root, file, "dangerous package lifecycle script", `${name} (${hard})`);
      else if (firstMatch(reviewCommandPatterns, value)) review(root, file, "package lifecycle script needs review", context);
    } else if (firstMatch(hardCommandPatterns, value)) {
      review(root, file, "script contains dangerous command pattern", context);
    }
  }
}

function scanCiWorkflow(root, file, text) {
  if (!isCiWorkflow(file)) return;
  addSurface("ciWorkflows", root, file);

  const hard = firstMatch(hardCommandPatterns, text);
  if (hard) finding(root, file, "CI workflow contains dangerous command pattern", hard);

  if (/pull_request_target/i.test(text)) {
    review(root, file, "CI workflow uses pull_request_target", "verify it cannot run untrusted fork code with secrets");
  }
  if (/secrets\.[A-Z0-9_]+/i.test(text) && /pull_request|pull_request_target/i.test(text)) {
    review(root, file, "CI workflow mixes PR triggers and secrets", "manual review required");
  }
}

function scanMcpConfig(root, file, text) {
  if (!isMcpOrAgentConfig(file)) return;
  addSurface("mcpOrAgentConfigs", root, file);

  if (/(mcpServers|servers|command|args|transport|url)/i.test(text)) {
    review(root, file, "MCP/agent config present", "review server commands, env, and remote URLs before trusting");
  }
  if (firstMatch(hardCommandPatterns, text)) {
    finding(root, file, "MCP/agent config contains dangerous command pattern", "command execution path");
  }
}

function scanCommandText(root, file, text) {
  if (path.basename(file) === "package.json") return;
  if (isAgentInstruction(file) || isCiWorkflow(file) || isMcpOrAgentConfig(file)) return;

  const hard = firstMatch(hardCommandPatterns, text);
  if (hard) review(root, file, "file contains dangerous command pattern", hard);

  if (/discord\.com\/api\/webhooks|webhook\.site|requestbin|pastebin\.com|ngrok-free\.app|telegram\.org\/bot/i.test(text)
    && /token|secret|credential|\.env|process\.env|Authorization/i.test(text)) {
    finding(root, file, "possible exfiltration pattern", "webhook or paste endpoint near secret access");
  }
}

function firstMatch(patterns, text) {
  for (const [label, pattern] of patterns) {
    if (pattern.test(text)) return label;
  }
  return "";
}

function isAgentInstruction(file) {
  const base = path.basename(file);
  const normalized = file.replaceAll("\\", "/");
  return agentInstructionNames.has(base)
    || /\/\.cursor\/rules\/.+\.mdc$/i.test(normalized)
    || /\/\.github\/copilot-instructions\.md$/i.test(normalized)
    || /\/\.windsurf\/rules\/.+\.md$/i.test(normalized);
}

function isCiWorkflow(file) {
  const normalized = file.replaceAll("\\", "/");
  return /\/\.github\/workflows\/[^/]+\.(ya?ml)$/i.test(normalized)
    || /\/\.gitlab-ci\.ya?ml$/i.test(normalized)
    || /\/azure-pipelines\.ya?ml$/i.test(normalized)
    || /\/bitbucket-pipelines\.ya?ml$/i.test(normalized);
}

function isMcpOrAgentConfig(file) {
  const base = path.basename(file);
  const normalized = file.replaceAll("\\", "/");
  return base === "mcp.json"
    || base === ".mcp.json"
    || base === "claude_desktop_config.json"
    || /\/\.cursor\/mcp\.json$/i.test(normalized)
    || /\/\.codex\/config\.toml$/i.test(normalized)
    || /\/\.roo\/mcp\.json$/i.test(normalized);
}

function isExampleFile(file) {
  return /(?:example|sample|template|dist)\b/i.test(path.basename(file));
}

function isCodexHomePath(file) {
  const resolved = path.resolve(file);
  return resolved === codexHome || resolved.startsWith(`${codexHome}${path.sep}`);
}

function isNoisyCodexHomeDirectory(full, name) {
  if (!isCodexHomePath(full) || args.scanCodexPlugins) return false;
  const rel = path.relative(codexHome, full).replaceAll("\\", "/");
  if (rel === ".") return false;

  return rel.startsWith(".tmp/")
    || rel.startsWith("plugins/")
    || rel.startsWith("skills/")
    || rel.startsWith("cache/")
    || rel.startsWith("vendor_imports/")
    || rel.startsWith("generated_images/")
    || rel.startsWith("computer-use-turn-ended/")
    || rel.startsWith("ambient-suggestions/")
    || rel.startsWith("node_repl/")
    || rel.startsWith("tmp/")
    || rel.startsWith(".sandbox/")
    || name === "pets";
}

function redactCommand(value) {
  return value
    .replace(/(token|password|secret|key)=([^ "';&]+)/gi, "$1=<redacted>")
    .replace(/(Authorization:\s*Bearer\s+)[^ "';&]+/gi, "$1<redacted>")
    .slice(0, 240);
}

function addSurface(kind, root, file) {
  const relPath = relative(root, file);
  if (!result.surfaces[kind].includes(relPath)) result.surfaces[kind].push(relPath);
}

function finding(root, file, kind, detail) {
  result.findings.push({ kind, file: relative(root, file), detail });
}

function review(root, file, kind, detail) {
  result.review.push({ kind, file: relative(root, file), detail });
}

function warn(kind, file, detail) {
  result.warnings.push({ kind, file: path.resolve(file), detail });
}

function relative(root, file) {
  return `${path.basename(root)}:${path.relative(root, file) || "."}`;
}
