# Slash Commands 用户指南

面向使用 `slashCommands/` 将 CaTDD 运行为可重复 SpecCoding 工作流的开发者与 CodeAgent 的实践指南。

关于这一层 WHAT 是什么、WHY 为什么存在，请阅读 [README](README.md)。本指南聚焦 HOW 如何使用、WHO 谁使用、WHEN 何时使用，以及 WHERE 资产位于哪里。

## 使用者

如果你属于以下角色，请使用本指南：

- 想通过可触发 prompt command 运行 CaTDD，而不是反复编写长聊天提示词的开发者。
- 需要可移植命令文件和清晰下一步流程顺序的 CodeAgent。
- 将 CaTDD 安装到 Copilot 目标项目，或使用独立自定义适配器安装器的维护者。
- 为其他 assistant 或 CLI 包装可移植 CaTDD 命令的工具作者。

## 内容

`slashCommands/` 将稳定的 CaTDD 方法步骤转化为小型命令文件、有序流程和操作型工具包。

方法真理源仍然是 `methodPrompts/`。斜杠命令层只说明如何调用可重复步骤、每一步读什么、产出什么、必须保留什么，以及下一步是什么。

## 使用时机

在以下情况使用 `slashCommands/`：

- 想使用结构化 SpecCoding，而不是自由对话式 VibeCoding。
- 某个 CaTDD 方法步骤已经足够稳定，可以成为可重复命令。
- 想让 Copilot 或使用可移植命令文件的其他助手暴露同一份命令意图。
- 正在转换 demo tests、设计骨架、审查骨架、选择下一个 TC、实现 TC 或审查实现。
- 正在运行 Px SpecFlow 生命周期，从项目上下文和 work item 推进到完成审查的 story。

如果仍在探索方法含义，或只是手工草拟一次性设计想法，请直接使用 `methodPrompts/`。

## 位置

在本源仓库中，可移植命令资产位于：

```text
slashCommands/
  README.md
  README_ZH.md
  README_UserGuide.md
  README_UserGuide_ZH.md
  TEST_slashCommandTemplate.md
  flows/
  kits/
  commands/
```

在安装后的目标项目中，共享 CaTDD 资产位于 `.catdd/`：

```text
.catdd/
  methodPrompts/
  slashCommands/
  spec/
```

原生适配输出位于各工具自己的位置：

```text
.github/prompts/TEST_*.prompt.md
.github/prompts/SPEC_*.prompt.md
.github/prompts/HARNESS_*.prompt.md
```

## 原因

命令层可以减少重复提示词成本，并保持 CodeAgent 执行一致，同时避免把 CaTDD 方法定义复制进每个工具适配器。

它也保护方法边界：`methodPrompts` 负责 CaTDD 含义，`slashCommands` 负责流程执行，原生包装保持轻量且可重新生成。

## 方法

使用 `slashCommands/` 时，按以下流程执行。

1. 阅读 [README](README.md)，理解 WHAT/WHY 层契约。
2. 从下面的流程与工具包地图中选择一个流程或工具包。
3. 阅读流程或工具包文档，理解命令顺序、命令族和预期交接。
4. 如果在目标项目使用，先用 Copilot 安装器或独立自定义适配器安装器安装 CaTDD。
5. 触发生成的原生 prompt 包装，或把可移植命令文件粘贴给助手。
6. 让每条命令只更新它在当前步骤负责的产物。
7. 保留 US/AC/TC 注释、分类标签、优先级关卡和 TC 状态标记。
8. 按当前命令或流程文档指定的下一条命令继续。

### 执行模式

- 无论在何种模式下，执行的都是 `flows/Px-SpecFlow.md` 中定义的完全相同的生命周期流程。
- `manualMode`（默认模式）：在聊天中进行交互式逐步协作。助手每次执行一条 slash 命令，在意图、验收标准或安全性模糊时暂停并提问，等待开发者确认后再推进。
- `autonomousMode`（自主模式，需显式选择）：无人值守/命令行持续执行（例如通过 `specCodeAgentCLI` 或入口 slash 命令如 `SPEC_importIssue`、`SPEC_openUserStory` 携带 `execution_mode: autonomousMode` 触发）。
- **驱动方默认值**：人类聊天会话默认 `manualMode`；驱动流程的 code agent 或 CLI 运行器（如 `specCodeAgentCLI`）在导向边界内默认 `autonomousMode`。驱动方必须显式声明模式，并在把控制权交还人类时重新声明，因此执行模式绝不根据运行环境推断。
- **工作导向边界**：`autonomousMode` **严格仅支持实现导向（implementation-oriented）的用户故事**。需求分析与系统架构涉及人类意图确认，必须留在交互式 `manualMode`。若在非实现故事上触发自主模式，流程将强制暂停并切回 `manualMode`。
- **manualMode 下的分析模式**：在需求分析（`SPEC_analyzeIssue`、`SPEC_analyzeFeature`）期间，`analysis_mode` 允许在交互式逐步对话（`BRAINSTORM`，默认）与单次流水线生成（`AUTONOMOUS`）之间选择，以直接起草 `todoUS` 而不被逐步打断。
- **通用暂停规则（ONE-MORE-THING）**：在所有模式下，只要遇到 `ONE-MORE-THING: ask developer if something not sure`，智能体**必须立即暂停**并提问。自主模式绝非猜测缺失需求、未确认决策或模糊边界的借口；在自主模式下遇到 `ONE-MORE-THING` 立即暂停并请求开发者指示。
- **纪律模式（SpecCoding 与 VibeCoding）**：故事开启后通常遵循 SpecCoding，由流程决定下一步 `SPEC_doXYZ`。当确实存在问题、但没有任何门禁或归属命令能说清时，[SPEC_whatsWrong](commands/Px-SpecFlow/SPEC_whatsWrong.md) 会冻结流程，并在 `manualMode` 下把会话切换到 VibeCoding 进行自由但受方法引导的探索。泳道移动与团队制品写入均被冻结，`ONE-MORE-THING` 始终生效，探索性修改在某个 `SPEC_*` 步骤重新采纳前保持未采纳状态。之后，发现按归属命令路由，`HARNESS_evolveHarness` 以 `evolution_mode=auto` 沉淀可复用战术，再用任意 `SPEC_doXYZ`（包括 `SPEC_whatsNextTask`）恢复 SpecCoding。`autonomousMode` 下绝不提供 VibeCoding。

### 基于 PRD 的功能工作

对于多能力 PRD，使用 `SPEC_importProductRequire` 捕获原始来源，再用 `SPEC_analyzeProductRequire` 创建或演进常驻 PRD 根文档。默认位置是项目根目录的 `README_ProductRequirements.md`；`projectContext.md` 可配置 `custom_prd_file`（优先）或 `custom_prd_dir`，后者以其中的 `README_ProductRequirements.md` 为根文件，并可链接支持文件与子目录以渐进式披露。

执行 Horse 或 Elephant 分析时，应使用五个闭式引导模块：目标与参与者、能力与边界、规则与数据、隐藏 NFR、切片与 MVP 范围。`DontCare` 必须委托给已记录在 `projectContext.md` 的默认值；`DontKnow` 必须创建阻塞的 Pink Question。常驻 PRD 登记 `PRD-FEAT-*` 总特性及其拥有的 `PRD-EXP-*` 期望，期望包含相关 5W1H；PRD 还必须记录十项需求质量网关检查、证据跨度、功能与不变量索引、100% `PRD-TAIL-*` 来源义务守恒、六轴隐藏假设扫描，并将期望与非绑定的候选接口契约分开。PRD 分析只更新该常驻文档，不创建 `todoUS` 用户故事。

`SPEC_analyzeFeature` 继续支持由 `SPEC_importFeature` 导入的独立功能 `pending_feature`，也支持通过 `prd_feature_id` 选择一个 `PRD-FEAT-*` 总特性；两者同时提供时以 `prd_feature_id` 为准，未选中的 pending 文件保持不变。未知或已退役的 FEAT ID 会在写入前被拒绝。所选 FEAT 只创建一个用户故事，并带入选定特性的相关 `PRD-EXP-*` 证据。`next_wave` 与 `reconcile_delta` 只更新 PRD 状态。之后由 `SPEC_makePlan` 判定该故事的工作导向与下一道生命周期关卡。

## Usage Example

在 MyCaTDD 仓库根目录运行以下命令，将 slash-command 资产安装到一个临时 Copilot 风格目标项目：

```bash
TARGET_DIR="$(mktemp -d)"
scripts/installCaTDD.sh --targetDir "$TARGET_DIR" --targetCodeAgent Copilot --clean-prompts
test -f "$TARGET_DIR/.catdd/slashCommands/README_UserGuide.md"
test -f "$TARGET_DIR/.github/prompts/TEST_convertDemoToTypical.prompt.md"
echo "$TARGET_DIR"
```

预期结果：

- `.catdd/slashCommands/` 包含可移植命令源。
- `.catdd/methodPrompts/` 包含方法真理源。
- `.github/prompts/` 包含从可移植命令生成的 Copilot 原生薄包装。
- 输出的临时路径可用于检查，确认后可删除。

## 原生适配生成

标准安装器支持 `ChatCopilotLocal`（别名：`Copilot`、`GitHub/Copilot`）、`ChatCopilotAgentHost` 与 `Codex`（别名：`OpenAI/Codex`），并从可移植的 `SPEC_*`、`TEST_*` 与 `HARNESS_*` 命令文件生成原生 prompt 或 skill 包装：

```bash
scripts/installCaTDD.sh --targetDir /path/to/project --targetCodeAgent Copilot --clean-prompts
scripts/installCaTDD.sh --targetDir /path/to/project --targetCodeAgent ChatCopilotAgentHost --clean-prompts
scripts/installCaTDD.sh --targetDir /path/to/project --targetCodeAgent Codex --clean-prompts
```

需要 Continue 格式的 prompt 包装时，请使用独立的自定义适配器安装器：

```bash
scripts/installCaTDD4Custom.sh --target /path/to/project --clean-prompts --yes
bash scripts/test_installCaTDD4Custom.sh
```

## SpecCoding 产物策略

本用户指南保持简洁。完整的产物策略以 [Px-SpecFlow flow](flows/Px-SpecFlow.md) 为准。

快速规则：

- 团队共享生命周期状态位于 `projectContext.md` 声明的 `metaspec_root` 下。新项目默认使用 `.catdd/metaspec/`；`.agents/metaspec/` 与兼容旧项目的 `.catdd/spec/` 都是受支持的替代位置。
- 提交所选工作区中的 `doingUS/`、`suspendUS/`、`abortUS/` 及其他生命周期目录。
- 使用 `/HARNESS_migrateMetaspec` 或安装器的显式 `--migrate-metaspec` 选项迁移唯一的旧工作区；普通安装刷新保留 `.catdd/spec/`。
- 团队共享的 `README*` SPEC 文档位于项目根目录并应提交。
- 每个受支持工作区中的本地过程追踪 `WorkingProcessLog.md` 均保持 gitignore。
- `AGENTS.md` 及其目录级 override 由 `SPEC_initProjectContext` 记录、由 `SPEC_updateProjectContext` 对齐。归属按区域划分：CaTDD 受管标记之间归 CaTDD 所有且可重新生成，其余归项目所有，绝不重写。早于 CaTDD 存在的文件被遵循；由 CaTDD 创建的被掌管。`AGENTS.md` 只拥有操作约定，绝不拥有方法语义、门禁或项目事实。`.github/instructions/catdd.instructions.md` 等安装器生成的适配文件会被整体重写，不在该模型范围内。
- 若本指南与细节策略出现差异，以 [Px-SpecFlow flow](flows/Px-SpecFlow.md) 的详细生命周期规则为准。

## 流程与工具包地图

| Flow or kit | Purpose | Start here |
| --- | --- | --- |
| Px SpecFlow | 从项目上下文和 work item 驱动 SpecCoding，直到故事完成审查与提交 | [Px-SpecFlow flow](flows/Px-SpecFlow.md) |
| Px HarnessKits | 运行维护 CaTDD 源、适配器、执行、诊断和 patch-back 的 Harness Engineering 工具点命令 | [Px-HarnessKits kit](kits/Px-HarnessKits.md) |
| Px StatusKits | 只读地查看 UT、SPEC、HARNESS 当前状态，并给出下一条命令 | [Px-StatusKits kit](kits/Px-StatusKits.md) |
| P0 FuncTestsFlow | 转换或设计功能测试骨架，然后逐个 TC 实现 | [P0-FuncTestsFlow](flows/P0-FuncTestsFlow.md) |
| P1 DesignTestsFlow | 在稳定功能覆盖基础上扩展 State、Capability、Concurrency | [P1-DesignTestsFlow](flows/P1-DesignTestsFlow.md) |
| P2 QualityTestsFlow | 在稳定行为基础上扩展 Performance、Robust、Compatibility、Configuration | [P2-QualityTestsFlow](flows/P2-QualityTestsFlow.md) |

## 命令地图

仅保留关键命令。完整的分流程或工具包命令地图请查看 [Px-SpecFlow commands](commands/Px-SpecFlow/README.md)、[Px-HarnessKits commands](commands/Px-HarnessKits/README.md)、[Px-StatusKits commands](commands/Px-StatusKits/README.md)、[P0-FuncTestsFlow](flows/P0-FuncTestsFlow.md)、[P1-DesignTestsFlow](flows/P1-DesignTestsFlow.md)、[P2-QualityTestsFlow](flows/P2-QualityTestsFlow.md)。

| Developer need | Command template |
| --- | --- |
| 创建或修订可移植的 SPEC 斜杠命令 | [SPEC_slashCommandTemplate](SPEC_slashCommandTemplate.md) |
| 创建或修订可移植的 UT 斜杠命令 | [TEST_slashCommandTemplate](TEST_slashCommandTemplate.md) |
| 驱动完整 SpecCoding 生命周期 | [Px-SpecFlow commands](commands/Px-SpecFlow/README.md) |
| 将已安装项目中的 CaTDD 改进 patch 回源仓库 | [HARNESS_patchCaTDDSource](commands/Px-HarnessKits/HARNESS_patchCaTDDSource.md) |
| 在信任目标项目命令前验证 CaTDD 安装 | [HARNESS_verifyInstallation](commands/Px-HarnessKits/HARNESS_verifyInstallation.md) |
| 诊断失败或异常工作的 CaTDD 安装 | [HARNESS_diagnoseInstallation](commands/Px-HarnessKits/HARNESS_diagnoseInstallation.md) |
| 在开始新任务会话前捕获当前会话上下文 | [HARNESS_newTaskSession](commands/Px-HarnessKits/HARNESS_newTaskSession.md) |
| 在有意义的成功或重复 Harness 证据后学习并演进 | 使用 `evolution_mode=auto` 的 [HARNESS_evolveHarness](commands/Px-HarnessKits/HARNESS_evolveHarness.md) |
| 告诉我当前 SpecCoding 下一步该做什么 | [SPEC_whatsNextTask](commands/Px-SpecFlow/SPEC_whatsNextTask.md) |
| 告诉我当前 SpecCoding 在全部 `.catdd/metaspec/` 泳道的状态，并给出 Level-0…Level-5 maturity 评级 | [SPEC_showMeStatus](commands/Px-StatusKits/SPEC_showMeStatus.md) |
| 告诉我当前 unit test 状态和下一条 UT 命令，并给出 Level-0…Level-5 completeness 评级 | [TEST_showMeStatus](commands/Px-StatusKits/TEST_showMeStatus.md) |
| 告诉我当前 harness 与安装状态，并给出 Level-0…Level-5 integrity 评级 | [HARNESS_showMeStatus](commands/Px-StatusKits/HARNESS_showMeStatus.md) |
| 问"哪里不对"并切换到 VibeCoding 探索 | [SPEC_whatsWrong](commands/Px-SpecFlow/SPEC_whatsWrong.md) |
| 为已打开的 user story 规划下一条 SPEC 步骤 | [SPEC_makePlan](commands/Px-SpecFlow/SPEC_makePlan.md) |
| 在阶段转换或漂移检查点同步 `[ ]`/`[x]` 状态并逐步细化故事 TASKs 计划 | [SPEC_updateMadePlan](commands/Px-SpecFlow/SPEC_updateMadePlan.md) |
| 导入已有结构化 User Story 或 AC 切片 | [SPEC_importUserStory](commands/Px-SpecFlow/SPEC_importUserStory.md) |
| 将 demo tests 转换为 CaTDD Typical 骨架 | [TEST_convertDemoToTypical](commands/P0-FuncTestsFlow/TEST_convertDemoToTypical.md) |
| 设计完整 P0 Functional 骨架集 | [TEST_designFuncTestsSkeleton](commands/P0-FuncTestsFlow/TEST_designFuncTestsSkeleton.md) |
| 设计 Typical 骨架 | [TEST_designTypicalSkeleton](commands/P0-FuncTestsFlow/TEST_designTypicalSkeleton.md) |
| 设计 Edge 骨架 | [TEST_designEdgeSkeleton](commands/P0-FuncTestsFlow/TEST_designEdgeSkeleton.md) |
| 设计 Misuse 骨架 | [TEST_designMisuseSkeleton](commands/P0-FuncTestsFlow/TEST_designMisuseSkeleton.md) |
| 设计 Fault 骨架 | [TEST_designFaultSkeleton](commands/P0-FuncTestsFlow/TEST_designFaultSkeleton.md) |
| 审查 P0 Functional 骨架集 | [TEST_reviewFuncTestsSkeleton](commands/P0-FuncTestsFlow/TEST_reviewFuncTestsSkeleton.md) |
| 基于 `README_StateDesign.md` 或 `README_ArchDesign.md` 设计 State 骨架 | [TEST_designStateSkeleton](commands/P1-DesignTestsFlow/TEST_designStateSkeleton.md) |
| 基于 `README_DetailDesign.md` 设计 Capability 骨架 | [TEST_designCapabilitySkeleton](commands/P1-DesignTestsFlow/TEST_designCapabilitySkeleton.md) |
| 基于 `README_ResourceDesign.md` 设计 Concurrency 骨架 | [TEST_designConcurrencySkeleton](commands/P1-DesignTestsFlow/TEST_designConcurrencySkeleton.md) |
| 审查 P1 Design 骨架 | [TEST_reviewDesignTestsSkeleton](commands/P1-DesignTestsFlow/TEST_reviewDesignTestsSkeleton.md) |
| 基于 `README_PerfDesign.md` 设计 Performance 骨架 | [TEST_designPerformanceSkeleton](commands/P2-QualityTestsFlow/TEST_designPerformanceSkeleton.md) |
| 基于 `README_ErrorDesign.md` 设计 Robust 骨架 | [TEST_designRobustSkeleton](commands/P2-QualityTestsFlow/TEST_designRobustSkeleton.md) |
| 基于 `README_CompatDesign.md` 设计 Compatibility 骨架 | [TEST_designCompatibilitySkeleton](commands/P2-QualityTestsFlow/TEST_designCompatibilitySkeleton.md) |
| 基于 `README_DetailDesign.md` 设计 Configuration 骨架 | [TEST_designConfigurationSkeleton](commands/P2-QualityTestsFlow/TEST_designConfigurationSkeleton.md) |
| 基于 `README_SecurityDesign.md` 设计 Security 骨架 | [TEST_designSecuritySkeleton](commands/P2-QualityTestsFlow/TEST_designSecuritySkeleton.md) |
| 审查 P2 Quality 骨架 | [TEST_reviewQualityTestsSkeleton](commands/P2-QualityTestsFlow/TEST_reviewQualityTestsSkeleton.md) |
| 从已有骨架中选择下一个测试用例 | [TEST_tellMeNextImplTest](commands/P0-FuncTestsFlow/TEST_tellMeNextImplTest.md) |
| 实现已选择的测试用例 | [TEST_implTestCase](commands/P0-FuncTestsFlow/TEST_implTestCase.md) |
| 审查已实现的测试用例 | [TEST_reviewImplTestCase](commands/P0-FuncTestsFlow/TEST_reviewImplTestCase.md) |
| 审查当前 story 范围内已实现的 unit tests | [SPEC_reviewImplTests](commands/Px-SpecFlow/SPEC_reviewImplTests.md) |
| 在不改变行为的前提下重构一个 GREEN 测试用例 | [TEST_refactTestCase](commands/P0-FuncTestsFlow/TEST_refactTestCase.md) |
| 编排当前 story 范围内的 unit-test 重构 | [SPEC_refactTests](commands/Px-SpecFlow/SPEC_refactTests.md) |
| 在开启故事前提交导入/分析区间 | [SPEC_commitPreStoryWorks](commands/Px-SpecFlow/SPEC_commitPreStoryWorks.md) |
| 提交故事区间内单个已验证的生命周期步骤 | [SPEC_commitStepWorks](commands/Px-SpecFlow/SPEC_commitStepWorks.md) |
| 把整个 open-to-close 故事区间提交为 just-done 提交 | [SPEC_commitStoryWorks](commands/Px-SpecFlow/SPEC_commitStoryWorks.md) |
| 从暂存或最近修改的文件生成通用提交信息 | [SPEC_commitWorks](commands/Px-SpecFlow/SPEC_commitWorks.md) |

## 质量检查清单

在声明斜杠命令变更完成之前，检查：

- 可移植命令文件仍指向 `methodPrompts` 作为方法真理源。
- 生成的原生包装保持轻量且可重新生成。
- `HARNESS_*` 命令保持操作型定位，除非被 `SPEC_*` 命令显式调用，否则不移动 SpecFlow 生命周期状态。
- 流程顺序清楚命名下一条命令。
- 命令保留 US/AC/TC 可追溯性和 TC 状态标记。
- P0/P1/P2 命名与 `methodPrompts` 保持一致。
- 共享 SpecCoding 产物与本地进行中状态分离。

## 下一步

理解方法含义时，回到 `methodPrompts/README_UserGuide.md` 和 `methodPrompts/CaTDD_methodPrompt.md`。

执行时，从流程与工具包地图中选择一个流程或工具包，然后运行对应原生包装或可移植命令文件。
