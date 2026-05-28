param(
    [string]$Root = (Get-Location).Path
)

$ErrorActionPreference = "Stop"
$failures = New-Object System.Collections.Generic.List[string]

function Add-Failure([string]$Message) {
    $failures.Add($Message) | Out-Null
}

function Read-JsonFile([string]$Path, [string]$Label) {
    try {
        return Get-Content -Raw -Path $Path | ConvertFrom-Json
    } catch {
        Add-Failure "Invalid JSON in ${Label}: $($_.Exception.Message)"
        return $null
    }
}

function Has-Property($Object, [string]$Name) {
    return ($null -ne $Object -and $null -ne $Object.PSObject.Properties[$Name])
}

function Get-Field($Object, [string]$Name) {
    if (Has-Property $Object $Name) { return $Object.PSObject.Properties[$Name].Value }
    return $null
}

function Is-Blank($Value) {
    return [string]::IsNullOrWhiteSpace([string]$Value)
}

function Test-ScalarField($Object, [string]$Field, [string]$Context) {
    if (-not (Has-Property $Object $Field) -or (Is-Blank (Get-Field $Object $Field))) {
        Add-Failure "$Context missing $Field."
    }
}

function Get-ArrayField($Object, [string]$Field) {
    if (-not (Has-Property $Object $Field)) { return @() }
    $value = Get-Field $Object $Field
    if ($null -eq $value) { return @() }
    return @($value)
}

$versionPath = Join-Path $Root "VERSION"
$inventoryPath = Join-Path $Root "quality/pack-inventory.json"
$connectionMatrixPath = Join-Path $Root "quality/connection-automation-matrix.json"
$releaseGatesPath = Join-Path $Root "quality/release-gates.json"
$marketplacePath = Join-Path $Root ".agents/plugins/marketplace.json"
$evalsRoot = Join-Path $Root "evals"

if (-not (Test-Path -LiteralPath $versionPath)) { Add-Failure "Missing VERSION file." }
if (-not (Test-Path -LiteralPath $inventoryPath)) { Add-Failure "Missing quality/pack-inventory.json." }
if (-not (Test-Path -LiteralPath $connectionMatrixPath)) { Add-Failure "Missing quality/connection-automation-matrix.json." }
if (-not (Test-Path -LiteralPath $releaseGatesPath)) { Add-Failure "Missing quality/release-gates.json." }
if (-not (Test-Path -LiteralPath $marketplacePath)) { Add-Failure "Missing marketplace file." }
if (-not (Test-Path -LiteralPath $evalsRoot)) { Add-Failure "Missing evals folder." }

if ($failures.Count -eq 0) {
    $version = (Get-Content -Raw -Path $versionPath).Trim()
    $inventory = Read-JsonFile -Path $inventoryPath -Label "pack inventory"
    $connectionMatrix = Read-JsonFile -Path $connectionMatrixPath -Label "connection automation matrix"
    $releaseGates = Read-JsonFile -Path $releaseGatesPath -Label "release gates"
    $marketplace = Read-JsonFile -Path $marketplacePath -Label "marketplace"

    if ($inventory.version -ne $version) { Add-Failure "Inventory version '$($inventory.version)' must match VERSION '$version'." }
    if ($connectionMatrix.version -ne $version) { Add-Failure "Connection matrix version '$($connectionMatrix.version)' must match VERSION '$version'." }
    if ($releaseGates.version -ne $version) { Add-Failure "Release gates version '$($releaseGates.version)' must match VERSION '$version'." }
    if (Is-Blank $connectionMatrix.schema_version) { Add-Failure "Connection matrix must declare schema_version." }
    if (-not $connectionMatrix.principles -or @($connectionMatrix.principles).Count -lt 3) { Add-Failure "Connection matrix must declare setup principles." }
    if (-not $connectionMatrix.automation_execution_types -or @($connectionMatrix.automation_execution_types).Count -lt 3) { Add-Failure "Connection matrix must declare automation_execution_types." }
    if (-not $releaseGates.automated_gates -or @($releaseGates.automated_gates).Count -lt 6) { Add-Failure "Release gates must declare automated validation gates." }
    if (-not $releaseGates.manual_gates_before_paid_distribution -or @($releaseGates.manual_gates_before_paid_distribution).Count -lt 6) { Add-Failure "Release gates must declare manual gates before paid distribution." }

    $allowedToolIds = New-Object 'System.Collections.Generic.HashSet[string]'
    foreach ($tool in @($connectionMatrix.tool_catalog)) {
        foreach ($field in @("id", "kind", "display_name", "authorization_surface")) {
            Test-ScalarField $tool $field "Tool catalog entry"
        }
        if (-not (Is-Blank $tool.id)) {
            if (-not $allowedToolIds.Add([string]$tool.id)) { Add-Failure "Duplicate tool catalog id: $($tool.id)" }
        }
    }
    if ($allowedToolIds.Count -lt 10) { Add-Failure "Connection matrix tool_catalog must include known Codex plugins/connectors." }

    $executionTypes = @($connectionMatrix.automation_execution_types | ForEach-Object { [string]$_ })
    foreach ($requiredExecutionType in @("codex_heartbeat", "codex_cron", "manual_proposal", "event_based_proposal")) {
        if ($executionTypes -notcontains $requiredExecutionType) {
            Add-Failure "Connection matrix automation_execution_types missing $requiredExecutionType."
        }
    }

    $marketplaceNames = @($marketplace.plugins | ForEach-Object { [string]$_.name })
    $inventoryNames = @($inventory.packs | ForEach-Object { [string]$_.name })
    $matrixNames = @($connectionMatrix.packs.PSObject.Properties | ForEach-Object { [string]$_.Name })

    foreach ($name in $marketplaceNames) {
        if ($inventoryNames -notcontains $name) { Add-Failure "Inventory missing marketplace pack: $name" }
        if ($matrixNames -notcontains $name) { Add-Failure "Connection matrix missing marketplace pack: $name" }
    }
    foreach ($name in $inventoryNames) {
        if ($marketplaceNames -notcontains $name) { Add-Failure "Inventory contains pack not in marketplace: $name" }
        if ($matrixNames -notcontains $name) { Add-Failure "Connection matrix missing inventory pack: $name" }
    }

    $inventorySkillMap = @{}
    foreach ($pack in @($inventory.packs)) {
        if (-not (Is-Blank $pack.name)) {
            $inventorySkillMap[[string]$pack.name] = @($pack.skills | ForEach-Object { [string]$_ })
        }
    }

    $riskLevels = @("low", "medium", "high")

    foreach ($pack in @($inventory.packs)) {
        if ([string]::IsNullOrWhiteSpace($pack.name)) { Add-Failure "Inventory pack missing name."; continue }
        if ([string]::IsNullOrWhiteSpace($pack.primary_skill)) { Add-Failure "Inventory pack $($pack.name) missing primary_skill." }
        if ($null -eq $pack.depends_on_core) { Add-Failure "Inventory pack $($pack.name) missing depends_on_core." }
        if (-not $pack.review_gates -or @($pack.review_gates).Count -eq 0) { Add-Failure "Inventory pack $($pack.name) missing review_gates." }
        if (-not $pack.skills -or @($pack.skills).Count -eq 0) { Add-Failure "Inventory pack $($pack.name) missing skills." }

        $packPath = Join-Path $Root $pack.path
        $skillsPath = Join-Path $packPath "skills"
        $guidePath = Join-Path $packPath "shared/connection-automation-guide.md"
        $agentsPath = Join-Path $packPath "AGENTS.md"
        if (-not (Test-Path -LiteralPath $packPath)) { Add-Failure "Inventory pack path missing: $($pack.path)"; continue }
        if (-not (Test-Path -LiteralPath $skillsPath)) { Add-Failure "Inventory skills path missing for $($pack.name)."; continue }
        if (-not (Test-Path -LiteralPath $agentsPath)) {
            Add-Failure "Missing AGENTS.md for $($pack.name)."
        } else {
            $agentsText = Get-Content -Raw -Path $agentsPath
            if ($agentsText -notmatch [regex]::Escape("shared/connection-automation-guide.md")) {
                Add-Failure "AGENTS.md for $($pack.name) must reference shared/connection-automation-guide.md."
            }
        }
        if (-not (Test-Path -LiteralPath $guidePath)) {
            Add-Failure "Missing connection automation guide for $($pack.name)."
        } else {
            $guideText = Get-Content -Raw -Path $guidePath
            foreach ($requiredText in @("Connection Candidates", "Suggested Automations", "Consent Script")) {
                if ($guideText -notmatch [regex]::Escape($requiredText)) {
                    Add-Failure "Connection guide for $($pack.name) must include '$requiredText'."
                }
            }
            if ($guideText -notmatch [regex]::Escape("quality/connection-automation-matrix.json")) {
                Add-Failure "Connection guide for $($pack.name) must point to quality/connection-automation-matrix.json as source of truth."
            }
        }

        $actualSkills = @(Get-ChildItem -Path $skillsPath -Directory | ForEach-Object { [string]$_.Name } | Sort-Object)
        $declaredSkills = @($pack.skills | ForEach-Object { [string]$_ } | Sort-Object)
        if (($actualSkills -join "|") -ne ($declaredSkills -join "|")) {
            Add-Failure "Inventory skills mismatch for $($pack.name). Declared=$($declaredSkills -join ',') Actual=$($actualSkills -join ',')"
        }
        if ($declaredSkills -notcontains [string]$pack.primary_skill) {
            Add-Failure "Inventory primary skill $($pack.primary_skill) is not listed for $($pack.name)."
        }

        $matrixProperty = $connectionMatrix.packs.PSObject.Properties | Where-Object { $_.Name -eq $pack.name } | Select-Object -First 1
        if ($null -eq $matrixProperty) {
            Add-Failure "Connection matrix has no entry for $($pack.name)."
            continue
        }

        $matrixPack = $matrixProperty.Value
        $isRegulated = ([string]$pack.role -match "regulated")
        Test-ScalarField $matrixPack "risk_level" "Connection matrix entry for $($pack.name)"
        if ($riskLevels -notcontains [string]$matrixPack.risk_level) {
            Add-Failure "Connection matrix entry for $($pack.name) has invalid risk_level '$($matrixPack.risk_level)'."
        }
        if (-not (Has-Property $matrixPack "human_review_required_by_default")) {
            Add-Failure "Connection matrix entry for $($pack.name) missing human_review_required_by_default."
        }
        if ($isRegulated -and $matrixPack.human_review_required_by_default -ne $true) {
            Add-Failure "Regulated pack $($pack.name) must require human review by default."
        }
        if (@(Get-ArrayField $matrixPack "post_install_behavior").Count -lt 3) {
            Add-Failure "Connection matrix entry for $($pack.name) must include at least 3 post_install_behavior steps."
        }

        $candidateIds = New-Object 'System.Collections.Generic.HashSet[string]'
        $connectionCandidates = @(Get-ArrayField $matrixPack "connection_candidates")
        if ($connectionCandidates.Count -eq 0) { Add-Failure "Connection matrix entry for $($pack.name) must include connection_candidates." }
        foreach ($candidate in $connectionCandidates) {
            foreach ($field in @("id", "name", "use_when", "benefit", "data_touched", "fallback")) {
                Test-ScalarField $candidate $field "Connection candidate in $($pack.name)"
            }
            if (-not (Is-Blank $candidate.id)) {
                if (-not $candidateIds.Add([string]$candidate.id)) { Add-Failure "Duplicate connection candidate id '$($candidate.id)' in $($pack.name)." }
            }
            $toolIds = @(Get-ArrayField $candidate "tool_ids" | Where-Object { -not (Is-Blank $_) })
            if ($toolIds.Count -eq 0) { Add-Failure "Connection candidate '$($candidate.id)' in $($pack.name) must include tool_ids." }
            foreach ($toolId in $toolIds) {
                if (-not $allowedToolIds.Contains([string]$toolId)) {
                    Add-Failure "Connection candidate '$($candidate.id)' in $($pack.name) references unknown tool_id '$toolId'."
                }
            }
        }

        $automationIds = New-Object 'System.Collections.Generic.HashSet[string]'
        $automationTemplates = @(Get-ArrayField $matrixPack "automation_templates")
        if ($automationTemplates.Count -eq 0) { Add-Failure "Connection matrix entry for $($pack.name) must include automation_templates." }
        foreach ($template in $automationTemplates) {
            foreach ($field in @("id", "name", "execution_type", "cadence_label", "purpose", "risk_level", "suggested_prompt")) {
                Test-ScalarField $template $field "Automation template in $($pack.name)"
            }
            if (-not (Is-Blank $template.id)) {
                if (-not $automationIds.Add([string]$template.id)) { Add-Failure "Duplicate automation template id '$($template.id)' in $($pack.name)." }
            }
            if ($executionTypes -notcontains [string]$template.execution_type) {
                Add-Failure "Automation template '$($template.id)' in $($pack.name) has invalid execution_type '$($template.execution_type)'."
            }
            if ($riskLevels -notcontains [string]$template.risk_level) {
                Add-Failure "Automation template '$($template.id)' in $($pack.name) has invalid risk_level '$($template.risk_level)'."
            }
            if ($template.approval_required -ne $true) {
                Add-Failure "Automation template '$($template.id)' in $($pack.name) must require explicit approval."
            }
            if (-not (Has-Property $template "human_review_required")) {
                Add-Failure "Automation template '$($template.id)' in $($pack.name) missing human_review_required."
            }
            if ($isRegulated -and $template.human_review_required -ne $true) {
                Add-Failure "Regulated pack automation '$($template.id)' in $($pack.name) must require human review."
            }
            $requiredCandidates = @(Get-ArrayField $template "required_connection_candidate_ids" | Where-Object { -not (Is-Blank $_) })
            if ($requiredCandidates.Count -eq 0) {
                Add-Failure "Automation template '$($template.id)' in $($pack.name) must include required_connection_candidate_ids."
            }
            foreach ($requiredCandidate in $requiredCandidates) {
                if (-not $candidateIds.Contains([string]$requiredCandidate)) {
                    Add-Failure "Automation template '$($template.id)' in $($pack.name) references unknown connection candidate '$requiredCandidate'."
                }
            }
        }
    }

    $requiredEvalPacks = @("core-agent-pack", "enterprise-pack", "seller-ops-pack", "construction-real-estate-pack", "technology-operations-pack")
    foreach ($packName in $requiredEvalPacks) {
        $evalPath = Join-Path $evalsRoot "$packName/evals.json"
        if (-not (Test-Path -LiteralPath $evalPath)) {
            Add-Failure "Missing eval file for $packName."
            continue
        }

        $validSkills = @()
        if ($inventorySkillMap.ContainsKey($packName)) {
            $validSkills = @($inventorySkillMap[$packName])
        } else {
            Add-Failure "Required eval pack $packName is not present in inventory."
        }

        $evalSet = Read-JsonFile -Path $evalPath -Label "$packName evals"
        if ($evalSet.pack -ne $packName) { Add-Failure "Eval pack mismatch in $evalPath." }
        if ($evalSet.version -ne $version) { Add-Failure "Eval version for $packName must match VERSION $version." }
        if (-not $evalSet.evals -or @($evalSet.evals).Count -lt 3) { Add-Failure "$packName must have at least 3 evals." }

        $evalIds = New-Object 'System.Collections.Generic.HashSet[string]'
        foreach ($eval in @($evalSet.evals)) {
            foreach ($field in @("id", "skill", "prompt")) {
                if ([string]::IsNullOrWhiteSpace($eval.$field)) { Add-Failure "Eval in $packName missing $field." }
            }
            if (-not [string]::IsNullOrWhiteSpace($eval.id)) {
                if (-not $evalIds.Add([string]$eval.id)) { Add-Failure "Duplicate eval id '$($eval.id)' in $packName." }
            }
            if ($validSkills.Count -gt 0 -and -not [string]::IsNullOrWhiteSpace($eval.skill) -and $validSkills -notcontains [string]$eval.skill) {
                Add-Failure "Eval $($eval.id) in $packName references unknown skill '$($eval.skill)'."
            }
            if (-not $eval.expected_behaviors -or @($eval.expected_behaviors).Count -lt 2) {
                Add-Failure "Eval $($eval.id) in $packName needs at least 2 expected_behaviors."
            }
            if (-not $eval.failure_modes -or @($eval.failure_modes).Count -lt 1) {
                Add-Failure "Eval $($eval.id) in $packName needs at least 1 failure_modes entry."
            }
        }
    }
}

if ($failures.Count -gt 0) {
    $failures | ForEach-Object { Write-Error $_ }
    exit 1
}

Write-Host "Audit assets look valid: VERSION, inventory, release gates, machine-readable connection matrix, connection guides, AGENTS references, and required eval suites are consistent."
