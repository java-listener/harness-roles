# Release Flow

## 发布准入

Release Flow 只允许发布已经通过所有适用前置 Gate 的变更。发布不是实现完成后的顺手动作，也不能只因为已有 SDD/TDD 文档就发布；发布前必须有 Gate 通过证据和人工批准。

发布前必须确认：

- 变更等级已经写入规格或交付记录。
- 所有适用前置 Gate 已通过，至少包括 Spec Review Gate、Test Review Gate、Module Review Gate、Code Review Gate、Security / Permission Review Gate、Release Gate 和对应 Human Approval Gate。
- 规格后、测试计划后、模块设计后、实现/验证后、发布前的人工放行记录已经存在，并能对应当前批准版本。
- build、migration dry-run、smoke test、rollback readiness、release record 草案和 post-release observation plan 的证据已准备。
- 当前批准版本对应的 CI/pipeline 已通过；必须记录 pipeline 编号、commit/artifact、必需 job 状态和失败重跑记录。
- 安全、权限、生产保护、secret scan、权限回归、迁移 dry-run 或发布必需 job 未运行、被跳过或失败时，不得发布。
- 本地验证不能替代必需 CI；只有在人工批准的临时降级和补偿控制下，才能临时替代非底线 CI 证据，且该降级不适用于安全、权限、生产发布、真实密钥、生产数据访问或回滚底线。
- 涉及权限、安全、生产、真实密钥、生产数据访问、数据迁移或生产发布时，已进入 Level 3 发布前 Gate。
- 发布人具备最小必要权限，发布窗口和影响范围已经人工批准。
- 回滚路径已经验证或人工复核，且负责人明确。

## Level 3 发布前 Gate

Level 3 发布前必须完成安全、权限和回滚 Gate。

审查动作：

- Security Gate：确认 secret scan、安全扫描、敏感数据处理、生产配置保护和安全回归结果已记录。
- Permission Gate：确认权限设计、权限审查、拒绝路径、越权路径、租户隔离和审计日志已验证。
- Rollback Gate：确认回滚命令、数据恢复方式、开关策略、负责人、时间窗口和复验方式可执行。
- Human Approval Gate：人类批准发布对象、发布窗口、回滚条件、剩余风险和 post-release observation plan。

底线规则：

- 权限、安全、生产发布、真实密钥、生产数据访问和回滚可执行性缺失时，不得发布。
- Level 3 不能用常规豁免绕过发布前安全/权限/回滚 Gate。
- 如果生产环境必须采取紧急热修复，可以压缩非底线文档，但仍必须保留最小审批、最小权限、可执行的回滚、隔离、降级或补偿路径、验证证据和事后补齐记录。

## build

build 证明发布对象可以被稳定构建并被复查。

必须记录：

- build 命令、执行环境、提交或文件版本、配置来源和产物路径。
- build 退出状态、日志摘要、告警、失败项和修复记录。
- 产物标识，例如版本号、包名、镜像标签、校验值或发布流水线编号。
- CI/pipeline 编号、commit/artifact、必需 job 状态、失败重跑记录和批准版本对应关系。
- 依赖锁定、许可证检查、类型检查、lint 和测试是否作为 build 前置条件。

审查动作：

- 确认 build 使用受控配置，不读取真实密钥或未审批生产数据。
- 确认发布产物来自当前已批准变更，不混入无关修改。
- 确认失败过的 build 已重新运行并有新结果。
- 确认安全/权限相关 CI job 已运行且通过；未运行、跳过或失败时，不得进入发布批准。

## migration dry-run

migration dry-run 用于验证数据结构、迁移脚本、数据修复或索引变更在目标环境前的可执行性。

必须记录：

- dry-run 命令、环境、数据样本来源和权限边界。
- 预期变更对象、行数、表或索引影响、耗时估计和锁风险。
- 前置备份、回滚脚本、恢复步骤和数据一致性检查。
- dry-run 结果、失败项、性能风险和人工审查结论。

审查动作：

- 确认 dry-run 不直接修改生产数据，除非有专门审批和审计记录。
- 确认迁移脚本具备幂等性或重复执行保护。
- 确认回滚或补偿方案能处理部分成功、超时、锁冲突和数据不一致。

## smoke test

smoke test 用于确认发布后最关键路径可用，不替代完整测试。

必须覆盖：

- 服务启动、健康检查、关键页面或关键 API。
- 主要用户路径和最小业务闭环。
- 权限允许路径和至少一个关键拒绝路径。
- 依赖连接、配置读取、日志输出和告警状态。

审查动作：

- 记录 smoke test 命令、步骤、环境、账号类型、输入数据和观察结果。
- 失败时立即停止发布推进，进入修复或回滚判断。
- 人工 smoke test 必须写清操作步骤和截图、日志或结果摘要。

## rollback readiness

rollback readiness 证明发布可以被撤回、降级或隔离。

必须记录：

- 回滚触发条件，例如错误率、核心路径失败、数据异常、权限异常或安全告警。
- 回滚方式，例如版本回退、配置回退、功能开关关闭、数据库回滚或补偿脚本。
- 回滚负责人、批准人、执行权限、时间窗口和沟通渠道。
- 回滚后的复验步骤，包括 smoke test、数据一致性检查、权限复核和日志观察。

审查动作：

- 确认回滚命令或步骤已经演练、dry-run 或人工复核。
- 确认回滚不会扩大数据损坏、权限泄露或生产影响。
- 确认无法完全回滚的变更至少具备可执行的隔离、降级或补偿路径，并且这些路径已经人工复核。
- rollback readiness 不成立时不得发布；必须先补齐最小可回退、可隔离、可降级或可补偿方案，再重新申请 Release Gate。

## 人工批准

发布必须由人类批准，批准记录至少包含：

- 发布对象、版本、环境、窗口和影响范围。
- 已完成的 Gate 和证据路径。
- 未覆盖风险、风险接受、补偿措施和 post-release observation plan。
- 回滚触发条件和回滚负责人。
- 批准人、批准时间和保留意见。

没有人工批准时，不得发布；AI 或自动化不能代替发布批准。

## release record

release record 是发布事实来源，至少包含：

- 变更摘要、关联 SDD、关联 TDD、关联审查和关联交付记录。
- build 结果、migration dry-run 结果、smoke test 结果和 rollback readiness 结论。
- CI/pipeline 编号、commit/artifact、必需 job 状态，以及本地验证是否仅作为补充证据。
- 发布环境、发布时间、发布人、批准人、版本号或产物标识。
- 权限影响、数据影响、安全影响、用户影响和发布前已批准的 post-release observation plan。
- 发布后再补写 observation result/evidence，包括观察窗口实际结果、异常处置、回滚或继续运行结论。
- 失败项、豁免项、临时风险接受、补救动作和责任人。

审查动作：

- 确认 release record 能独立说明发布了什么、为什么发布、如何验证、如何回滚。
- 确认记录引用真实文件或报告路径，不只引用聊天结论。
- 确认敏感信息未进入发布记录。

## post-release observation

post-release observation 分为发布前计划和发布后结果。发布前只能形成 post-release observation plan；发布后才产生 observation result/evidence。

发布前 plan 必须定义，并经过人工批准：

- 观察窗口，例如 15 分钟、1 小时、24 小时或按业务风险定义的周期。
- 观察指标，例如错误率、延迟、吞吐、关键业务成功率、权限拒绝率、安全告警、迁移状态和用户反馈。
- 观察来源，例如日志、仪表盘、告警系统、审计日志、数据库校验或人工业务复核。
- 处置规则，例如继续观察、暂停发布、回滚、热修复或升级事故。

审查动作：

- Release Gate 只能审查 post-release observation plan 是否完整、可执行并已获人工批准。
- 发布后按计划记录观察结果和异常处理。
- 发现权限、安全、数据或生产稳定性异常时，立即进入 Incident And Change Control。
- 观察完成后，把 observation result/evidence 写入 release record 或 Delivery Record。

## 发布失败处理

- build 失败：修复后重新 build，不得沿用失败产物。
- CI/pipeline 失败或必需 job 未运行、被跳过：不得发布；安全/权限/生产底线 job 不得用本地验证替代。
- migration dry-run 失败：暂停发布，修正迁移或回滚设计后重新审查。
- smoke test 失败：判断是否立即回滚；未回滚时必须有人工批准和临时风险接受。
- rollback readiness 失败：不得发布；热修复也只能先补齐最小可回退、可隔离、可降级或可补偿方案，再进入发布批准。
- post-release observation 发现异常：按事故等级处理，保留审计轨迹并补齐 follow-up repair。
