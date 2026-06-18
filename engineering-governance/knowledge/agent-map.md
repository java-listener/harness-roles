# Agent Map

## 目的
给人类和智能体一张地图，而不是一本巨大手册。

本文件只负责说明从哪里开始、如何继续查找、哪些入口当前可用、哪些目录属于后续产物。入口文档不承载完整规则正文；需要规则细节时，必须进入对应事实来源或深层文档。

审查动作：使用本文件时，先确认目标文件真实存在，再引用其规则；如果文件不存在，不得把计划中的目录当作已生成依据。

## 快速入口
当前可用入口：

- [`../README.md`](../README.md)：工程治理包总入口，用来判断治理包当前阶段的已批准入口、总体验证方式和使用边界。根 README 可能只列当前阶段已批准入口，不表示后续目录已经全部可用。
- [`agent-map.md`](agent-map.md)：Knowledge 区域当前准确入口，用来区分当前真实可用文件、Knowledge 专题文档和后续目录。
- [`../ENGINEERING_STANDARD.md`](../ENGINEERING_STANDARD.md)：当前完整规则正文，适合查找强制规则、流程、Gate、Harness 和交付记录要求。
- [`../principles/engineering-principles.md`](../principles/engineering-principles.md)：工程底线、分级治理、证据优先和 Harness 职责。
- [`../principles/coupling-and-boundaries.md`](../principles/coupling-and-boundaries.md)：模块边界、低耦合、高内聚、5 句话准入规则。
- [`../principles/permission-principles.md`](../principles/permission-principles.md)：最小权限、默认拒绝、服务端可信上下文、租户隔离和审计日志。
- [`record-system.md`](record-system.md)：仓库作为记录系统的规则。
- [`progressive-disclosure.md`](progressive-disclosure.md)：从短入口进入深层文档的上下文加载规则。
- [`../automation/validate-governance.ps1`](../automation/validate-governance.ps1)：当前可运行的治理包验证脚本。

后续目录入口：

- `../process/`、`../templates/`、`../checklists/`、`../runtime/`、`../maintenance/` 和除验证脚本以外的 `../automation/` policy 文件由后续任务生成。
- 在这些目录生成前，不能引用其中的文件作为事实来源；需要对应规则时，以 [`../ENGINEERING_STANDARD.md`](../ENGINEERING_STANDARD.md) 和当前原则文档为准。
- 当后续目录生成后，本地图只补充入口和索引，不复制深层文档全文。

边界规则：根 README 是工程治理包总入口；本文件是 Knowledge 区域的地图。两者都不能让人或 AI 误以为 `process/`、`templates/`、`checklists/`、`runtime/`、`maintenance/` 或 automation policy 文件已经可用；实际可用性以文件是否存在和验证脚本输出为准。

审查动作：每次更新本地图时，逐项检查链接目标是否存在，并把不存在的路径放在“后续目录入口”或移除。

## 事实来源
事实来源按优先级读取：

1. 人类明确批准后的版本化文档。
2. [`../ENGINEERING_STANDARD.md`](../ENGINEERING_STANDARD.md) 中的强制规则。
3. `../principles/` 和 `knowledge/` 下已经存在的专项文档。
4. 后续任务生成并经过验证脚本覆盖的深层目录文档。

聊天记录、口头说明和个人记忆只能作为线索，不能作为唯一事实来源。任何目标、背景、业务场景、权限边界、验收标准或风险接受发生变化时，必须同步更新版本化文档。

审查动作：引用事实时，记录文件路径、章节、所有者、更新时间和适用范围；缺少这些信息时，先补记录，再推进实现或审查。

## 常用流程
当前可用流程正文位于 [`../ENGINEERING_STANDARD.md`](../ENGINEERING_STANDARD.md)：

- SDD + TDD + Harness：查阅标准正文的 SDD、TDD 和 Harness 章节，确认规格、测试计划和验证证据。
- Human Approval Gate：查阅人工批准 Gate 章节，确认人工放行点和纠偏权。
- Gate 失败处理：查阅 Gate 豁免和交付记录规则，确认失败项是否有书面记录。
- 目标背景与业务场景审查：查阅 Context Review 规则，确认没有偏离最初目标。
- 表达效果审查：查阅表达效果规则，确认文档可执行、可验证、可审查。

后续 `../process/` 目录生成后，流程正文应迁移到对应流程文档；本地图只保留入口链接和使用顺序。

审查动作：执行流程前，检查当前阶段是否有对应产物、人工批准、验证命令和未覆盖风险记录。

## 常用模板
当前 `../templates/` 目录尚未生成。模板文件生成前：

- 不得声称 `feature-spec.md`、`module-design.md`、`permission-design.md`、`test-plan.md`、`api-contract.md`、`data-change.md` 或 `release-note.md` 已可用。
- 如必须产出等价模板内容，应从 [`../ENGINEERING_STANDARD.md`](../ENGINEERING_STANDARD.md) 的必备字段手工整理，并在交付记录中注明模板目录尚未生成。
- 模板目录生成后，本地图只列模板入口、用途和适用场景，不复制模板字段全文。

审查动作：使用模板前，确认模板文件存在、字段能引导有效信息、并且与当前变更等级匹配。

## 常用审查
当前 `../checklists/` 目录尚未生成。审查清单生成前，使用以下现有入口：

- 规格审查：[`../ENGINEERING_STANDARD.md`](../ENGINEERING_STANDARD.md) 的 SDD、Context Review 和表达效果章节。
- 人工批准审查：[`../ENGINEERING_STANDARD.md`](../ENGINEERING_STANDARD.md) 的 Human Approval Gate 和人工纠偏章节。
- 模块审查：[`../principles/coupling-and-boundaries.md`](../principles/coupling-and-boundaries.md)。
- 权限审查：[`../principles/permission-principles.md`](../principles/permission-principles.md)。
- 证据审查：[`../principles/engineering-principles.md`](../principles/engineering-principles.md) 的证据优先规则。

后续 `../checklists/` 目录生成后，审查动作应转为逐项勾选清单；本地图只保留清单入口。

审查动作：每次审查必须留下结论、证据、失败项、豁免理由和人工批准状态。

## 如何继续深入
默认阅读顺序：

1. 先读本地图，确认当前可用入口和后续目录边界。
2. 再读 [`../README.md`](../README.md)，理解治理包总入口、当前阶段已批准入口和验证方式。
3. 按变更类型读 [`../ENGINEERING_STANDARD.md`](../ENGINEERING_STANDARD.md) 的相关章节。
4. 涉及模块边界、权限或记录系统时，进入对应原则或知识文档。
5. 后续深层目录存在后，再按 `process -> templates -> checklists -> runtime -> maintenance -> automation policy` 的顺序读取所需文件。

上下文控制规则：只读取当前任务需要的最小文档集合；发现规则冲突、目标漂移或事实来源缺失时，停止推进并请求人工确认。

审查动作：完成任务前运行 [`../automation/validate-governance.ps1`](../automation/validate-governance.ps1)，确认缺失文件列表与当前任务阶段一致。
