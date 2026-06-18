# SDD TDD Harness Flow

## 目的

本流程规定一个请求从想法进入交付记录前必须经过的阶段、产物、审查和人工批准。流程适用于功能、修复、配置、权限、数据、发布和治理文档变更；风险等级越高，产物和证据越完整。

核心规则：

- 没有 SDD 规格，不进入实现。
- 没有 TDD 测试计划或等价验证策略，不开始核心实现。
- 没有 Harness evidence，不声明交付完成。
- 没有人类明确批准，不进入下一阶段。
- 人类可以在任意阶段修改、退回、暂停或要求重写。

## 完整流程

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
  -> Technical / Module Design
  -> Module Review Gate
  -> Human Approval Gate
  -> Implementation
  -> Harness Verification
  -> Code Review Gate
  -> Security / Permission Review Gate
  -> Human Approval Gate
  -> Release Gate
  -> Delivery Record
```

## 阶段执行规则

- `Idea / Request`：记录请求来源、目标、触发背景、期望结果和约束；如果目标不清楚，先澄清，不进入规格编写。
- `Intake`：判断变更等级、影响范围、是否涉及权限、安全、生产、数据迁移、真实密钥或生产数据访问。
- `Human Approval Gate`：人类确认目标、范围、等级和优先级后，才允许进入 SDD。
- `SDD`：写出可审查、可执行、可验证的规格，明确做什么、不做什么和如何验收。
- `Spec Review Gate`：检查规格是否覆盖目标、业务场景、边界、权限、数据、失败路径和发布影响。
- `TDD`：先写测试计划或等价验证策略，说明要用哪些测试证明规格成立。
- `Test Review Gate`：检查测试是否覆盖验收标准、风险路径、权限拒绝路径、安全边界和回归路径。
- `Technical / Module Design`：说明模块边界、依赖方向、接口契约、权限边界、数据影响、发布影响和回滚影响。
- `Module Review Gate`：Level 2 和 Level 3 进入实现前必须审查模块边界、权限、数据和发布影响；Level 3 还必须完成权限设计、安全设计和回滚设计审查。
- `Implementation`：只实现已批准范围；发现目标、权限、数据或风险变化时立即停止并退回对应阶段。
- `Harness Verification`：运行或复查验证入口，记录命令、结果、日志摘要、报告路径和未覆盖风险。
- `Code Review Gate`：审查代码、配置、文档或脚本是否符合既有架构、模块边界和变更范围。
- `Security / Permission Review Gate`：审查密钥、敏感数据、权限边界、生产保护、审计日志和越权风险。
- `Release Gate`：确认 build、migration dry-run、smoke test、rollback readiness、release record 草案和 post-release observation plan 已满足当前等级要求并经过人工批准。
- `Delivery Record`：记录规格、测试、实现、验证、权限影响、发布影响、人工批准、post-release observation result/evidence 和剩余风险。

## SDD 必需内容

每个 SDD 产物至少包含以下内容；Level 2 和 Level 3 变更必须形成可引用的版本化文档。

- 背景：说明请求来源、业务背景、用户或系统痛点，以及为什么现在需要处理。
- 目标：用可验证语言描述完成后应达到的状态。
- 范围：列出本次会修改或交付的能力、模块、接口、数据或文档。
- 非目标：明确本次不处理的内容，防止实现阶段扩大范围。
- 用户场景：描述主要角色、触发动作、关键路径和预期结果。
- 验收标准：每条标准都必须能通过测试、检查、审查或人工验收验证。
- 边界条件：说明输入限制、权限边界、数据边界、依赖边界和环境边界。
- 失败场景：列出异常输入、下游失败、权限拒绝、并发冲突、降级和回滚触发条件。
- 权限影响：说明认证、角色、资源、数据范围、租户隔离、审计日志和敏感操作影响。
- 数据影响：说明数据结构、迁移、缓存、索引、队列、日志、备份和恢复影响。
- 发布影响：说明配置、开关、迁移、兼容性、灰度、回滚、发布前 post-release observation plan 和发布后 observation result/evidence 回写方式。
- 分级结论：记录 Level 1、Level 2 或 Level 3 判定依据；不确定时按更高等级处理。
- 人工批准记录：记录批准对象、版本、范围、批准人、批准时间和保留意见。

## TDD 必需内容

TDD 产物必须先于核心实现完成，至少说明以下内容：

- 单元测试：覆盖核心规则、边界条件、错误处理和纯逻辑分支。
- 集成测试：覆盖模块协作、接口契约、数据读写、缓存、队列和外部依赖模拟。
- E2E 测试：覆盖关键用户路径、关键系统路径和发布后必须可用的最小业务闭环。
- 权限测试：覆盖允许路径、拒绝路径、越权尝试、租户隔离、服务端可信上下文和审计日志。
- 安全测试：覆盖输入校验、密钥保护、敏感数据处理、依赖风险和已知高风险路径。
- 回归测试：覆盖历史缺陷、当前变更影响面和本次修复要防止复发的行为。
- 手工验证：说明哪些行为需要人工观察、截图、日志复核或业务人员验收。
- 不覆盖内容及原因：记录未覆盖范围、风险等级、人工接受结论和后续补救动作。
- 验证命令：列出可运行命令、所需环境、测试数据来源、期望退出状态和报告位置。
- 测试数据：说明使用脱敏样本、合成数据或测试环境数据；不得要求真实密钥或非审批生产数据。

## Harness Evidence

Harness evidence 是交付证据，不是口头说明。每次交付至少记录以下证据：

- 验证入口：自动化测试命令、脚本、CI job、API 调用、手工清单或审查报告路径。
- 执行环境：本地、CI、预生产或生产；记录环境名称、关键配置和数据来源。
- 执行结果：退出码、通过数量、失败数量、跳过项目、日志摘要和报告路径。
- 关键输出：build 产物、测试报告、迁移 dry-run 结果、smoke test 结果、安全扫描结果或权限回归结果。
- 人工验收：人工检查人、检查对象、检查结论、保留意见和批准时间。
- 未覆盖风险：说明未验证内容、影响范围、接受理由、补偿措施、责任人和补齐期限。
- 可复查链接：引用规格、测试计划、审查记录、发布记录和交付记录。

证据规则：

- 新变更必须使用新验证结果；旧验证只能作为背景，不能证明新行为。
- 验证失败必须回到修复或审查，不得用“影响不大”替代证据。
- 手工验证必须说明操作步骤和观察结果，不能只写“已看过”。
- 涉及权限、安全、生产发布、真实密钥或生产数据访问时，缺少底线验证即停止推进。

## 人工批准 Gate

人工批准 Gate 是阶段放行点。AI、自动化和子代理只能提供候选结论与证据，不能替代人类批准。

每次人工批准必须记录：

- 当前阶段和申请进入的下一阶段。
- 被批准的产物路径、版本或摘要。
- 批准范围和明确不批准的范围。
- 已知风险、未覆盖验证和补偿措施。
- 批准人、批准时间和保留意见。

没有人类明确批准时：

- 不得从 Intake 进入 SDD。
- 不得从 SDD 进入 TDD。
- 不得从 TDD 进入 Technical / Module Design。
- 不得从 Technical / Module Design 进入 Implementation。
- 不得从 Implementation 或 Harness Verification 进入 Release Gate。
- 不得发布、交付或把风险接受视作验证通过。

## 人工纠偏规则

人工纠偏是持续机制，不是例外流程。

- 人类修改目标、范围、业务背景、用户场景、权限边界或验收标准时，必须退回 SDD 更新规格。
- 人类修改测试范围、验证方式、未覆盖风险或验收证据要求时，必须退回 TDD 更新测试计划。
- 人类修改模块边界、依赖方向、接口契约、权限设计、安全设计、数据影响、发布影响或回滚设计时，必须退回 Technical / Module Design 更新设计并重新通过 Module Review Gate。
- 实现过程中发现新权限影响、新数据影响、新发布风险或新安全边界时，必须暂停实现并升级审查。
- Review Gate 发现规格与实现不一致时，以已批准规格为准；需要改变规格时，先取得人工批准。
- Harness Verification 发现验证失败时，必须修复并重新运行验证；不能用人工印象替代失败证据。
- 发布前发现回滚方案不可执行时，必须停止 Release Gate，补齐 rollback readiness 后再申请批准。
- 发布前只能审查 post-release observation plan，不能把尚未发生的发布后观察写成 observation result/evidence。
- 发布后必须按已批准计划补写 observation result/evidence，并回填到 release record 或 Delivery Record。
- 任何阶段都不能用“前一 Gate 已通过”作为继续推进理由；新信息出现后必须重新评估受影响阶段。

## 交付记录要求

Delivery Record 至少记录：

- 变更摘要和变更等级。
- 关联 SDD、TDD、代码审查、安全审查、权限审查和发布记录。
- Harness evidence，包括命令、结果、日志摘要和报告路径。
- 人工批准 Gate 的批准对象、批准人和批准结论。
- 未覆盖风险、临时风险接受、补偿措施和后续修复动作。
- 发布、回滚、post-release observation plan 和发布后的 observation result/evidence。
