import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const currentScript = path.resolve(fileURLToPath(import.meta.url));

const args = parseArgs(process.argv.slice(2));
const root = path.resolve(args.root || process.cwd());
const includeNodeModules = args.includeNodeModules;
const applyNpmHardening = args.applyNpmHardening;

const skipDirs = new Set([
  ".git",
  ".hg",
  ".svn",
  ".next",
  ".nuxt",
  "dist",
  "build",
  "coverage",
  ".turbo",
  ".cache",
  ".parcel-cache",
  ".vite",
]);

const packageFiles = new Set([
  "package.json",
  "package-lock.json",
  "npm-shrinkwrap.json",
  "pnpm-lock.yaml",
  "yarn.lock",
  "bun.lock",
  "bun.lockb",
  "bunfig.toml",
  ".npmrc",
  ".yarnrc.yml",
  "pnpm-workspace.yaml",
]);

const sourceExtensions = new Set([
  ".js",
  ".mjs",
  ".cjs",
  ".ts",
  ".tsx",
  ".jsx",
  ".json",
  ".yaml",
  ".yml",
  ".toml",
  ".lock",
  ".md",
]);

const payloadFileNames = new Set([
  "router_init.js",
  "tanstack_runner.js",
]);

const maxTextBytes = 2 * 1024 * 1024;
const maxLockBytes = 25 * 1024 * 1024;

const packageRules = new Map([
  ["axios", { bad: new Set(["1.14.1", "0.30.4"]), label: "known bad Axios version" }],
  ["plain-crypto-js", { bad: new Set(["4.2.1"]), label: "known bad plain-crypto-js version" }],
  ["mbt", { bad: new Set(["1.2.48"]), label: "known bad SAP mbt version" }],
  ["@cap-js/sqlite", { bad: new Set(["2.2.2"]), label: "known bad SAP CAP package version" }],
  ["@cap-js/postgres", { bad: new Set(["2.2.2"]), label: "known bad SAP CAP package version" }],
  ["@cap-js/db-service", { bad: new Set(["2.10.1"]), label: "known bad SAP CAP package version" }],
  ["@tanstack/setup", { bad: null, label: "known malicious TanStack setup package" }],
]);

const hardIocs = [
  ["tanstack-git-ref", /github:tanstack\/router#79ac49eedf774dd4b0cfa308722bc463cfe5885c/i],
  ["router-init-payload", /router_init\.js/i],
  ["tanstack-runner-payload", /tanstack_runner\.js/i],
  ["getsession-filev2", /filev2\.getsession\.org/i],
  ["getsession-seed", /seed[123]\.getsession\.org/i],
  ["m-kosche-domain", /t\.m-kosche\.com/i],
  ["sfrclak-string", /sfrclak/i],
  ["c2-ip-142-11-206-73", /142\.11\.206\.73/i],
  ["hash-1916faa", /1916faa365f2788b6e193514872d51a242876569/i],
  ["hash-7cb42f", /7cb42f57561c321ecb09b4552802ae0ac55b3a7a/i],
];

const reviewIocs = [
  ["tanstack-family", /@tanstack\//i],
  ["antv-family", /@antv\//i],
  ["echarts-for-react", /echarts-for-react/i],
  ["size-sensor", /size-sensor/i],
  ["react-stockcharts", /react-stockcharts/i],
  ["plain-crypto-js-name", /plain-crypto-js/i],
  ["sap-cap-family", /@cap-js\/(sqlite|postgres|db-service)/i],
];

const npmrcHardening = new Map([
  ["audit", "true"],
  ["fund", "false"],
  ["package-lock", "true"],
  ["min-release-age", "7"],
]);

const result = {
  root,
  mode: {
    local: true,
    nonInvasive: true,
    includeNodeModules,
    applyNpmHardening,
  },
  packageManager: detectPackageManager(root),
  filesScanned: 0,
  packageFiles: [],
  findings: [],
  review: [],
  warnings: [],
  hardening: {
    applied: false,
    filesChanged: [],
    notes: [],
  },
};

if (!fs.existsSync(root)) {
  result.warnings.push({ kind: "missing-root", detail: root });
  emitAndExit(2);
  process.exit(2);
}

for (const file of walk(root)) {
  scanFile(file);
}

if (applyNpmHardening) {
  applyNpmHardeningPatch(root);
}

emitAndExit(result.findings.length > 0 ? 1 : 0);

function parseArgs(argv) {
  const parsed = {
    root: "",
    includeNodeModules: false,
    applyNpmHardening: false,
  };

  for (let i = 0; i < argv.length; i += 1) {
    const arg = argv[i];
    if (arg === "--root") {
      parsed.root = argv[++i] || "";
    } else if (arg.startsWith("--root=")) {
      parsed.root = arg.slice("--root=".length);
    } else if (arg === "--include-node-modules") {
      parsed.includeNodeModules = true;
    } else if (arg === "--apply-npm-hardening") {
      parsed.applyNpmHardening = true;
    } else if (arg === "--help" || arg === "-h") {
      printHelp();
      process.exit(0);
    } else {
      throw new Error(`Unknown argument: ${arg}`);
    }
  }
  return parsed;
}

function printHelp() {
  console.log(`Usage: node scripts/npm-supply-chain-check.mjs [options]

Options:
  --root <path>              Scan a different root. Default: current directory.
  --include-node-modules     Also inspect installed package manifests and known payload filenames.
  --apply-npm-hardening      Add/update .npmrc and package.json security script for npm projects.
  --help                     Show this help.

Default mode is read-only and does not install packages or print file contents.`);
}

function detectPackageManager(dir) {
  const has = (name) => fs.existsSync(path.join(dir, name));
  return {
    npm: has("package.json") && (has("package-lock.json") || has("npm-shrinkwrap.json") || has(".npmrc")),
    pnpm: has("pnpm-lock.yaml") || has("pnpm-workspace.yaml"),
    yarn: has("yarn.lock") || has(".yarnrc.yml"),
    bun: has("bun.lock") || has("bun.lockb") || has("bunfig.toml"),
    packageJson: has("package.json"),
    lockfiles: [
      "package-lock.json",
      "npm-shrinkwrap.json",
      "pnpm-lock.yaml",
      "yarn.lock",
      "bun.lock",
      "bun.lockb",
    ].filter(has),
  };
}

function walk(dir, out = []) {
  let entries;
  try {
    entries = fs.readdirSync(dir, { withFileTypes: true });
  } catch (error) {
    result.warnings.push({ kind: "unreadable-directory", path: rel(dir), detail: error.code || error.message });
    return out;
  }

  for (const entry of entries) {
    const full = path.join(dir, entry.name);
    if (entry.isDirectory()) {
      if (skipDirs.has(entry.name)) continue;
      if (entry.name === "node_modules" && !includeNodeModules) continue;
      walk(full, out);
      continue;
    }

    if (entry.isFile() && shouldScanFile(full)) {
      out.push(full);
    }
  }
  return out;
}

function shouldScanFile(file) {
  const normalized = path.resolve(file);
  if (normalized === currentScript) return false;
  if (/npm-supply-chain-ai-remediation-prompt.*\.md$/i.test(path.basename(file))) return false;

  const base = path.basename(file);
  const ext = path.extname(file);
  if (packageFiles.has(base) || payloadFileNames.has(base)) return true;

  if (isInsideNodeModules(file)) {
    return includeNodeModules && base === "package.json";
  }

  return sourceExtensions.has(ext);
}

function isInsideNodeModules(file) {
  return file.split(path.sep).includes("node_modules");
}

function scanFile(file) {
  const base = path.basename(file);
  const stat = safeStat(file);
  if (!stat) return;

  const sizeLimit = packageFiles.has(base) ? maxLockBytes : maxTextBytes;
  if (stat.size > sizeLimit) {
    result.warnings.push({ kind: "file-too-large", path: rel(file), bytes: stat.size });
    return;
  }

  let text;
  try {
    text = fs.readFileSync(file, "utf8");
  } catch (error) {
    result.warnings.push({ kind: "unreadable-file", path: rel(file), detail: error.code || error.message });
    return;
  }

  result.filesScanned += 1;
  if (packageFiles.has(base)) result.packageFiles.push(rel(file));

  scanIocs(file, text);
  if (base === "package.json") scanPackageJson(file, text);
  if (base === "package-lock.json" || base === "npm-shrinkwrap.json") scanPackageLock(file, text);
  if (base === "pnpm-lock.yaml" || base === "yarn.lock" || base === "bun.lock") scanPlainLock(file, text);
}

function safeStat(file) {
  try {
    return fs.statSync(file);
  } catch (error) {
    result.warnings.push({ kind: "stat-failed", path: rel(file), detail: error.code || error.message });
    return null;
  }
}

function scanIocs(file, text) {
  for (const [id, pattern] of hardIocs) {
    if (pattern.test(text)) {
      addFinding("hard IOC string", file, id);
    }
  }

  for (const [id, pattern] of reviewIocs) {
    if (pattern.test(text)) {
      addReview("review IOC string", file, id);
    }
  }
}

function scanPackageJson(file, text) {
  const json = parseJson(file, text);
  if (!json) return;

  if (typeof json.name === "string" && typeof json.version === "string") {
    classifyPackageVersion(file, json.name, json.version, "installed package metadata");
  }

  if (isInsideNodeModules(file)) return;

  for (const section of ["dependencies", "devDependencies", "optionalDependencies", "peerDependencies", "overrides", "resolutions"]) {
    const deps = json[section];
    if (!deps || typeof deps !== "object" || Array.isArray(deps)) continue;
    for (const [name, spec] of Object.entries(deps)) {
      classifyDependencySpec(file, name, String(spec), section);
    }
  }
}

function scanPackageLock(file, text) {
  const json = parseJson(file, text);
  if (!json) return;

  if (json.packages && typeof json.packages === "object") {
    for (const [pkgPath, meta] of Object.entries(json.packages)) {
      const inferredName = packageNameFromLockPath(pkgPath);
      const name = meta?.name || inferredName;
      const version = meta?.version;
      if (name && version) {
        classifyPackageVersion(file, name, String(version), `locked package ${pkgPath || "."}`);
      }
    }
  }

  if (json.dependencies && typeof json.dependencies === "object") {
    for (const [name, meta] of Object.entries(json.dependencies)) {
      const version = meta?.version;
      if (version) {
        classifyPackageVersion(file, name, String(version), "locked dependency");
      }
    }
  }
}

function scanPlainLock(file, text) {
  for (const [name, rule] of packageRules.entries()) {
    if (!rule.bad) continue;
    for (const version of rule.bad) {
      if (lockMentionsPackageVersion(text, name, version)) {
        addFinding(rule.label, file, `${name}@${version}`);
      }
    }
  }
}

function classifyDependencySpec(file, name, spec, section) {
  const rule = packageRules.get(name);
  if (rule?.bad === null) {
    addFinding(rule.label, file, `${name}@${spec}`);
  } else if (rule?.bad) {
    const exactVersion = extractExactVersion(spec);
    if (exactVersion && rule.bad.has(exactVersion)) {
      addFinding(rule.label, file, `${name}@${spec} in ${section}`);
    } else {
      addReview("sensitive dependency needs lockfile validation", file, `${name}@${spec} in ${section}`);
    }
  }

  if (name.startsWith("@tanstack/") || name.startsWith("@antv/")) {
    addReview("ecosystem package needs advisory/version validation", file, `${name}@${spec} in ${section}`);
  }
}

function classifyPackageVersion(file, name, version, context) {
  const rule = packageRules.get(name);
  if (rule?.bad === null || rule?.bad?.has(version)) {
    addFinding(rule.label, file, `${name}@${version} (${context})`);
  }

  if (name.startsWith("@tanstack/") || name.startsWith("@antv/")) {
    addReview("ecosystem package needs advisory/version validation", file, `${name}@${version} (${context})`);
  }
}

function extractExactVersion(spec) {
  const trimmed = spec.trim();
  const match = trimmed.match(/^(?:npm:)?(?:@?[^@/]+\/)?[^@]*@?(\d+\.\d+\.\d+)(?:$|[^\d])/);
  if (/^\d+\.\d+\.\d+$/.test(trimmed)) return trimmed;
  if (/^[=v]?\d+\.\d+\.\d+$/.test(trimmed)) return trimmed.replace(/^[=v]/, "");
  return match?.[1] || "";
}

function packageNameFromLockPath(pkgPath) {
  if (!pkgPath || pkgPath === "") return "";
  const marker = "node_modules/";
  const packagePath = pkgPath.includes(marker)
    ? pkgPath.slice(pkgPath.lastIndexOf(marker) + marker.length)
    : pkgPath;
  const parts = packagePath.split("/");
  if (parts[0]?.startsWith("@") && parts.length >= 2) return `${parts[0]}/${parts[1]}`;
  return parts[0] || "";
}

function lockMentionsPackageVersion(text, name, version) {
  const escapedName = escapeRegExp(name);
  const escapedVersion = escapeRegExp(version);
  return new RegExp(`(?:^|[\\s"'(/])${escapedName}[@/][^\\s"']*${escapedVersion}(?:$|[\\s"':),])`, "m").test(text)
    || text.includes(`${name}@${version}`)
    || text.includes(`/${name}/${version}`)
    || text.includes(`/${name}@${version}`);
}

function parseJson(file, text) {
  try {
    return JSON.parse(text);
  } catch (error) {
    result.warnings.push({ kind: "invalid-json", path: rel(file), detail: error.message });
    return null;
  }
}

function applyNpmHardeningPatch(dir) {
  const packagePath = path.join(dir, "package.json");
  if (!fs.existsSync(packagePath)) {
    result.hardening.notes.push("No package.json found; npm hardening not applied.");
    return;
  }

  updateNpmrc(dir);
  copyScanner(dir);
  updatePackageScript(packagePath);
  result.hardening.applied = true;
}

function copyScanner(dir) {
  const scriptsDir = path.join(dir, "scripts");
  const scannerTarget = path.join(scriptsDir, "npm-supply-chain-check.mjs");
  fs.mkdirSync(scriptsDir, { recursive: true });
  fs.copyFileSync(currentScript, scannerTarget);
  result.hardening.filesChanged.push(rel(scannerTarget));
}

function updateNpmrc(dir) {
  const npmrcPath = path.join(dir, ".npmrc");
  const existing = fs.existsSync(npmrcPath)
    ? fs.readFileSync(npmrcPath, "utf8").split(/\r?\n/)
    : [];

  const kept = existing.filter((line) => {
    const trimmed = line.trim();
    if (!trimmed || trimmed.startsWith("#") || trimmed.startsWith(";")) return true;
    const key = trimmed.split("=", 1)[0].trim();
    return !npmrcHardening.has(key);
  });

  while (kept.at(-1) === "") kept.pop();
  for (const [key, value] of npmrcHardening) {
    kept.push(`${key}=${value}`);
  }

  fs.writeFileSync(npmrcPath, `${kept.join("\n")}\n`);
  result.hardening.filesChanged.push(rel(npmrcPath));
}

function updatePackageScript(packagePath) {
  const json = parseJson(packagePath, fs.readFileSync(packagePath, "utf8"));
  if (!json) return;
  if (!json.scripts || typeof json.scripts !== "object" || Array.isArray(json.scripts)) {
    json.scripts = {};
  }
  json.scripts["security:npm-supply-chain"] = "node scripts/npm-supply-chain-check.mjs";
  fs.writeFileSync(packagePath, `${JSON.stringify(json, null, 2)}\n`);
  result.hardening.filesChanged.push(rel(packagePath));
}

function addFinding(kind, file, detail) {
  result.findings.push({ kind, file: rel(file), detail });
}

function addReview(kind, file, detail) {
  result.review.push({ kind, file: rel(file), detail });
}

function rel(file) {
  return path.relative(root, file) || ".";
}

function escapeRegExp(value) {
  return value.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
}

function emitAndExit(code) {
  result.summary = code === 2
    ? "error"
    : result.findings.length > 0
    ? "exposed"
    : result.review.length > 0
      ? "needs-review"
      : "clean";
  console.log(JSON.stringify(result, null, 2));
  process.exitCode = code;
}
