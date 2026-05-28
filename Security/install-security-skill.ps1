param(
  [string[]]$Agent = @("all"),

  [ValidateSet("global", "project")]
  [string]$Scope = "global",

  [string]$ProjectRoot = (Get-Location).Path
)

$ErrorActionPreference = "Stop"

$securityRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$skillName = "npm-supply-chain-guard"
$skillSource = Join-Path $securityRoot $skillName

if (-not (Test-Path -LiteralPath (Join-Path $skillSource "SKILL.md"))) {
  throw "Skill source not found: $skillSource"
}

function Expand-Agents {
  param([string[]]$Names)
  $allowed = @("all", "codex", "claude", "antigravity")
  $expanded = @()
  foreach ($item in $Names) {
    $expanded += ($item -split ",") | ForEach-Object { $_.Trim().ToLowerInvariant() } | Where-Object { $_ }
  }
  foreach ($item in $expanded) {
    if ($allowed -notcontains $item) {
      throw "Invalid agent '$item'. Use one or more of: all, codex, claude, antigravity."
    }
  }
  if ($expanded -contains "all") {
    return @("codex", "claude", "antigravity")
  }
  return $expanded
}

function Copy-Skill {
  param([string]$TargetParent)
  $targetPath = Join-Path $TargetParent $skillName
  New-Item -ItemType Directory -Force -Path $TargetParent | Out-Null
  if (Test-Path -LiteralPath $targetPath) {
    Remove-Item -LiteralPath $targetPath -Recurse -Force
  }
  Copy-Item -LiteralPath $skillSource -Destination $TargetParent -Recurse -Force
  $targetPath
}

function Test-NodeAvailable {
  $node = Get-Command node -ErrorAction SilentlyContinue
  if (-not $node) {
    Write-Warning "Node.js was not found on PATH. The skill is installed, but scanner scripts require Node.js 18 or newer to run."
  }
}

$installed = @()
foreach ($name in (Expand-Agents $Agent)) {
  if ($Scope -eq "global") {
    if ($name -eq "codex") {
      $codexHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME ".codex" }
      $installed += Copy-Skill (Join-Path $codexHome "skills")
    } elseif ($name -eq "claude") {
      $installed += Copy-Skill (Join-Path $HOME ".claude\skills")
    } elseif ($name -eq "antigravity") {
      $installed += Copy-Skill (Join-Path $HOME ".gemini\antigravity\skills")
    }
    continue
  }

  $resolvedProject = (Resolve-Path -LiteralPath $ProjectRoot).Path
  if ($name -eq "codex") {
    throw "Codex project-local skill discovery is not assumed; install Codex globally instead."
  } elseif ($name -eq "claude") {
    $installed += Copy-Skill (Join-Path $resolvedProject ".claude\skills")
  } elseif ($name -eq "antigravity") {
    $installed += Copy-Skill (Join-Path $resolvedProject ".agents\skills")
  }
}

Write-Host "Installed $skillName to:"
$installed | ForEach-Object { Write-Host " - $_" }
Test-NodeAvailable
