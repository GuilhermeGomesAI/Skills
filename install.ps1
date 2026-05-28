[CmdletBinding()]
param(
    [string]$Pack = "core-agent-pack",
    [string]$Repository = "rodrigopu/Workflow-Packs-for-Codex",
    [string]$Ref = "main",
    [string]$SourceRoot = "",
    [string]$CodexHome = $env:CODEX_HOME,
    [string]$PluginRoot = $env:CODEX_PLUGIN_ROOT,
    [string]$MarketplacePath = $env:CODEX_MARKETPLACE_PATH,
    [switch]$SkipSkillFallback,
    [switch]$SkipMarketplace,
    [switch]$SkipCoreDependency,
    [switch]$SkipCodexCliCheck,
    [switch]$ApproveCodexCliElevation
)

$ErrorActionPreference = "Stop"
$CorePackName = "core-agent-pack"
$script:RepositoryArchiveWorkDir = ""

function Default-UserHome {
    if (-not [string]::IsNullOrWhiteSpace($HOME)) { return $HOME }
    return [Environment]::GetFolderPath("UserProfile")
}

function Normalize-Path([string]$Path) {
    return [System.IO.Path]::GetFullPath($Path)
}

function Ensure-Directory([string]$Path) {
    if (-not (Test-Path -LiteralPath $Path)) {
        New-Item -ItemType Directory -Path $Path -Force | Out-Null
    }
}

function Get-GitHubToken {
    if (-not [string]::IsNullOrWhiteSpace($env:GH_TOKEN)) { return $env:GH_TOKEN }
    if (-not [string]::IsNullOrWhiteSpace($env:GITHUB_TOKEN)) { return $env:GITHUB_TOKEN }

    $gh = Get-Command gh -ErrorAction SilentlyContinue
    if ($gh) {
        try {
            $token = (& gh auth token 2>$null | Select-Object -First 1)
            if (-not [string]::IsNullOrWhiteSpace($token)) { return $token.Trim() }
        } catch {
            return ""
        }
    }

    return ""
}

function Test-AccessDeniedMessage([string]$Message) {
    return ($Message -match "Access denied|Access is denied|Acesso negado|UnauthorizedAccess|Permission denied")
}

function Test-CodexCliAccess {
    $cmd = Get-Command codex -ErrorAction SilentlyContinue
    if (-not $cmd) {
        return [pscustomobject]@{
            Status = "not-found"
            Source = ""
            Message = "Codex CLI was not found in PATH."
            Version = ""
        }
    }

    $source = $cmd.Source
    try {
        $output = & $source --version 2>&1
        $exitCode = $LASTEXITCODE
        $message = ($output | Out-String).Trim()
        if ($exitCode -eq 0) {
            return [pscustomobject]@{
                Status = "ok"
                Source = $source
                Message = "Codex CLI is executable."
                Version = $message
            }
        }

        $status = "failed"
        if (Test-AccessDeniedMessage -Message $message) {
            $status = "access-denied"
        }

        return [pscustomobject]@{
            Status = $status
            Source = $source
            Message = $message
            Version = ""
        }
    } catch {
        $message = $_.Exception.Message
        $status = "failed"
        if (Test-AccessDeniedMessage -Message $message) {
            $status = "access-denied"
        }

        return [pscustomobject]@{
            Status = $status
            Source = $source
            Message = $message
            Version = ""
        }
    }
}

function Ask-UserApproval([string]$Question) {
    if ($ApproveCodexCliElevation) { return $true }
    if (-not [Environment]::UserInteractive) { return $false }

    try {
        $answer = Read-Host "$Question [y/N]"
        return ($answer -match "^(y|yes|s|sim)$")
    } catch {
        return $false
    }
}

function Invoke-ElevatedCodexCliCheck([string]$CodexPath) {
    if ([string]::IsNullOrWhiteSpace($CodexPath)) { return }

    $escapedPath = $CodexPath.Replace("'", "''")
    $command = @"
`$ErrorActionPreference = 'Continue'
Write-Host 'Checking Codex CLI with elevated user approval...'
Write-Host 'Path: $escapedPath'
& '$escapedPath' --version
Write-Host ''
Write-Host 'This check does not change WindowsApps permissions or file ownership.'
Write-Host 'If Access denied still appears, install/use a standalone Codex CLI or run from a normal terminal outside the packaged app context.'
Read-Host 'Press Enter to close'
"@
    $encoded = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($command))

    try {
        Start-Process -FilePath "powershell.exe" -ArgumentList @("-NoProfile", "-ExecutionPolicy", "Bypass", "-EncodedCommand", $encoded) -Verb RunAs -Wait
    } catch {
        Write-Warning "Could not open the elevated Codex CLI check: $($_.Exception.Message)"
    }
}

function Request-CodexCliApproval {
    if ($SkipCodexCliCheck) { return }

    $result = Test-CodexCliAccess
    if ($result.Status -eq "ok") {
        Write-Host "Codex CLI check passed: $($result.Version)"
        return
    }

    if ($result.Status -eq "not-found") {
        Write-Warning "Codex CLI was not found in PATH. The pack was installed, but CLI plugin validation cannot run from this terminal."
        return
    }

    if ($result.Status -ne "access-denied") {
        Write-Warning "Codex CLI check did not pass: $($result.Message)"
        return
    }

    Write-Warning "Codex CLI returned Access denied. Path: $($result.Source)"
    Write-Host "The installer will not modify WindowsApps ACLs, take ownership, or bypass Windows security."
    Write-Host "It can open a separate elevated PowerShell only to test 'codex --version' with explicit user approval."

    if (Ask-UserApproval -Question "Open the elevated Codex CLI check now?") {
        Invoke-ElevatedCodexCliCheck -CodexPath $result.Source
    } else {
        Write-Host "Skipped elevated Codex CLI check. Pack installation still completed."
    }
}

function Get-RepositoryArchive([string]$RepositoryName, [string]$RefName) {
    $workDir = Join-Path ([System.IO.Path]::GetTempPath()) ("workflow-packs-" + [System.Guid]::NewGuid().ToString("N"))
    Ensure-Directory $workDir
    $script:RepositoryArchiveWorkDir = $workDir

    $zipPath = Join-Path $workDir "repo.zip"
    $extractPath = Join-Path $workDir "repo"
    $headers = @{
        "User-Agent" = "workflow-packs-for-codex-installer"
        "Accept" = "application/vnd.github+json"
    }

    $token = Get-GitHubToken
    if (-not [string]::IsNullOrWhiteSpace($token)) {
        $headers["Authorization"] = "Bearer $token"
    }

    $url = "https://api.github.com/repos/$RepositoryName/zipball/$RefName"
    try {
        Invoke-WebRequest -Uri $url -Headers $headers -OutFile $zipPath -UseBasicParsing
    } catch {
        throw "Could not download $RepositoryName@$RefName. For private repos, run 'gh auth login' first or set GH_TOKEN/GITHUB_TOKEN with repo access. Original error: $($_.Exception.Message)"
    }

    Expand-Archive -Path $zipPath -DestinationPath $extractPath -Force
    $root = Get-ChildItem -Path $extractPath -Directory | Select-Object -First 1
    if (-not $root) { throw "Archive did not contain a repository root." }

    return $root.FullName
}

function Cleanup-RepositoryArchive {
    if ([string]::IsNullOrWhiteSpace($script:RepositoryArchiveWorkDir)) { return }
    if (-not (Test-Path -LiteralPath $script:RepositoryArchiveWorkDir)) { return }

    try {
        Remove-Item -LiteralPath $script:RepositoryArchiveWorkDir -Recurse -Force -ErrorAction Stop
        Write-Host "Cleaned temporary repository archive."
    } catch {
        Write-Warning "Could not clean temporary repository archive at ${script:RepositoryArchiveWorkDir}: $($_.Exception.Message)"
    }
}

function Resolve-SourceRoot {
    if (-not [string]::IsNullOrWhiteSpace($SourceRoot)) {
        return (Resolve-Path -LiteralPath $SourceRoot).Path
    }

    if (-not [string]::IsNullOrWhiteSpace($PSScriptRoot)) {
        $localPack = Join-Path $PSScriptRoot ("plugins/" + $Pack)
        if (Test-Path -LiteralPath $localPack) {
            return $PSScriptRoot
        }
    }

    return Get-RepositoryArchive -RepositoryName $Repository -RefName $Ref
}

$UserHome = Default-UserHome
if ([string]::IsNullOrWhiteSpace($CodexHome)) { $CodexHome = Join-Path $UserHome ".codex" }
if ([string]::IsNullOrWhiteSpace($PluginRoot)) { $PluginRoot = Join-Path $UserHome "plugins" }
if ([string]::IsNullOrWhiteSpace($MarketplacePath)) { $MarketplacePath = Join-Path $UserHome ".agents/plugins/marketplace.json" }

$CodexHome = Normalize-Path $CodexHome
$PluginRoot = Normalize-Path $PluginRoot
$MarketplacePath = Normalize-Path $MarketplacePath
$SkillsRoot = Join-Path $CodexHome "skills"
$InstallStateRoot = Join-Path $CodexHome "workflow-packs"
$BackupRoot = Join-Path $InstallStateRoot ("backups/" + (Get-Date -Format "yyyyMMdd-HHmmss"))

function Assert-ChildPath([string]$TargetPath, [string]$AllowedRoot) {
    $target = Normalize-Path $TargetPath
    $root = Normalize-Path $AllowedRoot
    $trimChars = [char[]]@([System.IO.Path]::DirectorySeparatorChar, [System.IO.Path]::AltDirectorySeparatorChar)
    $rootWithSeparator = $root.TrimEnd($trimChars) + [System.IO.Path]::DirectorySeparatorChar

    if (($target -ne $root) -and (-not $target.StartsWith($rootWithSeparator, [System.StringComparison]::OrdinalIgnoreCase))) {
        throw "Refusing to write outside allowed root. Target=$target Root=$root"
    }
}

function Get-MarketplacePluginPath([string]$PackName, [string]$PluginTarget) {
    $defaultPluginRoot = Normalize-Path (Join-Path $UserHome "plugins")
    $currentPluginRoot = Normalize-Path $PluginRoot
    if ($currentPluginRoot -eq $defaultPluginRoot) {
        return "./plugins/$PackName"
    }
    return (Normalize-Path $PluginTarget)
}

function Backup-ExistingPath([string]$Path) {
    if (-not (Test-Path -LiteralPath $Path)) { return }

    Ensure-Directory $BackupRoot
    $leaf = Split-Path -Leaf $Path
    $backup = Join-Path $BackupRoot $leaf
    if (Test-Path -LiteralPath $backup) {
        $backup = Join-Path $BackupRoot ($leaf + "-" + [System.Guid]::NewGuid().ToString("N"))
    }

    Copy-Item -LiteralPath $Path -Destination $backup -Recurse -Force
}

function Copy-Clean([string]$Source, [string]$Target, [string]$AllowedRoot) {
    Assert-ChildPath -TargetPath $Target -AllowedRoot $AllowedRoot
    if (-not (Test-Path -LiteralPath $Source)) {
        throw "Missing source path: $Source"
    }

    Backup-ExistingPath -Path $Target
    if (Test-Path -LiteralPath $Target) {
        Remove-Item -LiteralPath $Target -Recurse -Force
    }

    Ensure-Directory (Split-Path -Parent $Target)
    Copy-Item -LiteralPath $Source -Destination $Target -Recurse -Force
}

function Write-PostInstallPrompt([string]$PackName, [string]$GuidePath, [string]$MatrixPath) {
    $promptPath = Join-Path $InstallStateRoot "$PackName.post-install.md"
    $content = @"
# Post-Install Setup: $PackName

After restarting Codex, run this setup request:

```
Use the installed $PackName workflow pack. Read the connection guide at $GuidePath and the machine-readable matrix at $MatrixPath. Identify the smallest connector/plugin set that improves my actual workflow, explain benefit, data touched, and fallback for each item, ask approval before requesting any connection, and propose automations as drafts only.
```

Rules:

- Do not connect tools without explicit approval.
- Do not create, modify, or schedule automations without explicit approval.
- For regulated or high-risk work, keep human review before external actions or conclusions.
"@
    $content | Set-Content -Path $promptPath -Encoding UTF8
    return $promptPath
}

function Install-WorkflowPack([string]$PackName, [switch]$AsDependency) {
    $PackPath = Join-Path $ResolvedSourceRoot ("plugins/" + $PackName)
    $ManifestPath = Join-Path $PackPath ".codex-plugin/plugin.json"
    $SkillsPath = Join-Path $PackPath "skills"

    if (-not (Test-Path -LiteralPath $ManifestPath)) { throw "Pack manifest not found: $ManifestPath" }
    if (-not (Test-Path -LiteralPath $SkillsPath)) { throw "Pack skills folder not found: $SkillsPath" }

    $Manifest = Get-Content -Raw -Path $ManifestPath | ConvertFrom-Json
    if ($Manifest.name -ne $PackName) {
        throw "Pack name mismatch. Requested '$PackName' but manifest says '$($Manifest.name)'."
    }

    $PluginTarget = Join-Path $PluginRoot $PackName
    if ($AsDependency) {
        Write-Host "Installing required dependency $PackName to $PluginTarget"
    } else {
        Write-Host "Installing plugin $PackName to $PluginTarget"
    }
    Copy-Clean -Source $PackPath -Target $PluginTarget -AllowedRoot $PluginRoot

    $GuidePath = Join-Path $PluginTarget "shared/connection-automation-guide.md"
    $MatrixSourcePath = Join-Path $ResolvedSourceRoot "quality/connection-automation-matrix.json"
    $MatrixTargetPath = Join-Path $PluginTarget "quality/connection-automation-matrix.json"
    if (Test-Path -LiteralPath $MatrixSourcePath) {
        Ensure-Directory (Split-Path -Parent $MatrixTargetPath)
        Copy-Item -LiteralPath $MatrixSourcePath -Destination $MatrixTargetPath -Force
    } else {
        Write-Warning "Connection automation matrix not found at $MatrixSourcePath. Post-install setup will fall back to the guide only."
    }
    $PostInstallPromptPath = Write-PostInstallPrompt -PackName $PackName -GuidePath $GuidePath -MatrixPath $MatrixTargetPath

    $InstalledSkills = @()
    if (-not $SkipSkillFallback) {
        Get-ChildItem -Path $SkillsPath -Directory | ForEach-Object {
            $skillTarget = Join-Path $SkillsRoot $_.Name
            Write-Host "Installing skill fallback $($_.Name) to $skillTarget"
            Copy-Clean -Source $_.FullName -Target $skillTarget -AllowedRoot $SkillsRoot
            $InstalledSkills += $_.Name
        }
    }

    if (-not $SkipMarketplace) {
        $MarketplaceDir = Split-Path -Parent $MarketplacePath
        Ensure-Directory $MarketplaceDir

        if (Test-Path -LiteralPath $MarketplacePath) {
            $Marketplace = Get-Content -Raw -Path $MarketplacePath | ConvertFrom-Json
        } else {
            $Marketplace = [pscustomobject]@{
                name = "workflow-packs-for-codex"
                interface = [pscustomobject]@{ displayName = "Workflow Packs for Codex" }
                plugins = @()
            }
        }

        if ($null -eq $Marketplace.interface) {
            $Marketplace | Add-Member -NotePropertyName "interface" -NotePropertyValue ([pscustomobject]@{ displayName = "Workflow Packs for Codex" })
        }
        if ($null -eq $Marketplace.plugins) {
            $Marketplace | Add-Member -NotePropertyName "plugins" -NotePropertyValue @()
        }

        $existingPlugins = @($Marketplace.plugins) | Where-Object { $_.name -ne $PackName }
        $installationPolicy = "AVAILABLE"
        if ($PackName -eq $CorePackName) { $installationPolicy = "INSTALLED_BY_DEFAULT" }

        $category = "Productivity"
        if ($Manifest.interface -and $Manifest.interface.category) { $category = $Manifest.interface.category }
        $MarketplacePluginPath = Get-MarketplacePluginPath -PackName $PackName -PluginTarget $PluginTarget

        $entry = [pscustomobject]@{
            name = $PackName
            source = [pscustomobject]@{
                source = "local"
                path = $MarketplacePluginPath
            }
            policy = [pscustomobject]@{
                installation = $installationPolicy
                authentication = "ON_INSTALL"
            }
            category = $category
        }

        $Marketplace.plugins = @(@($existingPlugins) + @($entry))
        $Marketplace | ConvertTo-Json -Depth 20 | Set-Content -Path $MarketplacePath -Encoding UTF8
        Write-Host "Registered marketplace entry for $PackName at $MarketplacePath"
    }

    $state = [pscustomobject]@{
        pack = $PackName
        repository = $Repository
        ref = $Ref
        installedAt = (Get-Date).ToString("o")
        pluginPath = $PluginTarget
        codexHome = $CodexHome
        marketplacePath = $MarketplacePath
        marketplacePluginPath = (Get-MarketplacePluginPath -PackName $PackName -PluginTarget $PluginTarget)
        installedAsDependency = [bool]$AsDependency
        skillFallbackInstalled = -not $SkipSkillFallback
        skills = $InstalledSkills
        connectionAutomationGuidePath = $GuidePath
        connectionAutomationMatrixPath = $MatrixTargetPath
        postInstallPromptPath = $PostInstallPromptPath
    }
    $statePath = Join-Path $InstallStateRoot "$PackName.installed.json"
    $state | ConvertTo-Json -Depth 20 | Set-Content -Path $statePath -Encoding UTF8

    return [pscustomobject]@{
        Pack = $PackName
        StatePath = $statePath
        Skills = $InstalledSkills
        Dependency = [bool]$AsDependency
        PostInstallPromptPath = $PostInstallPromptPath
    }
}

try {
    $RequestedPack = $Pack
    $ResolvedSourceRoot = Resolve-SourceRoot

    Ensure-Directory $CodexHome
    Ensure-Directory $PluginRoot
    Ensure-Directory $SkillsRoot
    Ensure-Directory $InstallStateRoot

    $InstallResults = @()
    if (($RequestedPack -ne $CorePackName) -and (-not $SkipCoreDependency)) {
        Write-Host "Core dependency enabled: installing $CorePackName before $RequestedPack."
        $InstallResults += Install-WorkflowPack -PackName $CorePackName -AsDependency
    } elseif (($RequestedPack -ne $CorePackName) -and $SkipCoreDependency) {
        Write-Warning "Skipping core dependency. Vertical packs are designed to run with $CorePackName installed."
    }

    $InstallResults += Install-WorkflowPack -PackName $RequestedPack

    Write-Host ""
    Write-Host "Installed pack(s): $((@($InstallResults) | ForEach-Object { $_.Pack }) -join ', ')"
    foreach ($result in @($InstallResults)) {
        Write-Host "Install state for $($result.Pack): $($result.StatePath)"
        Write-Host "Post-install setup prompt for $($result.Pack): $($result.PostInstallPromptPath)"
    }
    if (Test-Path -LiteralPath $BackupRoot) {
        Write-Host "Backup created: $BackupRoot"
    }

    Request-CodexCliApproval
    Write-Host "Restart Codex to pick up new plugins and skills, then run the generated post-install setup prompt."
} finally {
    Cleanup-RepositoryArchive
}
