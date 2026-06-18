# Engineering Governance Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build a complete `engineering-governance/` documentation package with principles, processes, templates, review checklists, automation policy, Runtime Harness guidance, and a runnable validation harness.

**Architecture:** The package is documentation-first and validation-backed. The approved design document remains the source of truth, while the generated governance package splits it into small files with one responsibility each. Runtime Harness guidance defines platform-neutral state, hooks, health checks, and review artifacts. A PowerShell validation harness checks required files, required rules, checklist structure, runtime requirements, and forbidden unfinished markers.

**Tech Stack:** Markdown, PowerShell 5+, local filesystem validation, optional Git if the package is later moved into a repository.

---

## Source Spec

Use this approved design document as the source of truth:

- `outputs/2026-06-17-engineering-governance-design.md`

This plan writes user-facing deliverables under:

- `outputs/engineering-governance/`

Current workspace note: `C:\Users\lhr\Documents\Codex\2026-06-17\harness` is not a Git repository, so commit steps are recorded as optional adoption steps for a future repository.

## Scope Check

The spec covers several areas: SDD/TDD/Harness, module boundaries, permissions, review gates, templates, checklists, automation, and Codex collaboration. They are not independent products; they form one governance package. A single implementation plan is acceptable because each task produces one coherent slice of the same package and the final validation harness verifies the package as a whole.

## File Structure

Create these files:

- `outputs/engineering-governance/README.md`: quick-start entry point and usage guide.
- `outputs/engineering-governance/ENGINEERING_STANDARD.md`: complete standard and normative rules.
- `outputs/engineering-governance/principles/engineering-principles.md`: core engineering principles.
- `outputs/engineering-governance/principles/coupling-and-boundaries.md`: module boundary and coupling rules.
- `outputs/engineering-governance/principles/permission-principles.md`: engineering and business permission principles.
- `outputs/engineering-governance/knowledge/agent-map.md`: short navigation map for humans and agents.
- `outputs/engineering-governance/knowledge/record-system.md`: repository-as-record-system policy.
- `outputs/engineering-governance/knowledge/progressive-disclosure.md`: progressive disclosure strategy for context.
- `outputs/engineering-governance/process/sdd-tdd-harness-flow.md`: development workflow.
- `outputs/engineering-governance/process/review-gates.md`: gate definitions and evidence rules.
- `outputs/engineering-governance/process/release-flow.md`: release and rollback flow.
- `outputs/engineering-governance/process/incident-and-change-control.md`: incident, exception, and change control rules.
- `outputs/engineering-governance/templates/feature-spec.md`: feature specification template.
- `outputs/engineering-governance/templates/module-design.md`: module design template.
- `outputs/engineering-governance/templates/permission-design.md`: permission design template.
- `outputs/engineering-governance/templates/permission-review.md`: Level 3 permission review template.
- `outputs/engineering-governance/templates/test-plan.md`: test plan template.
- `outputs/engineering-governance/templates/api-contract.md`: API contract template.
- `outputs/engineering-governance/templates/data-change.md`: data change template.
- `outputs/engineering-governance/templates/release-note.md`: release note template.
- `outputs/engineering-governance/checklists/spec-review.md`: specification review checklist.
- `outputs/engineering-governance/checklists/human-approval.md`: human approval and control checklist.
- `outputs/engineering-governance/checklists/context-review.md`: goal, project background, and business scenario review checklist.
- `outputs/engineering-governance/checklists/module-review.md`: module review checklist.
- `outputs/engineering-governance/checklists/code-review.md`: code review checklist.
- `outputs/engineering-governance/checklists/test-review.md`: test review checklist.
- `outputs/engineering-governance/checklists/expression-review.md`: human readability and expression effectiveness review checklist.
- `outputs/engineering-governance/checklists/security-review.md`: security review checklist.
- `outputs/engineering-governance/checklists/permission-review.md`: permission review checklist.
- `outputs/engineering-governance/checklists/release-gate.md`: release gate checklist.
- `outputs/engineering-governance/runtime/runtime-harness.md`: platform-neutral Runtime Harness overview.
- `outputs/engineering-governance/runtime/phase-and-mode.md`: phase/mode state model.
- `outputs/engineering-governance/runtime/lifecycle-hooks.md`: lifecycle hook contract.
- `outputs/engineering-governance/runtime/health-check.md`: health check requirements.
- `outputs/engineering-governance/runtime/review-artifacts.md`: review report and evidence artifacts.
- `outputs/engineering-governance/maintenance/garbage-collection.md`: entropy and cleanup mechanism.
- `outputs/engineering-governance/maintenance/doc-gardening.md`: documentation gardening policy.
- `outputs/engineering-governance/maintenance/quality-score.md`: quality scoring policy.
- `outputs/engineering-governance/maintenance/tech-debt-tracker.md`: technical debt tracker.
- `outputs/engineering-governance/automation/ci-policy.md`: CI policy.
- `outputs/engineering-governance/automation/lint-and-format-policy.md`: lint and format policy.
- `outputs/engineering-governance/automation/test-harness-policy.md`: test harness policy.
- `outputs/engineering-governance/automation/security-scan-policy.md`: security scan policy.
- `outputs/engineering-governance/automation/dependency-policy.md`: dependency policy.
- `outputs/engineering-governance/automation/permissions-audit-policy.md`: permissions audit policy.
- `outputs/engineering-governance/automation/runtime-harness-policy.md`: runtime harness automation policy.
- `outputs/engineering-governance/automation/knowledge-lint-policy.md`: knowledge-base lint and cross-link policy.
- `outputs/engineering-governance/automation/garbage-collection-policy.md`: automated entropy and cleanup scan policy.
- `outputs/engineering-governance/automation/validate-governance.ps1`: runnable validation harness.

## Task 1: Create Validation Harness First

**Files:**
- Create: `outputs/engineering-governance/automation/validate-governance.ps1`

- [ ] **Step 1: Create package and automation directories**

Run:

```powershell
New-Item -ItemType Directory -Force outputs\engineering-governance\automation
```

Expected: directory exists at `outputs\engineering-governance\automation`.

- [ ] **Step 2: Add the validation harness**

Create `outputs/engineering-governance/automation/validate-governance.ps1` with this content:

```powershell
$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot
$requiredFiles = @(
  "README.md",
  "ENGINEERING_STANDARD.md",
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

$missing = @()
foreach ($file in $requiredFiles) {
  $path = Join-Path $Root $file
  if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
    $missing += $file
  }
}

if ($missing.Count -gt 0) {
  Write-Error ("Missing required files:`n" + ($missing -join "`n"))
  exit 1
}

$forbidden = @("T" + "ODO", "T" + "BD", "待" + "定", "以后" + "再说")
$violations = @()
foreach ($file in $requiredFiles) {
  if ($file -like "*.ps1") {
    continue
  }
  $path = Join-Path $Root $file
  $text = Get-Content -LiteralPath $path -Raw -Encoding UTF8
  foreach ($token in $forbidden) {
    if ($text.Contains($token)) {
      $violations += "$file contains forbidden marker $token"
    }
  }
}

$requiredPhrases = @(
  @{ File = "ENGINEERING_STANDARD.md"; Text = "Codex 的交付不是“代码生成完成”" },
  @{ File = "ENGINEERING_STANDARD.md"; Text = "Gate 失败不能口头跳过" },
  @{ File = "ENGINEERING_STANDARD.md"; Text = "Level 3 变更必须有 `permission-design.md` 和 `permission-review.md`" },
  @{ File = "principles/coupling-and-boundaries.md"; Text = "5 句话" },
  @{ File = "principles/permission-principles.md"; Text = "默认拒绝" },
  @{ File = "knowledge/agent-map.md"; Text = "地图" },
  @{ File = "knowledge/record-system.md"; Text = "记录系统" },
  @{ File = "knowledge/progressive-disclosure.md"; Text = "渐进式披露" },
  @{ File = "process/sdd-tdd-harness-flow.md"; Text = "SDD" },
  @{ File = "process/sdd-tdd-harness-flow.md"; Text = "TDD" },
  @{ File = "process/sdd-tdd-harness-flow.md"; Text = "Human Approval Gate" },
  @{ File = "checklists/human-approval.md"; Text = "审核主动权在人的手里" },
  @{ File = "checklists/human-approval.md"; Text = "随时修改" },
  @{ File = "checklists/context-review.md"; Text = "最初目标" },
  @{ File = "checklists/expression-review.md"; Text = "表达效果" },
  @{ File = "automation/test-harness-policy.md"; Text = "验证证据" },
  @{ File = "runtime/phase-and-mode.md"; Text = "phase: design | build | fix | release" },
  @{ File = "runtime/lifecycle-hooks.md"; Text = "PreAction" },
  @{ File = "runtime/review-artifacts.md"; Text = "StopReview" },
  @{ File = "maintenance/garbage-collection.md"; Text = "垃圾回收" },
  @{ File = "maintenance/doc-gardening.md"; Text = "doc-gardening" },
  @{ File = "maintenance/quality-score.md"; Text = "质量评分" },
  @{ File = "automation/runtime-harness-policy.md"; Text = "Runtime Harness" },
  @{ File = "automation/knowledge-lint-policy.md"; Text = "交叉链接" },
  @{ File = "automation/garbage-collection-policy.md"; Text = "熵" }
)

foreach ($rule in $requiredPhrases) {
  $path = Join-Path $Root $rule.File
  $text = Get-Content -LiteralPath $path -Raw -Encoding UTF8
  if (-not $text.Contains($rule.Text)) {
    $violations += "$($rule.File) missing required phrase: $($rule.Text)"
  }
}

$checklists = @(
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

foreach ($file in $checklists) {
  $path = Join-Path $Root $file
  $items = Select-String -LiteralPath $path -Pattern '^- \[ \]' -Encoding UTF8
  if ($items.Count -lt 5) {
    $violations += "$file must contain at least five unchecked checklist items"
  }
}

if ($violations.Count -gt 0) {
  Write-Error ("Governance validation failed:`n" + ($violations -join "`n"))
  exit 1
}

Write-Output "Governance validation passed."
```

- [ ] **Step 3: Run validation and verify it fails for missing files**

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File outputs\engineering-governance\automation\validate-governance.ps1
```

Expected: FAIL with `Missing required files` because the package content has not been created.

## Task 2: Create Root Documents

**Files:**
- Create: `outputs/engineering-governance/README.md`
- Create: `outputs/engineering-governance/ENGINEERING_STANDARD.md`

- [ ] **Step 1: Create root document files from the approved design**

Use `outputs/2026-06-17-engineering-governance-design.md` as the source.

`README.md` must contain these sections:

```markdown
# Engineering Governance

## 这是什么
## 什么时候使用
## 变更分级
## 标准流程
## 必须产物
## Gate 是什么
## 人工批准 Gate
## 人工纠偏与修改循环
## 目标背景与业务场景审查
## 表达效果审查
## Codex 协作原则
## Runtime Harness
## 如何验证
```

`ENGINEERING_STANDARD.md` must contain these sections:

```markdown
# Engineering Standard

## 1. 目标
## 2. 三层治理体系
## 3. 变更分级
## 4. SDD + TDD + Harness
## 5. 模块边界与耦合度
## 6. 工程权限
## 7. 业务权限
## 8. 审查 Gate
## 9. 自动化门禁
## 10. Gate 豁免
## 11. Codex / AI 协作
## 12. Runtime Harness
## 13. 人工批准 Gate
## 14. 人工纠偏与修改循环
## 15. 目标背景与业务场景审查
## 16. 表达效果审查
## 17. 交付记录
## 18. 强制规则
```

- [ ] **Step 2: Include mandatory rules in `ENGINEERING_STANDARD.md`**

Add these exact rule statements:

```markdown
- Codex 也必须遵守 SDD + TDD + Harness 流程。
- 模块必须能用 5 句话说明职责、非职责、依赖、调用方和测试方式。
- Level 3 变更必须有 `permission-design.md` 和 `permission-review.md`。
- Gate 失败不能口头跳过，必须有书面豁免。
- Codex 的交付不是“代码生成完成”，而是“规格、测试、实现、验证证据、风险说明”一起完成。
- 没有模板产物的变更，不允许只靠聊天记录或口头说明进入实现和发布。
- Runtime Harness 必须维护 phase/mode，保护密钥和敏感文件，生成可复查的审查报告。
- 审核主动权在人的手里；没有人类明确批准，不得进入下一阶段。
- 每个阶段必须允许人类随时修改、调整、退回和重写，避免方向错误进入后续阶段。
- 每个步骤必须进行目标背景与业务场景人工审查，确认文档方向、业务前提和验收标准正确。
- 每个步骤必须进行表达效果人工审查，确认内容清楚、可执行、可验证。
```

- [ ] **Step 3: Run validation and verify remaining missing files**

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File outputs\engineering-governance\automation\validate-governance.ps1
```

Expected: FAIL with missing files under `principles/`, `process/`, `templates/`, `checklists/`, `runtime/`, and automation policy files.

## Task 3: Create Principle Documents

**Files:**
- Create: `outputs/engineering-governance/principles/engineering-principles.md`
- Create: `outputs/engineering-governance/principles/coupling-and-boundaries.md`
- Create: `outputs/engineering-governance/principles/permission-principles.md`

- [ ] **Step 1: Create `principles/engineering-principles.md`**

Include these sections and rules:

```markdown
# Engineering Principles

## 不可妥协的底线
- SDD 先于实现。
- TDD 先于功能代码。
- Harness 必须可重复验证。
- 最小权限是默认策略。
- 模块必须低耦合高内聚。
- 关键决策、权限变更、发布、豁免和风险接受必须留痕。
- 高风险变更必须具备回滚方案。

## 分级治理
## 证据优先
## 人工审查与自动化检查
```

- [ ] **Step 2: Create `principles/coupling-and-boundaries.md`**

Include these sections and rules:

```markdown
# Coupling And Boundaries

## 5 句话模块准入规则
新增模块必须能说明：它负责什么、它不负责什么、它依赖什么、谁依赖它、如何测试它。

## 单一职责
## 依赖方向
## 禁止隐式耦合
## 禁止跨层直连
## 稳定接口
## 可替换性
## 变更影响面
```

- [ ] **Step 3: Create `principles/permission-principles.md`**

Include these sections and rules:

```markdown
# Permission Principles

## 最小权限
## 默认拒绝
没有明确授权时，一律拒绝访问。

## 工程权限
## 业务权限
## 服务端可信上下文
## 数据权限与功能权限分离
## 租户隔离
## 审计日志
```

- [ ] **Step 4: Run validation and verify process/template/checklist files are still missing**

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File outputs\engineering-governance\automation\validate-governance.ps1
```

Expected: FAIL with remaining missing files outside `principles/`.

## Task 4: Create Knowledge Harness Documents

**Files:**
- Create: `outputs/engineering-governance/knowledge/agent-map.md`
- Create: `outputs/engineering-governance/knowledge/record-system.md`
- Create: `outputs/engineering-governance/knowledge/progressive-disclosure.md`

- [ ] **Step 1: Create knowledge directory and agent map**

Create `outputs/engineering-governance/knowledge/agent-map.md` with these sections:

```markdown
# Agent Map

## 目的
给人类和智能体一张地图，而不是一本巨大手册。

## 快速入口
## 事实来源
## 常用流程
## 常用模板
## 常用审查
## 如何继续深入
```

- [ ] **Step 2: Create record system policy**

Create `outputs/engineering-governance/knowledge/record-system.md` with these sections:

```markdown
# Record System

## 仓库作为记录系统
重要上下文必须进入版本化文档，不能只存在于聊天记录、口头说明或个人记忆中。

## 事实来源
## 所有者
## 更新时间
## 适用范围
## 交叉链接
## 失效处理
```

- [ ] **Step 3: Create progressive disclosure policy**

Create `outputs/engineering-governance/knowledge/progressive-disclosure.md` with these sections:

```markdown
# Progressive Disclosure

## 渐进式披露
智能体和人类应从短入口开始，再按索引进入深层文档。

## 短入口
## 索引
## 深层文档
## 上下文预算
## 过载防护
```

- [ ] **Step 4: Run validation and verify process/template/checklist/runtime/maintenance/automation files are still missing**

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File outputs\engineering-governance\automation\validate-governance.ps1
```

Expected: FAIL with remaining missing files outside `knowledge/`.

## Task 5: Create Process Documents

**Files:**
- Create: `outputs/engineering-governance/process/sdd-tdd-harness-flow.md`
- Create: `outputs/engineering-governance/process/review-gates.md`
- Create: `outputs/engineering-governance/process/release-flow.md`
- Create: `outputs/engineering-governance/process/incident-and-change-control.md`

- [ ] **Step 1: Create `process/sdd-tdd-harness-flow.md`**

Include the workflow exactly:

```text
Idea / Request
  -> Intake
  -> Human Approval Gate
  -> SDD
  -> Spec Review Gate
  -> Human Approval Gate
  -> TDD
  -> Test Review Gate
  -> Human Approval Gate
  -> Implementation
  -> Harness Verification
  -> Code Review Gate
  -> Security / Permission Review Gate
  -> Human Approval Gate
  -> Release Gate
  -> Delivery Record
```

Also include sections for SDD required content, TDD required content, and Harness evidence.

- [ ] **Step 2: Create `process/review-gates.md`**

Include definitions for:

```markdown
# Review Gates

## Gate 的定义
## Level 1 Gate
## Level 2 Gate
## Level 3 Gate
## Gate 证据
## Gate 豁免
```

Include this exact sentence:

```markdown
Gate 失败不能口头跳过。
```

- [ ] **Step 3: Create `process/release-flow.md`**

Include sections for build, migration dry-run, smoke test, rollback readiness, release record, and post-release observation.

- [ ] **Step 4: Create `process/incident-and-change-control.md`**

Include sections for emergency change classification, approval record, temporary risk acceptance, follow-up repair, and audit trail.

- [ ] **Step 5: Run validation and verify template/checklist/automation files are still missing**

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File outputs\engineering-governance\automation\validate-governance.ps1
```

Expected: FAIL with remaining missing files outside `process/`.

## Task 6: Create Templates

**Files:**
- Create: `outputs/engineering-governance/templates/feature-spec.md`
- Create: `outputs/engineering-governance/templates/module-design.md`
- Create: `outputs/engineering-governance/templates/permission-design.md`
- Create: `outputs/engineering-governance/templates/permission-review.md`
- Create: `outputs/engineering-governance/templates/test-plan.md`
- Create: `outputs/engineering-governance/templates/api-contract.md`
- Create: `outputs/engineering-governance/templates/data-change.md`
- Create: `outputs/engineering-governance/templates/release-note.md`

- [ ] **Step 1: Create all template files with concrete headings**

Use these headings:

```markdown
# Feature Spec
## 背景
## 目标
## 范围
## 非目标
## 用户场景
## 变更分级
## 验收标准
## 边界条件
## 失败场景
## 权限影响
## 数据影响
## 发布影响
## Harness 验证
## 人工批准记录
```

```markdown
# Module Design
## 模块名称
## 模块职责
## 模块不负责什么
## 对外接口
## 依赖模块
## 被依赖方
## 数据输入输出
## 错误处理
## 权限边界
## 测试边界
## 5 句话模块说明
```

```markdown
# Permission Design
## 认证方式
## 角色模型
## 权限模型
## 资源边界
## 数据范围
## 接口鉴权
## 前端权限展示
## 后端权限强制
## 租户隔离
## 越权风险
## 审计日志
## 异常处理
## 降级策略
## 测试用例
```

```markdown
# Permission Review
## 审查对象
## 关联权限设计
## 角色与权限矩阵
## 接口鉴权审查
## 数据权限审查
## 租户隔离审查
## 默认拒绝审查
## 审计日志审查
## 权限回归证据
## 剩余风险
## 人工批准记录
```

```markdown
# Test Plan
## 单元测试
## 集成测试
## E2E 测试
## 权限测试
## 安全测试
## 回归测试
## 手工验证
## 未覆盖范围
## 测试数据
## 验证命令
```

```markdown
# API Contract
## 接口路径
## 方法
## 请求
## 响应
## 错误码
## 鉴权要求
## 数据权限
## 兼容性
## 版本策略
```

```markdown
# Data Change
## 数据对象
## 迁移方式
## 缓存影响
## 索引影响
## 回滚方案
## 数据修复
## 验证方式
```

```markdown
# Release Note
## 发布内容
## 关联规格
## 验证证据
## 权限影响
## 数据影响
## 风险
## 回滚方式
## 上线后观察点
```

- [ ] **Step 2: Run validation and verify checklist and automation files are still missing**

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File outputs\engineering-governance\automation\validate-governance.ps1
```

Expected: FAIL with remaining missing files under `checklists/` and automation policy files.

## Task 7: Create Checklists

**Files:**
- Create: `outputs/engineering-governance/checklists/spec-review.md`
- Create: `outputs/engineering-governance/checklists/human-approval.md`
- Create: `outputs/engineering-governance/checklists/context-review.md`
- Create: `outputs/engineering-governance/checklists/module-review.md`
- Create: `outputs/engineering-governance/checklists/code-review.md`
- Create: `outputs/engineering-governance/checklists/test-review.md`
- Create: `outputs/engineering-governance/checklists/expression-review.md`
- Create: `outputs/engineering-governance/checklists/security-review.md`
- Create: `outputs/engineering-governance/checklists/permission-review.md`
- Create: `outputs/engineering-governance/checklists/release-gate.md`

- [ ] **Step 1: Create checklist files with unchecked items**

Each checklist must contain at least five lines that begin with `- [ ]`.

Minimum checklist content:

```markdown
# Spec Review
- [ ] 目标明确。
- [ ] 非目标明确。
- [ ] 验收标准可测试。
- [ ] 边界条件已覆盖。
- [ ] 失败场景已覆盖。
- [ ] 权限影响已说明。
```

```markdown
# Human Approval
- [ ] 审核主动权在人的手里。
- [ ] 当前阶段产物已经交给人类审阅。
- [ ] 人类可以修改、批注、退回或批准当前产物。
- [ ] 人类可以随时修改、调整、退回和重写当前阶段产物。
- [ ] 没有人类明确批准，不进入下一阶段。
- [ ] 需求拆解和需求文档批准后，才进入技术设计或实现。
- [ ] 技术实现批准后，才进入发布或交付。
- [ ] 发现方向、目标、业务场景、权限边界或验收标准错误时，立即停止推进并回到人工纠偏。
```

```markdown
# Context Review
- [ ] 最初目标没有在文档中漂移。
- [ ] 项目背景真实、完整，没有编造业务前提。
- [ ] 业务场景覆盖主要用户、角色、流程和边界。
- [ ] 非目标清楚，未把暂不做的内容纳入范围。
- [ ] 验收标准能证明业务目标被满足。
- [ ] 权限、安全、数据和发布影响与业务场景一致。
```

```markdown
# Module Review
- [ ] 模块职责单一。
- [ ] 模块不负责的内容明确。
- [ ] 依赖方向合理。
- [ ] 不存在循环依赖。
- [ ] 没有绕过权限边界。
- [ ] 模块可以独立测试。
```

```markdown
# Code Review
- [ ] 代码符合既有架构。
- [ ] 没有扩大无关范围。
- [ ] 错误处理路径清晰。
- [ ] 日志不包含密钥或敏感数据。
- [ ] 变更影响面已说明。
- [ ] 验证证据已提供。
```

```markdown
# Test Review
- [ ] 单元测试覆盖核心规则。
- [ ] 集成测试覆盖模块协作。
- [ ] 权限测试覆盖拒绝路径。
- [ ] 回归测试覆盖历史风险。
- [ ] 手工验证范围明确。
- [ ] 未覆盖风险已说明。
```

```markdown
# Expression Review
- [ ] 表达效果清楚，读者能理解目标、边界和下一步。
- [ ] 句子具体、可执行、可验证。
- [ ] 没有抽象口号或只有原则没有动作。
- [ ] 模板字段能引导填写者产出有效信息。
- [ ] 审查清单能被逐项勾选。
- [ ] 风险、豁免、权限、回滚和验证证据表达清楚。
```

```markdown
# Security Review
- [ ] 没有真实密钥进入代码或日志。
- [ ] 敏感操作有审计日志。
- [ ] 输入校验覆盖危险路径。
- [ ] 依赖风险已检查。
- [ ] 越权风险已检查。
- [ ] Gate 豁免具备书面记录。
```

```markdown
# Permission Review
- [ ] 默认拒绝策略已落实。
- [ ] 后端执行权限强制。
- [ ] 客户端身份声明未被信任。
- [ ] 数据权限和功能权限分离。
- [ ] 租户隔离覆盖查询、缓存、队列、文件和日志。
- [ ] Level 3 变更包含 `permission-design.md`。
```

```markdown
# Release Gate
- [ ] CI 通过。
- [ ] 构建通过。
- [ ] 迁移 dry-run 通过。
- [ ] Smoke test 通过。
- [ ] 回滚方案可执行。
- [ ] 发布记录包含风险和观察点。
```

- [ ] **Step 2: Run validation and verify automation policy files are still missing**

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File outputs\engineering-governance\automation\validate-governance.ps1
```

Expected: FAIL with remaining missing files under `runtime/` and automation policy files.

## Task 8: Create Runtime Harness Documents

**Files:**
- Create: `outputs/engineering-governance/runtime/runtime-harness.md`
- Create: `outputs/engineering-governance/runtime/phase-and-mode.md`
- Create: `outputs/engineering-governance/runtime/lifecycle-hooks.md`
- Create: `outputs/engineering-governance/runtime/health-check.md`
- Create: `outputs/engineering-governance/runtime/review-artifacts.md`

- [ ] **Step 1: Create runtime directory and overview**

Create `outputs/engineering-governance/runtime/runtime-harness.md` with these sections:

```markdown
# Runtime Harness

## 目的
Runtime Harness 将工程规范变成运行时反馈闭环。它不替代 SDD、TDD、Gate 和人工审查，而是提供状态、钩子、健康检查和审查记录。

## 平台无关结构
## 平台映射
## 和文档治理的关系
## 和 CI 的关系
## 和 Harness-Starter 的关系
```

- [ ] **Step 2: Create phase and mode document**

Create `outputs/engineering-governance/runtime/phase-and-mode.md` with this required content:

```markdown
# Phase And Mode

## 状态字段
- `phase: design | build | fix | release`
- `mode: full | hotfix | tweak`

## Phase
- `design`：规格和方案阶段，允许较多文档变更，但不得进入实现。
- `build`：正常实现阶段，执行完整检查。
- `fix`：缺陷修复阶段，重点限制变更范围。
- `release`：发布阶段，强调验证证据、回滚和发布后观察。

## Mode
- `full`：完整治理，所有规则生效。
- `hotfix`：紧急修复，允许压缩部分流程，但必须保留风险记录、验证证据和事后补齐。
- `tweak`：极小调整，仅允许低风险变更，仍必须保护密钥和敏感文件。

## 状态变更记录
```

- [ ] **Step 3: Create lifecycle hook contract**

Create `outputs/engineering-governance/runtime/lifecycle-hooks.md` with these sections:

```markdown
# Lifecycle Hooks

## PreAction
操作前检查，保护 `.env`、密钥、生产配置、危险命令和越权操作。

## PostAction
操作后检查，运行格式化、lint、局部测试或变更范围统计。

## PreCompact
上下文压缩前保存规格、决策、未完成风险和验证状态。

## StopReview
每次工作结束后生成审查报告。

## SessionStart
新会话开始时注入项目状态、最近审查、当前 phase/mode 和未完成 Gate。
```

- [ ] **Step 4: Create health check requirements**

Create `outputs/engineering-governance/runtime/health-check.md` with these sections:

```markdown
# Health Check

## 必须检查
- 规范包关键文件存在。
- 当前 phase/mode 可读取。
- 测试命令、lint 命令、构建命令已登记。
- 密钥和敏感文件保护规则可用。
- 审查报告目录可写。
- CI 或本地验证 harness 可运行。

## 失败处理
## 本地运行
## CI 运行
```

- [ ] **Step 5: Create review artifact requirements**

Create `outputs/engineering-governance/runtime/review-artifacts.md` with these sections:

```markdown
# Review Artifacts

## StopReview 报告
每次 StopReview 至少记录时间、phase/mode、改动文件数、变更行数、敏感文件影响、调试残留、依赖和 lock 文件一致性、规格验证结果、已运行验证命令、Gate 状态和未覆盖风险。

## 交付记录关联
## Gate 审查关联
## 保留周期
```

- [ ] **Step 6: Run validation and verify automation policy files are still missing**

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File outputs\engineering-governance\automation\validate-governance.ps1
```

Expected: FAIL with remaining missing files under `maintenance/` and automation policy files.

## Task 9: Create Maintenance Harness Documents

**Files:**
- Create: `outputs/engineering-governance/maintenance/garbage-collection.md`
- Create: `outputs/engineering-governance/maintenance/doc-gardening.md`
- Create: `outputs/engineering-governance/maintenance/quality-score.md`
- Create: `outputs/engineering-governance/maintenance/tech-debt-tracker.md`

- [ ] **Step 1: Create garbage collection policy**

Create `outputs/engineering-governance/maintenance/garbage-collection.md` with these sections:

```markdown
# Garbage Collection

## 垃圾回收
垃圾回收用于持续处理熵、AI 残渣、过时文档、重复规则、架构漂移、权限漂移和测试漂移。

## Detect
## Classify
## Human Review
## Small Cleanup Patch
## Verification
## Human Approval
## Record
```

- [ ] **Step 2: Create doc gardening policy**

Create `outputs/engineering-governance/maintenance/doc-gardening.md` with these sections:

```markdown
# Doc Gardening

## doc-gardening
定期扫描过时文档、断链、重复规则、失效验证命令和不再反映真实行为的说明。

## 扫描范围
## 过时判断
## 修复方式
## 人工批准
## 记录
```

- [ ] **Step 3: Create quality score policy**

Create `outputs/engineering-governance/maintenance/quality-score.md` with these sections:

```markdown
# Quality Score

## 质量评分
对产品领域、架构层、文档、测试、权限和运行时可观测性进行评分。

## 评分维度
## 风险等级
## 趋势记录
## 修复优先级
```

- [ ] **Step 4: Create tech debt tracker**

Create `outputs/engineering-governance/maintenance/tech-debt-tracker.md` with these sections:

```markdown
# Tech Debt Tracker

## 技术债记录
## 风险
## 所有者
## 过期时间
## 偿还计划
## 验证方式
```

- [ ] **Step 5: Run validation and verify automation policy files are still missing**

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File outputs\engineering-governance\automation\validate-governance.ps1
```

Expected: FAIL with remaining missing automation policy files.

## Task 10: Create Automation Policy Documents

**Files:**
- Create: `outputs/engineering-governance/automation/ci-policy.md`
- Create: `outputs/engineering-governance/automation/lint-and-format-policy.md`
- Create: `outputs/engineering-governance/automation/test-harness-policy.md`
- Create: `outputs/engineering-governance/automation/security-scan-policy.md`
- Create: `outputs/engineering-governance/automation/dependency-policy.md`
- Create: `outputs/engineering-governance/automation/permissions-audit-policy.md`
- Create: `outputs/engineering-governance/automation/runtime-harness-policy.md`
- Create: `outputs/engineering-governance/automation/knowledge-lint-policy.md`
- Create: `outputs/engineering-governance/automation/garbage-collection-policy.md`

- [ ] **Step 1: Create automation policy files**

Use these required sections:

```markdown
# CI Policy
## 必须检查
## 失败处理
## Gate 豁免
## 证据记录
```

```markdown
# Lint And Format Policy
## Format
## Lint
## Typecheck
## 本地命令
## CI 命令
```

```markdown
# Test Harness Policy
## 测试分层
## 验证命令
## 验证证据
## 未覆盖风险
## 回归要求
```

```markdown
# Security Scan Policy
## Secret Scan
## Dependency Vulnerability Scan
## SAST
## License Check
## 失败处理
```

```markdown
# Dependency Policy
## 依赖准入
## 版本锁定
## 升级策略
## 漏洞响应
## 许可证策略
```

```markdown
# Permissions Audit Policy
## 工程权限审计
## 业务权限审计
## 高风险权限
## 审计周期
## 修复记录
```

```markdown
# Runtime Harness Policy
## 状态文件
## PreAction 保护
## PostAction 检查
## StopReview 报告
## SessionStart 上下文
## 健康检查
## 平台适配
```

```markdown
# Knowledge Lint Policy
## 事实来源
## 索引完整性
## 交叉链接
## 断链检查
## 更新时间
## 所有者
```

```markdown
# Garbage Collection Policy
## 熵扫描
## AI 残渣扫描
## 过时文档扫描
## 架构漂移扫描
## 权限漂移扫描
## 人工批准
```

- [ ] **Step 2: Run validation and verify it passes**

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File outputs\engineering-governance\automation\validate-governance.ps1
```

Expected: PASS with `Governance validation passed.`

## Task 11: Final Self-Review And Delivery Record

**Files:**
- Create: `outputs/engineering-governance/DELIVERY_RECORD.md`
- Review: `outputs/engineering-governance/`

- [ ] **Step 1: Create delivery record**

Create `outputs/engineering-governance/DELIVERY_RECORD.md` with these sections:

```markdown
# Delivery Record

## 变更摘要
## 关联规格
## 关联计划
## 验证命令
## 验证结果
## 未覆盖风险
## 权限影响
## 发布/回滚说明
```

- [ ] **Step 2: Run final validation**

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File outputs\engineering-governance\automation\validate-governance.ps1
```

Expected: PASS with `Governance validation passed.`

- [ ] **Step 3: Run file inventory check**

Run:

```powershell
Get-ChildItem -Recurse outputs\engineering-governance -File | Sort-Object FullName | ForEach-Object { $_.FullName }
```

Expected: output includes all files listed in the File Structure section plus `DELIVERY_RECORD.md`.

- [ ] **Step 4: Record optional Git adoption command**

If this package is moved into a Git repository, use:

```powershell
git add outputs/engineering-governance outputs/2026-06-17-engineering-governance-design.md outputs/2026-06-17-engineering-governance-implementation-plan.md
git commit -m "docs: add engineering governance package"
```

Expected in the current harness workspace: Git commit is not run because the workspace is not a Git repository.

## Plan Self-Review

Spec coverage:

- SDD/TDD/Harness is covered by Task 5 and Task 10.
- Module boundaries and 5-sentence rule are covered by Task 3 and Task 6.
- Engineering and business permissions are covered by Task 3, Task 6, and Task 7.
- Review gates and written exception handling are covered by Task 5, Task 7, and Task 10.
- Human approval authority is covered by Task 2 and Task 7.
- Human revision and correction loop is covered by Task 2 and Task 7.
- Goal, project background, and business scenario review is covered by Task 2 and Task 7.
- Expression effectiveness review is covered by Task 2 and Task 7.
- Knowledge Harness, record system, agent map, and progressive disclosure are covered by Task 4.
- Templates and checklists are covered by Task 6 and Task 7.
- Runtime Harness state, hooks, health checks, and review artifacts are covered by Task 8.
- Maintenance Harness, garbage collection, doc-gardening, quality scoring, and tech debt tracking are covered by Task 9.
- Automation policy and validation harness are covered by Task 1 and Task 10.
- Codex collaboration rule is covered by Task 2.

Forbidden marker scan:

- The validation harness detects unfinished markers in generated Markdown files.
- This plan avoids unfinished markers in task instructions.

Type and path consistency:

- All generated package files live under `outputs/engineering-governance/`.
- The validation script root is derived from its `automation/` directory and checks package files relative to `outputs/engineering-governance/`.
