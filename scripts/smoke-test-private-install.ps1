param(
    [string]$Root = (Get-Location).Path,
    [string]$Pack = "core-agent-pack",
    [string]$Repository = "rodrigopu/Workflow-Packs-for-Codex",
    [string]$Ref = "main"
)

$ErrorActionPreference = "Stop"
$sourceInstaller = Join-Path $Root "install.ps1"
if (-not (Test-Path -LiteralPath $sourceInstaller)) {
    throw "Missing installer: $sourceInstaller"
}

function Assert-PathExists([string]$Path, [string]$Label) {
    if ([string]::IsNullOrWhiteSpace($Path) -or -not (Test-Path -LiteralPath $Path)) {
        throw "Missing ${Label}: $Path"
    }
}

function Assert-NoTokenLeak([string]$Path) {
    $tokenCandidates = @($env:GH_TOKEN, $env:GITHUB_TOKEN) | Where-Object { -not [string]::IsNullOrWhiteSpace($_) }
    if ($tokenCandidates.Count -eq 0) { return }
    $text = Get-Content -Raw -Path $Path
    foreach ($token in $tokenCandidates) {
        if ($text.Contains($token)) {
            throw "Token leaked into $Path"
        }
    }
}

$tempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("workflow-pack-private-smoke-" + [System.Guid]::NewGuid().ToString("N"))
try {
    $installerDir = Join-Path $tempRoot "installer"
    $codexHome = Join-Path $tempRoot ".codex"
    $pluginRoot = Join-Path $tempRoot "plugins"
    $marketplacePath = Join-Path $tempRoot ".agents/plugins/marketplace.json"
    New-Item -ItemType Directory -Path $installerDir -Force | Out-Null
    Copy-Item -LiteralPath $sourceInstaller -Destination (Join-Path $installerDir "install.ps1") -Force

    $installer = Join-Path $installerDir "install.ps1"
    $output = & $installer -Pack $Pack -Repository $Repository -Ref $Ref -CodexHome $codexHome -PluginRoot $pluginRoot -MarketplacePath $marketplacePath -SkipCodexCliCheck 2>&1
    $output | Out-Host
    $outputText = ($output | Out-String)
    if ($outputText -notmatch "Cleaned temporary repository archive") {
        throw "Remote installer did not report cleanup of the downloaded private repository archive."
    }

    $statePath = Join-Path $codexHome "workflow-packs/$Pack.installed.json"
    Assert-PathExists -Path (Join-Path $pluginRoot $Pack) -Label "$Pack plugin"
    Assert-PathExists -Path $statePath -Label "$Pack install state"
    Assert-PathExists -Path $marketplacePath -Label "marketplace"

    $state = Get-Content -Raw -Path $statePath | ConvertFrom-Json
    if ($state.repository -ne $Repository) { throw "State repository mismatch. Expected=$Repository Found=$($state.repository)" }
    if ($state.ref -ne $Ref) { throw "State ref mismatch. Expected=$Ref Found=$($state.ref)" }
    Assert-PathExists -Path ([string]$state.connectionAutomationGuidePath) -Label "$Pack connection automation guide"
    Assert-PathExists -Path ([string]$state.connectionAutomationMatrixPath) -Label "$Pack connection automation matrix"
    Assert-PathExists -Path ([string]$state.postInstallPromptPath) -Label "$Pack post-install prompt"

    $marketplace = Get-Content -Raw -Path $marketplacePath | ConvertFrom-Json
    $entry = @($marketplace.plugins) | Where-Object { $_.name -eq $Pack } | Select-Object -First 1
    if (-not $entry) { throw "Marketplace missing $Pack." }
    if ($entry.source.path -ne $state.marketplacePluginPath) {
        throw "Marketplace path and state marketplacePluginPath differ for $Pack."
    }
    Assert-PathExists -Path ([string]$entry.source.path) -Label "$Pack marketplace plugin path"

    Assert-NoTokenLeak -Path $statePath
    Assert-NoTokenLeak -Path $marketplacePath

    Write-Host "Private repository PowerShell install smoke test passed for $Pack@$Ref."
} finally {
    if (Test-Path -LiteralPath $tempRoot) {
        Remove-Item -LiteralPath $tempRoot -Recurse -Force
    }
}
