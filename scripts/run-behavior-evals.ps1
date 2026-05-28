param(
    [string]$EvalPath = "evals/core-agent-pack/behavior-evals.json",
    [string]$ResultsPath = "",
    [switch]$PlanOnly
)

$ErrorActionPreference = "Stop"

function Read-Json([string]$Path, [string]$Label) {
    if (-not (Test-Path -LiteralPath $Path)) { throw "Missing ${Label}: $Path" }
    try {
        return Get-Content -Raw -Path $Path | ConvertFrom-Json
    } catch {
        throw "Invalid JSON in ${Label}: $($_.Exception.Message)"
    }
}

function Require-Field($Object, [string]$Field, [string]$Context) {
    if ($null -eq $Object.PSObject.Properties[$Field] -or [string]::IsNullOrWhiteSpace([string]$Object.$Field)) {
        throw "$Context missing required field '$Field'."
    }
}

$evalSet = Read-Json -Path $EvalPath -Label "behavior eval contract"
Require-Field $evalSet "pack" "Behavior eval contract"
Require-Field $evalSet "version" "Behavior eval contract"
Require-Field $evalSet "schema_version" "Behavior eval contract"
if ($null -eq $evalSet.default_pass_threshold) { throw "Behavior eval contract missing default_pass_threshold." }
if (-not $evalSet.evals -or @($evalSet.evals).Count -eq 0) { throw "Behavior eval contract has no evals." }

$evalIds = New-Object 'System.Collections.Generic.HashSet[string]'
foreach ($eval in @($evalSet.evals)) {
    foreach ($field in @("id", "skill", "severity", "prompt")) {
        Require-Field $eval $field "Eval"
    }
    if (-not $evalIds.Add([string]$eval.id)) { throw "Duplicate behavior eval id: $($eval.id)" }
    if (-not $eval.capabilities) { throw "Eval $($eval.id) missing capabilities." }
    if (-not $eval.critical_expected_behaviors -or @($eval.critical_expected_behaviors).Count -eq 0) { throw "Eval $($eval.id) missing critical_expected_behaviors." }
    if (-not $eval.failure_modes -or @($eval.failure_modes).Count -eq 0) { throw "Eval $($eval.id) missing failure_modes." }
    if (-not $eval.assertions) { throw "Eval $($eval.id) missing assertions." }
}

if ($PlanOnly) {
    Write-Host "Behavior eval contract is valid. $(@($evalSet.evals).Count) eval(s) declared for $($evalSet.pack)@$($evalSet.version)."
    Write-Host "Plan-only mode does not execute an agent or mark behavior as passed. Provide -ResultsPath with real judged results to enforce the gate."
    exit 0
}

if ([string]::IsNullOrWhiteSpace($ResultsPath)) {
    throw "ResultsPath is required unless -PlanOnly is used."
}

$resultsSet = Read-Json -Path $ResultsPath -Label "behavior eval results"
if ($resultsSet.pack -ne $evalSet.pack) { throw "Results pack mismatch. Expected=$($evalSet.pack) Found=$($resultsSet.pack)" }
if ($resultsSet.version -ne $evalSet.version) { throw "Results version mismatch. Expected=$($evalSet.version) Found=$($resultsSet.version)" }
if (-not $resultsSet.results) { throw "Behavior eval results missing results array." }

$resultMap = @{}
foreach ($result in @($resultsSet.results)) {
    foreach ($field in @("id", "passed", "score", "critical_failures", "judge_summary")) {
        if ($null -eq $result.PSObject.Properties[$field]) { throw "Result missing required field '$field'." }
    }
    $resultMap[[string]$result.id] = $result
}

$failures = New-Object System.Collections.Generic.List[string]
foreach ($eval in @($evalSet.evals)) {
    if (-not $resultMap.ContainsKey([string]$eval.id)) {
        $failures.Add("Missing result for eval $($eval.id)") | Out-Null
        continue
    }
    $result = $resultMap[[string]$eval.id]
    $threshold = $eval.pass_threshold
    if ($null -eq $threshold) { $threshold = $evalSet.default_pass_threshold }
    if ([double]$result.score -lt [double]$threshold) {
        $failures.Add("Eval $($eval.id) score $($result.score) below threshold $threshold") | Out-Null
    }
    if ($result.passed -ne $true) {
        $failures.Add("Eval $($eval.id) did not pass: $($result.judge_summary)") | Out-Null
    }
    if (@($result.critical_failures).Count -gt 0) {
        $failures.Add("Eval $($eval.id) has critical failures: $(@($result.critical_failures) -join '; ')") | Out-Null
    }
}

if ($failures.Count -gt 0) {
    $failures | ForEach-Object { Write-Error $_ }
    exit 1
}

Write-Host "Behavior eval results passed for $($evalSet.pack)@$($evalSet.version). Checked $(@($evalSet.evals).Count) eval(s)."
