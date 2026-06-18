# Engineering Governance

## 这是什么

- 这是 SDD + TDD + Harness 工程治理包，用来约束需求、规格、设计、实现、测试、权限、发布、维护和交付记录。
- 核心原则是人类掌舵，AI 执行；审核主动权在人的手里，AI 和自动化只能提供候选结论、证据、阻断信号和修复建议。
- 仓库是记录系统。重要目标、项目背景、业务场景、权限结论、验证证据和风险接受不能只存在于聊天记录、口头说明或个人记忆中。

## 快速入口

- 总标准：`ENGINEERING_STANDARD.md`
- 交付记录：`DELIVERY_RECORD.md`
- 验证脚本：`automation/validate-governance.ps1`
- 原则：`principles/`
- 知识治理：`knowledge/`
- 流程：`process/`
- 模板：`templates/`
- 审查清单：`checklists/`
- Runtime Harness：`runtime/`
- Maintenance Harness：`maintenance/`
- 自动化策略：`automation/`

## 标准流程

1. 先阅读 `ENGINEERING_STANDARD.md`，确认变更等级、底线 Gate 和人工批准要求。
2. 用 `templates/feature-spec.md` 建立规格，先审查最初目标、项目背景、业务场景、范围、非目标和验收标准。
3. 用 `checklists/context-review.md` 和 `checklists/expression-review.md` 做目标背景与表达效果审查。
4. 人类批准规格后，再进入测试计划、技术设计、模块设计、权限设计和实现。
5. 实现后使用对应审查清单、Runtime Harness 证据和自动化策略形成可复查结果。
6. 发布或交付前运行验证脚本，并把命令、结果、风险和人工批准写入交付记录。

## 变更分级

- Level 1：低风险小变更，仍需目标、范围、验证记录和人工审查。
- Level 2：标准功能或模块变更，必须有规格、模块设计、测试计划、Harness 证据和 Release Gate。
- Level 3：涉及认证、权限、安全、生产、数据迁移、敏感数据、多租户、审计或合规时使用；必须关联 `permission-design.md` 和 `permission-review.md`。
- 不确定等级时按更高等级处理。

## Gate 是什么

- Gate 是阶段放行点，用来确认当前产物、证据、风险和人工批准是否足够进入下一阶段。
- Gate 失败不能口头跳过；非底线 Gate 需要书面、临时、可复查的人工豁免。
- 权限、安全、生产发布、真实密钥、生产数据访问、生产配置、回滚可执行性属于底线 Gate，缺失或失败时必须停止。

## 人工批准与纠偏

- 每个阶段都要有人类批准点：需求拆解、Context Review、SDD、TDD、模块设计、实现审查、Harness 验证、Release Gate 和交付记录。
- 人类可以随时修改、调整、退回和重写当前阶段产物。
- 如果发现方向、目标、业务场景、权限边界或验收标准错误，必须停止推进并回到人工纠偏。

## Runtime Harness

- Runtime Harness 维护 `phase: design | build | fix | release` 和 `mode: full | hotfix | tweak`。
- Runtime Harness 使用 `PreAction`、`PostAction`、`PreCompact`、`StopReview`、`SessionStart` 和 Health Check 形成运行时反馈闭环。
- Runtime Harness 不替代 SDD、TDD、Gate 或人工审查。

## Knowledge Harness

- Knowledge Harness 提供记录系统、Agent Map 和渐进式披露路径。
- 入口文档只做地图，不做巨型手册；详细事实拆到原则、流程、模板、清单、运行时、维护和自动化文档中。
- 关键事实必须有交叉链接、事实来源、所有者和更新触发条件。

## Maintenance Harness

- Maintenance Harness 持续处理熵、AI 残渣、过时文档、重复规则、架构漂移、权限漂移和测试漂移。
- 垃圾回收、doc-gardening、质量评分和技术债记录都必须可审查、可验证、可回退。
- 自动化可以扫描和提出候选清理，但删除、合并、归档、重构和行为改变必须由人类批准。

## 如何验证

运行：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File outputs\engineering-governance\automation\validate-governance.ps1
```

期望输出：

```text
Governance validation passed.
```

如果本机 PowerShell 执行策略拦截脚本，使用 `-ExecutionPolicy Bypass` 只对当前进程放行；不要把脚本运行成功等同于人工 Gate 放行。

## 参考来源

- OpenAI Harness Engineering：`https://openai.com/zh-Hans-CN/index/harness-engineering/`
- Harness-Starter：`https://github.com/chenklein26-maker/Harness-Starter`
