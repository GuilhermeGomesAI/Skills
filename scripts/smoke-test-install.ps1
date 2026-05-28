param(
    [string]$Root = (Get-Location).Path,
    [string[]]$Packs = @(
        "core-agent-pack",
        "daily-life-pack",
        "seller-ops-pack",
        "content-studio-pack",
        "legal-office-pack",
        "notarial-services-pack",
        "consulting-services-pack",
        "people-ops-pack",
        "real-estate-pack",
        "construction-real-estate-pack",
        "enterprise-pack",
        "payments-enterprise-pack",
        "technology-operations-pack"
    )
)

$ErrorActionPreference = "Stop"
$CorePackName = "core-agent-pack"
$installer = Join-Path $Root "install.ps1"
if (-not (Test-Path -LiteralPath $installer)) {
    throw "Missing installer: $installer"
}

function Assert-PathExists([string]$Path, [string]$Label) {
    if ([string]::IsNullOrWhiteSpace($Path) -or -not (Test-Path -LiteralPath $Path)) {
        throw "Missing ${Label}: $Path"
    }
}

function Resolve-MarketplacePluginPath([string]$TempRoot, [string]$Path) {
    if ($Path -match '^\./') {
        return Join-Path $TempRoot ($Path -replace '^\./', '')
    }
    return [System.IO.Path]::GetFullPath($Path)
}

function Get-SkillCount([string]$PackName) {
    $skillsPath = Join-Path $Root "plugins/$PackName/skills"
    return @(Get-ChildItem -Path $skillsPath -Directory).Count
}

function Assert-PackInstalled([string]$TempRoot, [string]$PackName, [bool]$ExpectedDependency) {
    $codexHome = Join-Path $TempRoot ".codex"
    $pluginRoot = Join-Path $TempRoot "plugins"
    $marketplacePath = Join-Path $TempRoot ".agents/plugins/marketplace.json"
    $statePath = Join-Path $codexHome "workflow-packs/$PackName.installed.json"

    Assert-PathExists -Path (Join-Path $pluginRoot $PackName) -Label "$PackName plugin"
    Assert-PathExists -Path $statePath -Label "$PackName install state"
    Assert-PathExists -Path $marketplacePath -Label "marketplace"

    $state = Get-Content -Raw -Path $statePath | ConvertFrom-Json
    if ($state.pack -ne $PackName) { throw "State pack mismatch for $PackName." }
    if ([bool]$state.installedAsDependency -ne $ExpectedDependency) {
        throw "Dependency flag mismatch for $PackName. Expected=$ExpectedDependency Found=$($state.installedAsDependency)"
    }

    Assert-PathExists -Path ([string]$state.connectionAutomationGuidePath) -Label "$PackName connection automation guide"
    Assert-PathExists -Path ([string]$state.connectionAutomationMatrixPath) -Label "$PackName connection automation matrix"
    Assert-PathExists -Path ([string]$state.postInstallPromptPath) -Label "$PackName post-install setup prompt"

    $expectedSkillCount = Get-SkillCount -PackName $PackName
    $actualSkillCount = @($state.skills).Count
    if ($actualSkillCount -ne $expectedSkillCount) {
        throw "Skill count mismatch for $PackName. Expected=$expectedSkillCount Found=$actualSkillCount"
    }

    foreach ($skill in @($state.skills)) {
        Assert-PathExists -Path (Join-Path $codexHome "skills/$skill/SKILL.md") -Label "$PackName skill fallback $skill"
    }

    $marketplace = Get-Content -Raw -Path $marketplacePath | ConvertFrom-Json
    $entry = @($marketplace.plugins) | Where-Object { $_.name -eq $PackName } | Select-Object -First 1
    if (-not $entry) { throw "Marketplace missing $PackName." }
    if ($entry.source.source -ne "local") { throw "Marketplace source for $PackName must be local." }

    $resolvedMarketplacePluginPath = Resolve-MarketplacePluginPath -TempRoot $TempRoot -Path ([string]$entry.source.path)
    Assert-PathExists -Path $resolvedMarketplacePluginPath -Label "$PackName marketplace plugin path"
    if ($state.marketplacePluginPath -ne $entry.source.path) {
        throw "State marketplacePluginPath mismatch for $PackName. State=$($state.marketplacePluginPath) Marketplace=$($entry.source.path)"
    }
}

foreach ($pack in $Packs) {
    $tempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("workflow-pack-smoke-" + [System.Guid]::NewGuid().ToString("N"))
    New-Item -ItemType Directory -Path $tempRoot -Force | Out-Null

    try {
        $codexHome = Join-Path $tempRoot ".codex"
        $pluginRoot = Join-Path $tempRoot "plugins"
        $marketplacePath = Join-Path $tempRoot ".agents/plugins/marketplace.json"

        & $installer -Pack $pack -SourceRoot $Root -CodexHome $codexHome -PluginRoot $pluginRoot -MarketplacePath $marketplacePath -SkipCodexCliCheck | Out-Host

        if ($pack -ne $CorePackName) {
            Assert-PackInstalled -TempRoot $tempRoot -PackName $CorePackName -ExpectedDependency $true
        }
        Assert-PackInstalled -TempRoot $tempRoot -PackName $pack -ExpectedDependency $false

        Write-Host "Smoke install passed for $pack"
    } finally {
        if (Test-Path -LiteralPath $tempRoot) {
            Remove-Item -LiteralPath $tempRoot -Recurse -Force
        }
    }
}

Write-Host "PowerShell smoke installation passed for $($Packs.Count) pack(s)."
