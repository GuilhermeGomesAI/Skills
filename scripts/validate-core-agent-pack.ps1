param(
    [string]$Root = (Get-Location).Path
)

$ErrorActionPreference = "Stop"

$corePath = Join-Path $Root "plugins/core-agent-pack"
$manifestPath = Join-Path $corePath ".codex-plugin/plugin.json"
$agentsPath = Join-Path $corePath "AGENTS.md"
$skillsPath = Join-Path $corePath "skills"
$marketplacePath = Join-Path $Root ".agents/plugins/marketplace.json"
$coreBoundariesPath = Join-Path $corePath "shared/core-boundaries.md"

$requiredSkills = @(
    "core-agent",
    "intake-router",
    "tool-orchestrator",
    "devsecops-security-validator",
    "deep-research",
    "belief-firewall",
    "epistemic-challenge",
    "deliberation-council",
    "evidence-ledger",
    "premortem-engine",
    "privacy-redactor",
    "human-review-gate",
    "output-quality-gate",
    "audit-gate",
    "decision-log",
    "feedback-learner",
    "sop-builder",
    "scenario-planner"
)

$failures = New-Object System.Collections.Generic.List[string]

function Add-Failure([string]$Message) {
    $failures.Add($Message) | Out-Null
}

if (-not (Test-Path $manifestPath)) {
    Add-Failure "Missing core plugin manifest: $manifestPath"
} else {
    $manifest = Get-Content -Raw -Path $manifestPath | ConvertFrom-Json
    if ($manifest.name -ne "core-agent-pack") {
        Add-Failure "Manifest name must be core-agent-pack; found '$($manifest.name)'"
    }
    if ($manifest.skills -ne "./skills/") {
        Add-Failure "Manifest skills path must be ./skills/; found '$($manifest.skills)'"
    }
    if ($manifest.interface.longDescription -notmatch "devsecops-security-validator|DevSecOps security validation") {
        Add-Failure "Manifest longDescription must mention DevSecOps security validation."
    }
}

if (-not (Test-Path $agentsPath)) {
    Add-Failure "Missing always-on AGENTS.md: $agentsPath"
} else {
    $agents = Get-Content -Raw -Path $agentsPath
    if ($agents -notmatch "core-agent") {
        Add-Failure "AGENTS.md must mention the core-agent bridge skill."
    }
    if ($agents -notmatch "devsecops-security-validator") {
        Add-Failure "AGENTS.md must mention the devsecops-security-validator skill."
    }
    if ($agents -notmatch "epistemic-challenge") {
        Add-Failure "AGENTS.md must mention the epistemic-challenge skill."
    }
    if ($agents -notmatch "deliberation-council") {
        Add-Failure "AGENTS.md must mention the deliberation-council skill."
    }
}

if (-not (Test-Path $coreBoundariesPath)) {
    Add-Failure "Missing core boundaries file: $coreBoundariesPath"
} else {
    $coreBoundaries = Get-Content -Raw -Path $coreBoundariesPath
    if ($coreBoundaries -notmatch "devsecops-security-validator") {
        Add-Failure "core-boundaries.md must mention devsecops-security-validator."
    }
}

if (-not (Test-Path $marketplacePath)) {
    Add-Failure "Missing marketplace file: $marketplacePath"
} else {
    $marketplace = Get-Content -Raw -Path $marketplacePath | ConvertFrom-Json
    $coreEntry = $marketplace.plugins | Where-Object { $_.name -eq "core-agent-pack" } | Select-Object -First 1
    if (-not $coreEntry) {
        Add-Failure "Marketplace must include core-agent-pack."
    } else {
        if ($coreEntry.source.path -ne "./plugins/core-agent-pack") {
            Add-Failure "Core marketplace path must be ./plugins/core-agent-pack; found '$($coreEntry.source.path)'"
        }
        if ($coreEntry.policy.installation -ne "INSTALLED_BY_DEFAULT") {
            Add-Failure "Core marketplace installation should be INSTALLED_BY_DEFAULT; found '$($coreEntry.policy.installation)'"
        }
    }
}

foreach ($skillName in $requiredSkills) {
    $skillDir = Join-Path $skillsPath $skillName
    $skillFile = Join-Path $skillDir "SKILL.md"
    $openAiYaml = Join-Path $skillDir "agents/openai.yaml"

    if (-not (Test-Path $skillFile)) {
        Add-Failure "Missing SKILL.md for $skillName"
        continue
    }

    $skillText = Get-Content -Raw -Path $skillFile
    $frontmatterPattern = "(?s)^---\s*\r?\nname:\s*" + [regex]::Escape($skillName) + "\s*\r?\ndescription:\s+.+?\r?\n---"
    if ($skillText -notmatch $frontmatterPattern) {
        Add-Failure "Invalid or missing YAML frontmatter for $skillName"
    }

    if (-not (Test-Path $openAiYaml)) {
        Add-Failure "Missing agents/openai.yaml for $skillName"
    } else {
        $yamlText = Get-Content -Raw -Path $openAiYaml
        $promptPattern = "default_prompt:.*" + [regex]::Escape('$' + $skillName)
        if ($yamlText -notmatch $promptPattern) {
            Add-Failure "openai.yaml default_prompt must mention `$$skillName for $skillName"
        }
        if ($yamlText -notmatch "allow_implicit_invocation:\s*true") {
            Add-Failure "openai.yaml must allow implicit invocation for $skillName"
        }
    }
}

if ($failures.Count -gt 0) {
    $failures | ForEach-Object { Write-Error $_ }
    exit 1
}

Write-Host "Core Agent Pack looks valid. Checked $($requiredSkills.Count) skill(s)."
