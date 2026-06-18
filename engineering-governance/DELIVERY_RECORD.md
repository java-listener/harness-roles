# Delivery Record

## 变更摘要

- 创建完整工程治理包 `outputs/engineering-governance/`，覆盖原则、流程、模板、清单、Runtime Harness、Knowledge Harness、Maintenance Harness、自动化策略和验证脚本。
- 核心模式是 SDD + TDD + Harness，并将每个阶段的人工批准 Gate、人工纠偏、目标背景审查和表达效果审查写入规范。
- 明确 Level 3 权限变更必须关联 `permission-design.md` 和 `permission-review.md`，聊天记录、口头说明或模糊说明不能替代固定产物。
- 引入 Runtime Harness 的 `phase/mode`、Hook 生命周期、健康检查和 StopReview 证据；引入 Maintenance Harness 的垃圾回收、doc-gardening、质量评分和技术债跟踪。

## 关联规格

- 设计文档：`outputs/2026-06-17-engineering-governance-design.md`
- 实施计划：`outputs/2026-06-17-engineering-governance-implementation-plan.md`
- 工程标准：`outputs/engineering-governance/ENGINEERING_STANDARD.md`
- 入口地图：`outputs/engineering-governance/README.md`

## 关联计划

- Task 1：验证脚本。
- Task 2：根文档和总标准。
- Task 3：原则文档。
- Task 4：Knowledge Harness。
- Task 5：SDD/TDD/Harness 流程和 Gate。
- Task 6：模板。
- Task 7：审查清单。
- Task 8：Runtime Harness。
- Task 9：Maintenance Harness。
- Task 10：自动化策略。
- Task 11：交付记录与最终验证。

## 验证命令

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File outputs\engineering-governance\automation\validate-governance.ps1
```

## 验证结果

- 主线程已运行治理验证脚本。
- 期望输出：`Governance validation passed.`
- 验证覆盖：必需文件、必需短语、审查清单结构、禁用未完成标记。
- 另行扫描脚本配置的四类禁用未完成标记，未发现命中。

## 未覆盖风险

- 本包是平台无关治理框架，尚未绑定具体项目的语言、包管理器、CI 平台、部署平台和实际业务权限模型。
- 当前验证脚本验证治理包结构和关键规则，不替代真实项目中的单元测试、集成测试、权限回归、安全扫描、发布演练和人工业务验收。
- 后续接入具体项目时，需要把本包的模板和策略映射到实际命令、实际 owner、实际环境、实际 Gate 记录和实际发布证据。

## 权限影响

- 本次交付没有读取真实密钥、生产数据或生产配置。
- 本次交付新增的是文档和本地 PowerShell 验证脚本，不授予工程权限或业务权限。
- 权限相关规范已明确：默认拒绝、后端强制鉴权、客户端身份不可信、功能权限与数据权限分离、租户隔离和权限回归证据。

## 发布/回滚说明

- 这是文档治理包交付，不执行生产发布。
- 回滚方式是移除或替换 `outputs/engineering-governance/` 下本次新增和修改的治理文件；如果已经被项目采用，必须先确认没有交付记录、Gate 审查或自动化任务依赖这些文件。
- 后续接入真实项目时，必须先由人类批准使用范围，再把验证脚本和策略接入本地 CI 或 Runtime Harness。
