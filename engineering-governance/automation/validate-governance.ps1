$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot

function Read-Utf8Text {
    param (
        [Parameter(Mandatory = $true)]
        [string]$Path
    )

    Get-Content -LiteralPath $Path -Raw -Encoding UTF8
}

function Write-FailureLine {
    param (
        [Parameter(Mandatory = $true)]
        [string]$Message
    )

    [Console]::Error.WriteLine($Message)
}

$requiredFiles = @(
    "README.md",
    "ENGINEERING_STANDARD.md",
    "DELIVERY_RECORD.md",
    "principles/engineering-principles.md",
    "principles/coupling-and-boundaries.md",
    "principles/permission-principles.md",
    "knowledge/agent-map.md",
    "knowledge/record-system.md",
    "knowledge/progressive-disclosure.md",
    "process/sdd-tdd-harness-flow.md",
    "process/review-gates.md",
    "process/release-flow.md",
    "process/incident-and-change-control.md",
    "templates/feature-spec.md",
    "templates/module-design.md",
    "templates/permission-design.md",
    "templates/permission-review.md",
    "templates/test-plan.md",
    "templates/api-contract.md",
    "templates/data-change.md",
    "templates/release-note.md",
    "checklists/spec-review.md",
    "checklists/human-approval.md",
    "checklists/context-review.md",
    "checklists/module-review.md",
    "checklists/code-review.md",
    "checklists/test-review.md",
    "checklists/expression-review.md",
    "checklists/security-review.md",
    "checklists/permission-review.md",
    "checklists/release-gate.md",
    "runtime/runtime-harness.md",
    "runtime/phase-and-mode.md",
    "runtime/lifecycle-hooks.md",
    "runtime/health-check.md",
    "runtime/review-artifacts.md",
    "maintenance/garbage-collection.md",
    "maintenance/doc-gardening.md",
    "maintenance/quality-score.md",
    "maintenance/tech-debt-tracker.md",
    "automation/ci-policy.md",
    "automation/lint-and-format-policy.md",
    "automation/test-harness-policy.md",
    "automation/security-scan-policy.md",
    "automation/dependency-policy.md",
    "automation/permissions-audit-policy.md",
    "automation/runtime-harness-policy.md",
    "automation/knowledge-lint-policy.md",
    "automation/garbage-collection-policy.md",
    "automation/validate-governance.ps1"
)

$missingFiles = @()
foreach ($file in $requiredFiles) {
    $path = Join-Path $Root $file
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        $missingFiles += $file
    }
}

if ($missingFiles.Count -gt 0) {
    Write-FailureLine "Missing required files:"
    foreach ($file in $missingFiles) {
        Write-FailureLine " - $file"
    }
    exit 1
}

$forbiddenMarkers = @(
    ("T" + "ODO"),
    ("T" + "BD"),
    ("待" + "定"),
    ("以后" + "再说")
)

$forbiddenHits = @()
$markdownFiles = Get-ChildItem -LiteralPath $Root -Recurse -File -Filter "*.md"
foreach ($markdownFile in $markdownFiles) {
    $content = Read-Utf8Text $markdownFile.FullName
    $relativePath = $markdownFile.FullName.Substring($Root.Length).TrimStart([char[]]@('\', '/'))

    foreach ($marker in $forbiddenMarkers) {
        if ($content.IndexOf($marker, [System.StringComparison]::OrdinalIgnoreCase) -ge 0) {
            $forbiddenHits += "$relativePath contains forbidden marker: $marker"
        }
    }
}

if ($forbiddenHits.Count -gt 0) {
    Write-FailureLine "Forbidden markers found:"
    foreach ($hit in $forbiddenHits) {
        Write-FailureLine " - $hit"
    }
    exit 1
}

$requiredPhrases = @{
    "ENGINEERING_STANDARD.md" = @(
        'Codex 的交付不是“代码生成完成”',
        "Gate 失败不能口头跳过",
        'Level 3 变更必须有 `permission-design.md` 和 `permission-review.md`'
    )
    "DELIVERY_RECORD.md" = @(
        "验证结果",
        "未覆盖风险"
    )
    "principles/coupling-and-boundaries.md" = @(
        "5 句话"
    )
    "principles/permission-principles.md" = @(
        "默认拒绝"
    )
    "knowledge/agent-map.md" = @(
        "地图"
    )
    "knowledge/record-system.md" = @(
        "记录系统"
    )
    "knowledge/progressive-disclosure.md" = @(
        "渐进式披露"
    )
    "process/sdd-tdd-harness-flow.md" = @(
        "SDD",
        "TDD",
        "Human Approval Gate"
    )
    "checklists/human-approval.md" = @(
        "审核主动权在人的手里",
        "随时修改"
    )
    "checklists/context-review.md" = @(
        "最初目标"
    )
    "checklists/expression-review.md" = @(
        "表达效果"
    )
    "automation/test-harness-policy.md" = @(
        "验证证据"
    )
    "runtime/phase-and-mode.md" = @(
        "phase: design | build | fix | release"
    )
    "runtime/lifecycle-hooks.md" = @(
        "PreAction"
    )
    "runtime/review-artifacts.md" = @(
        "StopReview"
    )
    "maintenance/garbage-collection.md" = @(
        "垃圾回收"
    )
    "maintenance/doc-gardening.md" = @(
        "doc-gardening"
    )
    "maintenance/quality-score.md" = @(
        "质量评分"
    )
    "automation/runtime-harness-policy.md" = @(
        "Runtime Harness"
    )
    "automation/knowledge-lint-policy.md" = @(
        "交叉链接"
    )
    "automation/garbage-collection-policy.md" = @(
        "熵"
    )
}

$missingPhrases = @()
foreach ($file in $requiredPhrases.Keys) {
    $path = Join-Path $Root $file
    $content = Read-Utf8Text $path

    foreach ($phrase in $requiredPhrases[$file]) {
        if (-not $content.Contains($phrase)) {
            $missingPhrases += "$file missing phrase: $phrase"
        }
    }
}

if ($missingPhrases.Count -gt 0) {
    Write-FailureLine "Missing required phrases:"
    foreach ($missingPhrase in $missingPhrases) {
        Write-FailureLine " - $missingPhrase"
    }
    exit 1
}

$checklistFiles = @(
    "checklists/spec-review.md",
    "checklists/human-approval.md",
    "checklists/context-review.md",
    "checklists/module-review.md",
    "checklists/code-review.md",
    "checklists/test-review.md",
    "checklists/expression-review.md",
    "checklists/security-review.md",
    "checklists/permission-review.md",
    "checklists/release-gate.md"
)

$checklistFailures = @()
foreach ($file in $checklistFiles) {
    $path = Join-Path $Root $file
    $lines = (Read-Utf8Text $path) -split "`r?`n"
    $uncheckedCount = @(
        $lines | Where-Object {
            $_ -match '^- \[ \]'
        }
    ).Count

    if ($uncheckedCount -lt 5) {
        $checklistFailures += "$file has $uncheckedCount unchecked checklist lines"
    }
}

if ($checklistFailures.Count -gt 0) {
    Write-FailureLine "Checklist files need at least 5 unchecked items:"
    foreach ($failure in $checklistFailures) {
        Write-FailureLine " - $failure"
    }
    exit 1
}

Write-Output "Governance validation passed."
