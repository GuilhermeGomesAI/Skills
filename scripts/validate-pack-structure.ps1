param(
    [string]$Root = (Get-Location).Path
)

$ErrorActionPreference = "Stop"
$CorePackName = "core-agent-pack"
$failures = New-Object System.Collections.Generic.List[string]

function Add-Failure([string]$Message) {
    $failures.Add($Message) | Out-Null
}

function Resolve-RepoPath([string]$RelativePath) {
    return Join-Path $Root $RelativePath
}

function Read-JsonFile([string]$Path, [string]$Label) {
    try {
        return Get-Content -Raw -Path $Path | ConvertFrom-Json
    } catch {
        Add-Failure "Invalid JSON in ${Label}: $($_.Exception.Message)"
        return $null
    }
}

function Assert-TextContains([string]$Path, [string[]]$Patterns, [string]$Label) {
    if (-not (Test-Path $Path)) {
        Add-Failure "Missing ${Label}: $Path"
        return
    }

    $text = Get-Content -Raw -Path $Path
    foreach ($pattern in $Patterns) {
        if ($text -notmatch [regex]::Escape($pattern)) {
            Add-Failure "$Label must mention '$pattern'."
        }
    }
}

$marketplace = Resolve-RepoPath ".agents/plugins/marketplace.json"
if (-not (Test-Path $marketplace)) {
    throw "Missing marketplace file: $marketplace"
}

$marketplaceJson = Read-JsonFile -Path $marketplace -Label ".agents/plugins/marketplace.json"
$plugins = @($marketplaceJson.plugins)
if (-not $plugins -or $plugins.Count -eq 0) {
    Add-Failure "Marketplace has no plugins."
}

Assert-TextContains -Path (Resolve-RepoPath "install.ps1") -Label "install.ps1" -Patterns @(
    "Get-RepositoryArchive",
    "GH_TOKEN",
    "MarketplacePath",
    "SkipSkillFallback",
    "SkipCoreDependency",
    "CorePackName",
    "Install-WorkflowPack",
    "Test-CodexCliAccess",
    "Request-CodexCliApproval",
    "ApproveCodexCliElevation",
    "Start-Process",
    "WindowsApps ACLs"
)

Assert-TextContains -Path (Resolve-RepoPath "install.sh") -Label "install.sh" -Patterns @(
    "download_repository_archive",
    "GH_TOKEN",
    "MARKETPLACE_PATH",
    "skip-skill-fallback",
    "skip-core-dependency",
    "CORE_PACK_NAME",
    "install_workflow_pack"
)

if (-not (Test-Path (Resolve-RepoPath ".github/workflows/validate-packs.yml"))) {
    Add-Failure "Missing GitHub Actions validation workflow: .github/workflows/validate-packs.yml"
}

$pluginNames = New-Object System.Collections.Generic.HashSet[string]
foreach ($plugin in $plugins) {
    if ([string]::IsNullOrWhiteSpace($plugin.name)) {
        Add-Failure "Marketplace plugin entry is missing name."
        continue
    }

    if (-not $pluginNames.Add([string]$plugin.name)) {
        Add-Failure "Duplicate marketplace plugin name: $($plugin.name)"
    }
}

$coreEntry = @($plugins) | Where-Object { $_.name -eq $CorePackName } | Select-Object -First 1
if (-not $coreEntry) {
    Add-Failure "Marketplace must include $CorePackName."
} elseif (-not $coreEntry.policy -or $coreEntry.policy.installation -ne "INSTALLED_BY_DEFAULT") {
    Add-Failure "$CorePackName must use policy.installation=INSTALLED_BY_DEFAULT."
}

$skillNames = @{}
foreach ($plugin in $plugins) {
    if (-not $plugin.source -or $plugin.source.source -ne "local") {
        Add-Failure "Marketplace entry for $($plugin.name) must use local source."
        continue
    }

    $expectedPath = "./plugins/$($plugin.name)"
    if ($plugin.source.path -ne $expectedPath) {
        Add-Failure "Marketplace path for $($plugin.name) must be $expectedPath; found '$($plugin.source.path)'"
    }

    if (-not $plugin.policy -or -not $plugin.policy.installation -or -not $plugin.policy.authentication) {
        Add-Failure "Marketplace entry for $($plugin.name) must include installation and authentication policy."
    }

    $pluginPath = Join-Path $Root ($plugin.source.path -replace '^\./', '')
    $manifest = Join-Path $pluginPath ".codex-plugin/plugin.json"
    $skillsPath = Join-Path $pluginPath "skills"
    $agentsPath = Join-Path $pluginPath "AGENTS.md"
    $sharedPath = Join-Path $pluginPath "shared"

    if (-not (Test-Path $manifest)) {
        Add-Failure "Missing plugin manifest for $($plugin.name): $manifest"
        continue
    }

    $manifestJson = Read-JsonFile -Path $manifest -Label "$($plugin.name) manifest"
    if ($null -eq $manifestJson) { continue }

    if ($manifestJson.name -ne $plugin.name) {
        Add-Failure "Plugin name mismatch: marketplace=$($plugin.name), manifest=$($manifestJson.name)"
    }

    if ([string]::IsNullOrWhiteSpace($manifestJson.version)) {
        Add-Failure "Manifest for $($plugin.name) must include version."
    }

    if ($manifestJson.skills -ne "./skills/") {
        Add-Failure "Manifest skills path for $($plugin.name) must be ./skills/; found '$($manifestJson.skills)'"
    }

    if ($manifestJson.author -and $manifestJson.author.email -eq "support@example.com") {
        Add-Failure "Manifest for $($plugin.name) still uses placeholder support@example.com."
    }

    if (-not (Test-Path $agentsPath)) {
        Add-Failure "Missing AGENTS.md for $($plugin.name)."
    }

    if (-not (Test-Path $sharedPath)) {
        Add-Failure "Missing shared rules folder for $($plugin.name)."
    } else {
        $sharedFiles = @(Get-ChildItem -Path $sharedPath -Filter "*.md" -File -ErrorAction SilentlyContinue)
        if ($sharedFiles.Count -eq 0) {
            Add-Failure "Shared folder for $($plugin.name) must contain at least one .md rule file."
        }
    }

    if (-not (Test-Path $skillsPath)) {
        Add-Failure "Missing skills folder for $($plugin.name): $skillsPath"
        continue
    }

    $skillDirs = @(Get-ChildItem -Path $skillsPath -Directory)
    if ($skillDirs.Count -eq 0) {
        Add-Failure "No skill folders found for $($plugin.name)."
        continue
    }

    foreach ($skillDir in $skillDirs) {
        $skillMd = Join-Path $skillDir.FullName "SKILL.md"
        $openAiYaml = Join-Path $skillDir.FullName "agents/openai.yaml"

        if (-not (Test-Path $skillMd)) {
            Add-Failure "Missing SKILL.md for $($plugin.name)/$($skillDir.Name)."
            continue
        }

        $skillText = Get-Content -Raw -Path $skillMd
        if ($skillText -notmatch "(?s)^---\s*\r?\n(.+?)\r?\n---") {
            Add-Failure "SKILL.md for $($plugin.name)/$($skillDir.Name) must start with YAML frontmatter."
        } else {
            $frontmatter = $Matches[1]
            $expectedNamePattern = "(?m)^name:\s*" + [regex]::Escape($skillDir.Name) + "\s*$"
            if ($frontmatter -notmatch $expectedNamePattern) {
                Add-Failure "SKILL.md name for $($plugin.name)/$($skillDir.Name) must match folder name."
            }
            if ($frontmatter -notmatch "(?m)^description:\s*\S") {
                Add-Failure "SKILL.md for $($plugin.name)/$($skillDir.Name) must include a non-empty description."
            }
        }

        if ($skillNames.ContainsKey($skillDir.Name)) {
            Add-Failure "Duplicate skill name '$($skillDir.Name)' in $($plugin.name) and $($skillNames[$skillDir.Name])."
        } else {
            $skillNames[$skillDir.Name] = $plugin.name
        }

        if (-not (Test-Path $openAiYaml)) {
            Add-Failure "Missing agents/openai.yaml for $($plugin.name)/$($skillDir.Name)."
            continue
        }

        $openAiText = Get-Content -Raw -Path $openAiYaml
        foreach ($required in @("interface:", "display_name:", "short_description:", "default_prompt:", "policy:", "allow_implicit_invocation:")) {
            if ($openAiText -notmatch [regex]::Escape($required)) {
                Add-Failure "agents/openai.yaml for $($plugin.name)/$($skillDir.Name) must include '$required'."
            }
        }
    }
}

if ($failures.Count -gt 0) {
    $failures | ForEach-Object { Write-Error $_ }
    exit 1
}

Write-Host "Pack structure, installers, marketplace, manifests, skill frontmatter, agents metadata, shared rules, duplicate names, and CI workflow look valid. Checked $($plugins.Count) plugin(s) and $($skillNames.Count) skill(s)."
