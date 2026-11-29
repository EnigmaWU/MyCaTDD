# Px SpecFlow

`Px SpecFlow` 是跨优先级的 SpecCoding 流程，用于将传入的工作推进到经过审查、测试和提交的实现。

`Px` 表示该流程并非像 `P0 Functional`、`P1 Design` 或 `P2 Quality` 那样的 CaTDD 类别优先级。它是一个编排这些方法层次的流程。

## 方法对齐

SpecFlow 基于 `methodPrompts`，但在单个测试类别之上工作。

```text
methodPrompts = CaTDD 方法和验证设计语言
Px SpecFlow = 在该方法上的可重复 SpecCoding 生命周期
P0/P1/P2 flows = 特定类别的测试设计和实现流程
```

`SPEC_*` 命令拥有生命周期编排职责：故事状态、就绪关卡、跨类别覆盖选择、可追溯性、审查、提交和关闭。`TEST_*` 命令拥有类别级测试机制：Typical、Edge、Misuse、Fault、State、Capability、Concurrency、Performance、Robust、Compatibility 和 Configuration 骨架设计或实现步骤。当 `SPEC_*` 命令（如 `SPEC_designTests`）需要类别骨架时，应优先使用匹配的 `TEST_designXYZ` 命令契约，并记录该来源，而不是直接从内存中草拟类别形态。

治理规范是基于注释的验证设计：项目上下文、用户故事、验收标准、详细设计、US/AC/TC 骨架、测试状态、产品代码状态和审查决策。

## 模型层级指南

使用能保持当前命令决策质量的最小模型层级。开发者和 CodeAgent 应将 SOTA 推理模型保留用于系统级架构决策，对跨制品推理和设计/审查工作使用高性能模型，对确定性的生命周期移动或狭窄实现任务使用极速模型。

| 默认层级 | 使用场景 | Px-SpecFlow 命令 |
| --- | --- | --- |
| SOTA reasoning，如 GPT-5.5-xHigh | 涉及决定或审批系统边界、依赖方向、运行时放置、质量权衡以及跨模块约束的架构工作。 | `SPEC_takeArchDesign`、`SPEC_reviewArchDesign` |
| High Performance | 需求分析、意图对齐、规划、需求更新、局部设计、审查关卡、测试设计、代码审查、修正路由，以及依赖跨制品推理的受控上游回补。 | `SPEC_initProjectContext`、`SPEC_updateProjectContext`、`SPEC_analyzeIssue`、`SPEC_analyzeFeature`、`SPEC_analyzeAbortedUserStory`、`SPEC_clearStoryIntent`、`SPEC_makePlan`、`SPEC_updateMadePlan`、`SPEC_updateUserStory`、`SPEC_whatsNextTask`、`SPEC_whatsWrong`、`SPEC_takeArchDesign`、`SPEC_reviewArchDesign`、`SPEC_updateArchDesign`、`SPEC_takeDetailDesign`、`SPEC_reviewDetailDesign`、`SPEC_updateDetailDesign`、`SPEC_reviewUserStory`、`SPEC_designTests`、`SPEC_reviewImplTests`、`SPEC_reviewProductCodes`、`SPEC_patchOriginalCaTDD` |
| Flash Speed | 确定性的导入、移动、挂起、恢复、中止、提交、关闭，或当所需输入制品已明确时的小型测试驱动实现/重构步骤。 | `SPEC_importIssue`、`SPEC_importFeature`、`SPEC_importUserStory`、`SPEC_openUserStory`、`SPEC_suspendUserStory`、`SPEC_resumeUserStory`、`SPEC_partialCloseUserStory`、`SPEC_abortUserStory`、`SPEC_implTests`、`SPEC_implProductCodes`、`SPEC_refactTests`、`SPEC_commitPreStoryWorks`、`SPEC_commitStepWorks`、`SPEC_commitStoryWorks`、`SPEC_commitWorks`、`SPEC_closeUserStory` |

当命令暴露出架构级别的不确定性时，从 High Performance 或 Flash Speed 升级到 SOTA 级别：竞争性的非功能需求、安全/安保风险、实时或嵌入式约束、并发边界、数据迁移、兼容性矩阵或不可逆的模块/API 所有权决策。

## 使用示例

对于架构工作，选择 SOTA 推理模型后再运行：

```text
/SPEC_takeArchDesign
/SPEC_reviewArchDesign
```

对于确定性的生命周期移动，极速模型通常足够：

```text
/SPEC_importIssue
/SPEC_importUserStory
/SPEC_openUserStory
/SPEC_abortUserStory
/SPEC_closeUserStory
```

## 执行模式指南

无论运行在交互式 `manualMode` 还是命令行 `autonomousMode` 下，`Px-SpecFlow` 执行的都是完全相同的流程。

### 模式定义

- `manualMode`（默认模式）：在聊天中进行交互式逐步协作。助手每次前进一步，在意图、验收标准或安全性模糊时暂停并提问，等待开发者明确确认后再推进。
- `autonomousMode`（自主模式，需显式选择）：无人值守/命令行持续执行（例如通过 `specCodeAgentCLI` 或入口命令携带 `execution_mode: autonomousMode`）。智能体基于显式文件制品自动执行并前行至下一步安全工序，记录假设与问题，无需每步均等待确认。

两种模式都属于 SpecCoding：区别在于由谁发出 `SPEC_doXYZ` 命令。`manualMode` 下由开发者逐条输入命令；`autonomousMode` 下由流程自身调用下一条命令。

**驱动方默认值**：人类聊天会话默认 `manualMode`。驱动流程的 code agent 或 CLI 运行器（例如 `specCodeAgentCLI`）在下方导向边界内默认 `autonomousMode`。模式必须由驱动方显式声明——或传入 `execution_mode`，或应用其文档化默认值；绝不根据"是否存在聊天窗口"来推断。

### 入口触发

- 默认情况下，入口 slash 命令（`SPEC_importIssue`、`SPEC_importFeature`、`SPEC_importUserStory` 或 `SPEC_openUserStory`）接受 `execution_mode: manualMode | autonomousMode` 参数（默认值：`manualMode`）。
- 携带 `execution_mode: autonomousMode` 触发时，模式决策将记录在 `*-UserStory-Tasks.md` 中，并向下传递给后续步骤。
- code agent 驱动方需预先声明其默认模式，并在把控制权交还人类时重新声明，使记录的模式始终与实际驱动方一致。

### 导向边界：仅实现导向（Implementation-Oriented）支持自主模式

- 在 `Px-SpecFlow` 中，`SPEC_makePlan` 会将活跃故事归类为四种工作导向之一：`intent-clearing`（意图澄清）、`requirement-oriented`（需求导向）、`design-oriented`（设计导向）或 `implementation-oriented`（实现导向）。
- **安全边界**：需求分析与系统架构涉及人类业务意图、权衡与验收确认，**绝不能**无人值守自主运行。
  - 若在 `intent-clearing`、`requirement-oriented` 或 `design-oriented` 的故事上触发了 `execution_mode: autonomousMode`，流程**必须暂停**，强制退回 `manualMode`，并要求开发者交互式评审与确认。
  - **仅 `implementation-oriented` 故事支持 `autonomousMode`**：一旦需求与架构设计已被确认锁定，故事进入第二部分 b（`SPEC_designTests` -> `SPEC_implTests` -> `SPEC_implProductCodes` -> `SPEC_reviewProductCodes` 与 `SPEC_reviewImplTests` -> `SPEC_commitStoryWorks` -> `SPEC_closeUserStory`），此时执行受确定性规则与测试驱动，智能体可自主推进这些步骤直至完成，并在 `SPEC_makePlan` 规划的步骤边界上执行 `SPEC_commitStepWorks`。

### 分析模式与流程执行模式

- 流程级 `execution_mode`（`manualMode | autonomousMode`）管控跨故事生命周期流转的全局 SpecCoding 流程。
- 命令级 `analysis_mode`（`BRAINSTORM | AUTONOMOUS`）在 `manualMode` 下局部作用于 `SPEC_analyzeIssue` 与 `SPEC_analyzeFeature`。
  - 在 `BRAINSTORM` 模式（默认）下，助手与开发者就需求进行逐步交互式探讨，并且**必须**在归档的 `.catdd/metaspec/analyzedNews/` 文件中追加结构化的 `## Chat History`（`chatHistory`）章节，记录澄清回合、候选切片对比、开发者回答及 `BRAINSTORM` 决策。
  - 在 `AUTONOMOUS` 模式下，助手一次性执行组合式多技能分析流水线草拟 `todoUS`，而不按单步逐一打断，在 `.catdd/metaspec/analyzedNews/` 的 `## Chat History` 下记录自主推理/提示轨迹，显式记录假设与疑问，且在存在阻塞性问题时将故事标记为未就绪（NOT ready）。
  - 在分析命令内部使用 `analysis_mode: AUTONOMOUS` 并不会将流程切换为 `autonomousMode`；故事生命周期流程仍然保持在交互式 `manualMode`。

### ONE-MORE-THING 通用暂停规则

CaTDD 中的每条 slash 命令均严格执行通用安全不变量：`ONE-MORE-THING: ask developer if something not sure`。

- **在 `manualMode` 下**：遇到模糊需求、来源契约缺失、未确认风险或决策点时，助手立即暂停并向开发者提问。
- **在 `autonomousMode` 下**：自主模式**绝非**猜测、臆造需求、捏造阈值或越过人类决策的许可。
  - 无论处于何种执行模式，只要智能体遇到符合 `ONE-MORE-THING` 的条件，自主推进**必须立即暂停**。
  - 智能体保留已观测证据，输出结构化的 `status: manual_required: ONE-MORE-THING: <question>`，并等待开发者答复后再继续。

### 自主模式终态处理

在 `autonomousMode` 下，运行器会自动在以下情况终止：
1. **完成（`SPEC_closeUserStory`）**：所有任务已勾选，所有测试通过（GREEN），评审全部通过；在已规划的步骤边界执行 `SPEC_commitStepWorks`，由 `SPEC_commitStoryWorks` 完成最终提交（`pre_close`，若关闭产生变更则再执行 `post_close`），将故事移入 `doneUS/`，并以退出码 0 退出。
2. **中止（`SPEC_abortUserStory`）**：遇到不可恢复的契约冲突、无效假设或 Loop Guard 预算耗尽（`maxStepRetry = 2`, `maxRunCorrectionLoop = 3`）；保留诊断信息，将故事与任务移入 `abortUS/`，通过 `SPEC_commitStoryWorks` 以 `commit_checkpoint = span_end` 提交泳道移动，并以非 0 错误码退出。
3. **挂起（`SPEC_suspendUserStory`）**：缺少外部依赖或硬件环境离线；保留持久化 git 引用（分支/工作区），将故事与任务移入 `suspendUS/`，通过 `SPEC_commitStoryWorks` 以 `commit_checkpoint = span_end` 或等价的恢复分支提交记录 WIP 检查点，并干净退出。

当无人值守运行需要切换纪律时，它同样必须暂停：VibeCoding 需要人类意图来源，因此流程停止，由开发者选择 `ASK`、中止，或 [SPEC_whatsWrong](../commands/Px-SpecFlow/SPEC_whatsWrong.md)。

### 纪律模式：SpecCoding 与 VibeCoding

- `SpecCoding` 是命令驱动的：由 `SPEC_doXYZ` 决定下一步，既可由开发者在 `manualMode` 下逐条输入，也可由流程在 `autonomousMode` 下自动调用。
- `VibeCoding` 是意图驱动的：开发者用自然语言表述意图，由智能体生成，不再按 `SPEC_doXYZ` 排序推进。它是显式的、仅限 `manualMode` 的探索，通过 [SPEC_whatsWrong](../commands/Px-SpecFlow/SPEC_whatsWrong.md) 从任意已开启且未关闭的活跃节点进入。
- 由于 VibeCoding 需要人类意图来源，无人值守的 `autonomousMode` 运行永远无法进入它：流程暂停，由开发者选择 `ASK`、中止或执行该切换。
- 升级阶梯：失败门禁内的有界返工 -> 当问题能被表述为提问时使用 `ONE-MORE-THING` 暂停 -> 当问题尚无法表述为提问时使用 `SPEC_whatsWrong`。
- VibeCoding 进行期间按制品类别冻结流程。冻结：除 `WorkingProcessLog.md` 之外的 `.catdd/metaspec/**`、`README_UserStories.md`、`projectContext.md` 以及配对的 `*-UserStory-Tasks.md`；活跃故事保持当前步骤。允许但未采纳：产品代码、测试与设计文档。始终为本地状态：`.catdd/metaspec/WorkingProcessLog.md`。
- `ONE-MORE-THING` 在 VibeCoding 内依然生效；该切换绝不暂停通用暂停规则。
- 允许探索性修改，但在某个 `SPEC_*` 步骤重新采纳之前始终保持 `unadopted`，且任何故事区间提交都不覆盖探索内容。
- 退出顺序：把每项发现回收到归属命令，使用 `evolution_mode=auto` 运行 [HARNESS_evolveHarness](../commands/Px-HarnessKits/HARNESS_evolveHarness.md) 以沉淀可复用战术，然后用任意 `SPEC_doXYZ`（包括 `SPEC_whatsNextTask`）恢复 SpecCoding。
- 在 `autonomousMode` 下绝不提供 VibeCoding：智能体可以提出切换建议，但无人值守运行必须暂停并强制回到 `manualMode`。

### 评审门禁契约（Review Gate Contract）

本流程中的每个 review 命令都报告同一套门禁词汇，使评审结论在任何位置含义一致。

| 字段 | 取值 | 说明 |
| --- | --- | --- |
| `review_verdict` | `PASS`、`REVISE`、`BLOCKED`、`ASK` | 每轮有且仅有一个。`ASK` 表示把人类开发者拉入回路，与 `ONE-MORE-THING` 的产出相同。 |
| `severity` | `blocking`、`advisory` | 可选，默认 `blocking`。`advisory` 表示不阻断门禁的发现。 |
| `rework_route` | 归属命令 | 只要结论不是 `PASS` 就必填。 |
| 子门禁 | `cardinality_gate`、`discovery_status`、`ready_for_implementation` | 作为支撑结论的证据上报，不构成独立的结论词汇。 |

每个评审门禁都必须声明的不变量：默认只读，仅当开发者显式批准时才修复；来源优先，先读上游制品再评判被评审制品；每条发现都引用文件、ID 或验证信号；每轮一个结论且跨轮稳定；重复一轮且发现完全相同、证据无变化即为最后一轮；返工受 `max_rework_attempts`（默认 `3`）与 Loop Guard 约束；只要结论不是 `PASS` 就报告 `next_command`。

每个门禁还要声明自己的范围对：`Reviews:`（评审什么）与 `Does not:`（不评审什么），使两个门禁可以共享同一制品而职责不同：`SPEC_reviewUserStory` 负责验收标准的内容，`SPEC_reviewDetailDesign` 负责其可测试性；`SPEC_reviewImplTests` 负责测试实现，`SPEC_reviewProductCodes` 负责代码与追溯关系。命名遵循同一分工：`*review*` 命令为已撰写制品把关，`HARNESS_verifyInstallation` 校验已安装的适配面，两者报告同一套词汇。

`PASS`、`REVISE`、`BLOCKED`、`ASK` 的规范定义见 [README_UbiLang_ZH](../../README_UbiLang_ZH.md)；本表只负责把旧有的各命令说法映射到这套词汇。简要地说：`PASS` 让制品照原样继续，`REVISE` 先修改制品再重跑门禁，`BLOCKED` 等待某个归属方能提供的缺失输入，`ASK` 等待只有开发者才能作出的决定。当流程连问题本身都还无法表述时，应升级为 `SPEC_whatsWrong`，而不是 `ASK`。

并非每个制品都有专属门禁，因此流程显式指明归属，让"没有门禁"成为决策而非缺口：

- 配对的 `*-UserStory-Tasks.md` 制品在撰写时由 `SPEC_makePlan` 负责，在阶段转换、返工循环或漂移检查点由 `SPEC_updateMadePlan` 同步并细化，在关闭时由 `SPEC_closeUserStory` 校验（已勾选任务缺少门禁证据，或提交计划与实际提交不一致时报告 `plan_drift`），并由 `SPEC_whatsWrong` 诊断。
- `.catdd/metaspec/projectContext.md` 由 `SPEC_updateProjectContext` 的无损压缩门禁在内部把关，并由 `HARNESS_diagnoseProject` 的一致性检查在外部把关。
- 项目根 README SPEC 文档集整体由 `HARNESS_diagnoseProject` 的漂移检查覆盖，其专属文档则由架构或详细设计门禁覆盖。
- `P3 Addons / Demo-Example` 按设计意图不设设计与评审门禁：它属于认知/学习表面。`TEST_convertDemoToTypical` 把 demo 材料转换为 `P0 Functional / Typical` 工作，而 P3 骨架只作为显式学习制品撰写，绝不替代 P0/P1/P2 覆盖。

旧词汇到门禁结论的映射：

| 旧结论 | 门禁结论 |
| --- | --- |
| `pass`、`HEALTHY`、安装校验 `PASS` | `PASS` |
| `GAPS`、`cardinality_gate: FAIL`、`REVISE`、`WARN`、`RISKY`、安装校验 `FAIL` | `REVISE` + `rework_route`；`WARN` 保留 `severity = advisory` |
| `BLOCKED`、`CONFIRMED_INSTALLATION_FAILURE`、`LIKELY_INSTALLATION_FAILURE` | `BLOCKED` + `rework_route` |
| `ASK`、`INSUFFICIENT_EVIDENCE`、未解决的 `ONE-MORE-THING` 暂停 | `ASK`；当某个归属方能提供缺失证据时改用 `BLOCKED` |
| `WATCHLIST` | `PASS` 且 `severity = advisory`；需要决策时用 `ASK` |
| 动作型结论（`revise requirements`、`transfer to design`、`update design`、`add tests`、`abort story`、`fix implementation`、`revise skeleton`） | `REVISE` + 该归属命令作为 `rework_route` |
| `pass` 且 `close requirement-only` | `PASS` + `next_command = SPEC_commitStoryWorks` |
| `TEST_reviewImplTestCase` 的建议 `keep` | `PASS`；其他建议为 `REVISE` + 对应归属命令 |
| 诊断分类（如 `CONFIRMED_INSTALLATION_FAILURE`、`RISKY`） | 保留命令自身的诊断分类不变，并在旁补齐映射后的 `review_verdict`；分类解释原因，结论决定门禁。映射：`HEALTHY` -> `PASS`，`WATCHLIST` -> `PASS` 且 `severity = advisory`，`RISKY` -> `REVISE`，`BLOCKED` -> `BLOCKED`，`INSUFFICIENT_EVIDENCE` -> `ASK`（若某个归属方能提供缺失证据则改用 `BLOCKED`），安装失败分类按各自定义映射为 `REVISE` 或 `BLOCKED` |

## GitHub Spec Kit 的改进

在解释或采用来自 GitHub Spec Kit 的 `Px SpecFlow` 改进时，首选此列表。

| 改进 | 原因 | 在 `Px SpecFlow` 中的做法 |
| --- | --- | --- |
| 以宪法级别的项目上下文治理工作 | Spec Kit 以项目原则开始，使后续的规范、计划和任务决策不会漂移。 | 将 `.catdd/metaspec/projectContext.md` 视为类似宪法的防护栏。`SPEC_initProjectContext` 和 `SPEC_updateProjectContext` 应在故事工作继续之前记录稳定的原则、约束、质量关卡和团队惯例。 |
| 将工作分析为独立可测试的故事切片 | Spec Kit 的规范模板要求优先级的用户故事及独立测试，使 MVP 范围和用户价值显式化。 | `SPEC_analyzeIssue` 和 `SPEC_analyzeFeature` 应生成包含参与者、价值、优先级、独立测试意图、验收场景、边界情况、风险和开放问题的 `.catdd/metaspec/todoUS/` 故事，而不仅仅是一个松散的摘要。`SPEC_importUserStory` 是已结构化 US/AC 输入的直接队列，将其写入 `.catdd/metaspec/todoUS/` 而无需分析。分析应将议题/特性的原始输入从 `.catdd/metaspec/pendingNews/` 移动到 `.catdd/metaspec/analyzedNews/`，并强制追加 `## Chat History`（`chatHistory`）章节记录 `BRAINSTORM` 对话或 `AUTONOMOUS` 推理轨迹，以保持可追溯性与分析推演依据，而不将已分析的工作留在待处理收件箱中。 |
| 在设计前明确开发者和 CodeAgent 故事意图 | 一个故事可能看起来完整，而开发者和 CodeAgent 仍然推断出不同的范围、非目标或成功证据。在设计前明确双方意图可防止昂贵的架构和详细设计漂移。 | 当活跃故事仍需要范围对齐时，在 `SPEC_openUserStory` 后使用 `SPEC_clearStoryIntent`。在规划开始前，在活跃故事中记录一份`相互意图契约 (Mutual Intent Contract)`。该契约声明开发者意图、CodeAgent 意图、范围内工作、范围外工作、成功信号、假设和开放问题。如果意图未对齐，在 `SPEC_makePlan` 开始前询问或修改活跃故事。 |
| 通过轻量级计划步骤分离 `WHAT`/`WHY` 与 `HOW` | Spec Kit 将产品意图保留在 `spec.md` 中，将技术选择推迟到 `plan.md`，减少过早的设计决策。 | 将用户故事意图保留在故事制品中，然后使用 `SPEC_makePlan` 创建一个配对的 `.catdd/metaspec/doingUS/*-UserStory-Tasks.md` 制品，以 Markdown 复选框任务形式表达下一步工作，并确定活跃故事是意图澄清型、设计导向型还是实现导向型；在后续阶段转换或漂移检查点使用 `SPEC_updateMadePlan` 同步 `[ ]`/`[x]` 状态并将粗粒度任务细化为详细设计或 US/AC/TC 执行切片。对于设计导向型工作，区分初始架构/详细设计 (`SPEC_take*Design`) 和后续设计修订 (`SPEC_update*Design`)。详细技术选择在后续命令需要时仍存放到项目根目录的 `README*` SPEC 文档中。 |
| 在实现前执行 clarify/analyze/checklist 关卡 | Spec Kit 在编码前暴露歧义、不一致和缺失的覆盖，使返工尽早发生。 | 在架构设计后使用 `SPEC_reviewArchDesign`，在详细设计后使用 `SPEC_reviewDetailDesign`。将未通过的架构审查路由到 `SPEC_updateArchDesign`；将未通过的详细审查路由到 `SPEC_updateDetailDesign`，而不是跳过。 |
| 使执行切片显式化、有序化并具有并行意识 | Spec Kit 的任务模板将计划转化为显式任务，包含依赖、并行标记和验证检查点。 | 在 `SPEC_implTests` 或 `SPEC_implProductCodes` 之前，在 doings 故事、验证设计、配对的 `*-UserStory-Tasks.md`（通过 `SPEC_updateMadePlan`）和测试文件中将活跃故事分解为显式的 US/AC/TC 切片和验证检查点。保持 P0 优先顺序，但标记可以并行运行的独立工作。 |

## 开发者故事

- 作为一名开发者，当我收到一个议题或特性请求时，我希望将其导入并分析成一个用户故事，以便工作从可追溯的规范制品开始。
- 作为一名开发者，当我收到一个已经结构化的用户故事时，我希望直接将其排入待办故事队列，这样我无需重复分析即可开启并执行。
- 作为一名开发者，当我开启一个用户故事时，我希望在计划为需求导向型时首先更新需求文档，然后在故事审查后关闭或移交给设计导向型工作。
- 作为一名开发者，当我开启一个用户故事时，我期望通过显式的命令驱动详细设计、验收标准、测试、实现、审查、CI 和关闭，以便没有生命周期步骤隐藏在聊天中。
- 作为一名开发者，当 CodeAgent 开始活跃故事工作时，我希望双方在设计前明确意图，以便代理不会针对错误的范围或成功信号进行优化。
- 作为一名开发者，当活跃故事暴露出错误的范围、无效的假设或不应就地修补的质量问题时，我希望将故事中止到保留的历史中，以便下一个改进轮次可以经过审慎的分析。
- 作为一名开发者，当我忘记暂停的位置或我是 SpecFlow 新手时，我希望有一个命令能从当前制品告诉我下一步任务，这样我无需猜测即可继续。
- 作为一名开发者，在聊天交互中工作时，我希望默认使用 `manualMode`，这样我可以检查每一步骤，回答针对性提问并掌控每个生命周期关卡。
- 作为一名开发者，当实现导向型故事的需求与设计已被完全锁定时，我希望在入口触发 `autonomousMode`，使智能体能够自动执行测试先行实现循环直至完成，无需每步都等待对话确认。

## 制品

- `.catdd/metaspec/projectContext.md`：项目事实、约束、惯例和当前操作的上下文。
- `.catdd/metaspec/pendingNews/YYYYMMDD-*.md`：待分析的已导入议题或特性请求。
- `.catdd/metaspec/analyzedNews/YYYYMMDD-*.md`：已分析并作为源追溯保留的原始议题或特性输入，包含规范化分析元数据以及记录 `BRAINSTORM` 对话或 `AUTONOMOUS` 分析轨迹的必选 `## Chat History`（`chatHistory`）章节。
- `.catdd/metaspec/todoUS/YYYYMMDD-UserStory.md`：等待被开启的已分析用户故事和直接导入的结构化用户故事（包含来自 `SpecTodoUserStoryTemplate.md` 的第一阶段 EPIC 映射 `## Story Readiness Snapshot`）。
- `.catdd/metaspec/doingUS/YYYYMMDD-UserStory.md`：处于设计、测试、实现或审查阶段的活跃用户故事。
- `.catdd/metaspec/doingUS/YYYYMMDD-<StorySlug>-UserStory-Tasks.md`：团队共享的任务制品（基于 `slashCommands/templates/SpecDoingUserStoryTasksTemplate.md` 创建），与活跃故事配对，同时记录第二阶段 10 维 `## EPIC Specification Sufficiency` 规范充分性台账（`E1..E3`、`P1..P2`、`I1..I3`、`C1..C2`）、只追加的按时间顺序 `## Trajectory` 轨迹表（`# | Date | Command / Gate | Verdict / Evidence / Commit | Plan Delta -> Next Command`）以及面向后续执行的 `[ ]`/`[x]` `## Task Checklist` 与理由。
- `.catdd/metaspec/suspendUS/YYYYMMDD-UserStory.md`：已挂起的活跃用户故事，保留可恢复的持久工作引用（例如 git 分支或 worktree）。
- `.catdd/metaspec/suspendUS/YYYYMMDD-<StorySlug>-UserStory-Tasks.md`：当故事通过 `SPEC_makePlan` 制定了计划时，与挂起故事并排保留的挂起任务制品。
- `相互意图契约 (Mutual Intent Contract)`：活跃 doing 故事中的一个部分，在设计开始前记录开发者意图、CodeAgent 意图、范围、非目标、成功信号、假设和开放问题。
- `.catdd/metaspec/abortUS/YYYYMMDD-UserStory.md`：已中止的活跃用户故事，保留供后续分析、重新导入或下一轮改进规划。
- `.catdd/metaspec/abortUS/YYYYMMDD-<StorySlug>-UserStory-Tasks.md`：当故事通过 `SPEC_makePlan` 制定了计划时，与中止故事并排保留的已中止任务制品。
- `.catdd/metaspec/doneUS/YYYYMMDD-UserStory.md`：完成审查、提交和 CI 后的用户故事。
- `.catdd/metaspec/doneUS/YYYYMMDD-<StorySlug>-UserStory-Tasks.md`：与已关闭故事并排保留的已完成任务制品，供后续诊断。
- `README_UserStories.md`：项目级必选故事台账，记录 TODO/DOING/DONE 状态与 AC 追溯状态。
- `<module-or-submodule>/README_UserStory.md`：该模块范围的规范化正式需求来源。
- `<module-or-submodule>/README_UserGuide.md`：同一模块范围的配对使用上下文。
- `<module-or-submodule>/README_ArchDesign.md` 和 `<module-or-submodule>/README_DetailDesign.md`：派生自并可追溯到模块 `README_UserStory.md` ID 的设计制品。
- `README*.md`：按需创建的项目根 SPEC 文档，用于概述、架构、故事、指南、详细设计和验证设计。
- `.catdd/metaspec/WorkingProcessLog.md`：用于决策、命令转换和未解决问题的可选跟踪日志。
- `AGENTS.md` 与 `AGENTS.override.md`（根目录与嵌套）：告诉 code agent 如何在本仓库工作的文件。`SPEC_initProjectContext` 记录它们，`SPEC_updateProjectContext` 让其中由 CaTDD 拥有的区域与项目上下文保持一致。由安装器生成的适配文件（`.github/instructions/catdd.instructions.md`、`.clinerules/catdd.md`、`.continue/rules/catdd.md`、`.antigravityrules/catdd.md`）以及 `.agents/skills/`、`.codex/prompts/` 等生成目录在刷新时被整体重写，不在范围内。

## 项目根 README SPEC 文档

仅当项目需要某个 SPEC 层面时才创建项目根 README SPEC 文档。将所有 `README*` SPEC 文档保留在目标项目根目录，使开发者和 CodeAgent 能够快速找到共享的项目和模块知识。

### 1. 架构导向（由 `SPEC_takeArchDesign` 管理）

这些文档记录模块上下文架构以及消费该模块的系统上下文，连同全局策略、边界、可靠性框架和可观测性拓扑。

| 文件 | 用途 |
| --- | --- |
| `README_ArchDesign.md` | 模块上下文架构、消费该模块的系统上下文、模块分解、依赖、数据流和关键权衡。 |
| `README_UbiLang.md` | 项目级与限界上下文（Bounded Context）统一语言词典（`EPIC I2.1`）及受控规范语气词汇（`MUST`、`MUST NOT`、`SHOULD`、`MAY`，`EPIC E1.4`）；由 `.catdd/metaspec/projectContext.md` 以 `REFERENCE` 记忆单行引用，不重复复制词表。 |
| `README_UsageDesign.md` | 公共边界、CLI/API 契约、参数解析规则和运行示例。 |
| `README_ErrorDesign.md` | 容错架构、故障安全状态、看门狗和全局错误分类。 |
| `README_ResourceDesign.md` | 有限资源分配、内存/CPU/功耗预算、DMA 和看门狗。 |
| `README_PerfDesign.md` | 性能预算、延迟限制和实时媒体调度。 |
| `README_CompatDesign.md` | 兼容性边界、平台矩阵、工具链和协议版本。 |
| `README_DiagnosisDesign.md` | 可观测性架构、日志级别、遥测和症状跟踪图。 |
| `README_SecurityDesign.md` | 安全架构、威胁模型、宪法约束（K）、信任边界与凭据保护。 |
| `README_ArchVerifyDesign.md` | `SysTesting` 与 `UserTesting` 的验证拓扑、层级与边界图、目标运行时环境、同级组件/依赖替身，以及证据与设备归属。 |
| `README_VerifyDesign.md` | 架构层与详细层验证设计（含动态状态伴随文档）的路由索引；inbound 链接迁移完成后退役。 |

### 2. 详细设计导向（由 `SPEC_takeDetailDesign` 管理）

这些文档记录活跃用户故事的本地实现细节、代码策略和类/API 行为。

| 文件 | 用途 |
| --- | --- |
| `README_DetailDesign.md` | 故事的详细类设计、API 签名和数据结构。 |
| `README_StateDesign.md` | 本地状态机、生命周期转换、锁同步和线程并发。 |
| `README_DetailVerifyDesign.md` | `UnitTesting` 的行为清单、测试点发掘与 `discovery_ledger`、CaTDD 分类 x 象限覆盖、子模块策略以及夹具/预期设计。 |

验证设计归属：`README_DetailVerifyDesign.md` 拥有行为清单、测试点发掘、行级的 CaTDD 分类 x 敏捷象限覆盖、子模块策略与分类文件；`README_ArchVerifyDesign.md` 拥有层级与边界图、运行时环境矩阵、替身可信度、系统级质量场景，以及跨层级与证据的象限平衡。单元格提到分类文件则归详细层设计，提到层级、环境、操作者或设备则归架构层设计。`README_VerifyStatusTraces.md` 是可选的动态状态伴随文档；story TASKs 或测试文件注释同样是有效选项。

身份与定义归属：项目注册表绑定 Story ID、StoryIdAlias、CreatedAt 与权威 US/CaTDD-AC 来源。新的 AC/TP/TC ID 使用已注册的别名前缀。每条 CaTDD-AC 使用 `From / Given / When / Then / Counter`；`From` 至少解析到一个 Example 或 Rule，否则通过 `AskWhy` 保存人类回答。`README_DetailVerifyDesign.md` 保存权威 TP 定义、归属 AC 和唯一覆盖 TC 链接；测试文件定义 TC 并列出全部覆盖 TP。架构提升保持相同 TP ID，生命周期操作保持映射与 CaTDD-AC 证据。

### 3. 通用与需求（由开发者首先创建，之后由 `SPEC_updateUserStory` 和 `SPEC_reviewUserStory` 更新）

| 文件 | 用途 |
| --- | --- |
| `README.md` | 项目概述、所有权、人工用户声明和主 SPEC 目录。 |
| `README_UserStories.md` | 项目级必选台账：维护 TODO/DOING/DONE 用户故事状态与验收标准追溯状态。 |
| `README_UserGuide.md` | 面向用户或面向开发者的运行时使用指南。 |

在首次创建 README SPEC 文档时，使用 `slashCommands/templates/` 中的匹配模板。

- `SpecTodoUserStoryTemplate.md` — 用于 `.catdd/metaspec/todoUS/*-UserStory.md` 制品的可重用模板，由 `.github/skills/` 需求分析 SKILLs 组合而成。
  - `SPEC_analyzeFeature` 和 `SPEC_analyzeIssue` 使用完整的 9 步 SKILL 流水线，并按此模板生成输出。
  - `SPEC_analyzeAbortedUserStory` 在输出格式上遵循此模板，但采用**选择性再分析**流水线（审计 → 诊断 → 保留 → 拒绝 → 选择性纠正），因为输入已经是结构化的用户故事。
对于嵌入式软件和数字视频/音频领域的工作，当涉及硬件故障、有限资源、硬件状态、实时行为、兼容性矩阵、缓冲、媒体流水线时序、A/V 同步约束、硬件保护或现场调试证据时，使用 `README_ErrorDesign.md`、`README_ResourceDesign.md`、`README_StateDesign.md`、`README_PerfDesign.md`、`README_CompatDesign.md`、`README_DiagnosisDesign.md` 和 `README_SecurityDesign.md`。

## 制品持久化策略

SpecCoding 将团队知识与个人进行中的工作状态分开。

SpecFlow 生命周期状态位于 `.catdd/metaspec/` 下。共享的 `README*` SPEC 文档位于目标项目根目录。

### 工作区选择

活跃生命周期工作区 MUST 在所选根目录的 `projectContext.md` 中声明：

```text
metaspec_root: .catdd/metaspec
```

支持的声明为 `.catdd/metaspec`（规范位置）、`.agents/metaspec`（智能体拥有的替代位置）和 `.catdd/spec`（兼容旧项目）。每个命令在读写制品前 MUST 遵循 [Metaspec Workspace Resolution](../MetaspecWorkspaceResolution.md)。多个非空工作区属于配置漂移，MUST 使用 [HARNESS_migrateMetaspec](../commands/Px-HarnessKits/HARNESS_migrateMetaspec.md) 进行协调，不得在普通命令执行期间自动合并。

| 制品 | 范围 | Git 策略 |
| --- | --- | --- |
| `.catdd/metaspec/projectContext.md` | 团队共享 | 提交稳定的项目上下文，使队友和 CodeAgent 使用相同的事实。 |
| `.catdd/metaspec/pendingNews/` | 团队共享 | 提交应对团队可见的已导入工作项。 |
| `.catdd/metaspec/analyzedNews/` | 团队共享 | 分析后提交原始导入的议题或特性，使 `pendingNews/` 仅保留等待输入。 |
| `.catdd/metaspec/todoUS/` | 团队共享 | 提交已准备好被领取的已分析用户故事和直接导入的结构化用户故事。 |
| `.catdd/metaspec/doingUS/` | 团队共享 | 提交活跃用户故事，使进行中的工作可在不同机器间移动，并对团队成员保持可见。 |
| `.catdd/metaspec/doingUS/*-UserStory-Tasks.md` | 团队共享 | 提交与已开启用户故事配对的活跃任务制品，使下一步 SPEC 步骤保持显式、可检查、可诊断。 |
| `.catdd/metaspec/suspendUS/` | 团队共享 | 提交挂起的活跃故事，并保留可恢复的持久引用。 |
| `.catdd/metaspec/suspendUS/*-UserStory-Tasks.md` | 团队共享 | 与挂起故事并排提交挂起任务制品，确保恢复路径可追溯。 |
| `.catdd/metaspec/abortUS/` | 团队共享 | 提交已中止的活跃故事，当当前范围或假设不再适合继续进行时。 |
| `.catdd/metaspec/abortUS/*-UserStory-Tasks.md` | 团队共享 | 与中止故事并排提交已中止的任务制品，供后续分析或下一轮改进规划。 |
| `.catdd/metaspec/doneUS/` | 团队共享 | 提交审查、验证和关闭后的已完成故事记录。 |
| `.catdd/metaspec/doneUS/*-UserStory-Tasks.md` | 团队共享 | 与已关闭用户故事并排提交已完成的任务制品，供后续诊断。 |
| `README_UserStories.md` | 团队共享 | 作为项目级用户故事状态与 AC 追溯状态的唯一共享台账提交。 |
| `README*.md` | 团队共享 | 按需提交项目根 SPEC 文档，如 README、架构设计、用户故事、用户指南、详细设计、错误设计、资源设计、状态设计、性能设计、兼容性设计、诊断设计和验证设计。 |
| `slashCommands/templates/SpecTodoUserStoryTemplate.md` | 团队共享 | 提交用于 `.catdd/metaspec/todoUS/*-UserStory.md` 的可重用每故事模板。 |
| `slashCommands/templates/SpecDoingUserStoryTasksTemplate.md` | 团队共享 | 提交用于 `.catdd/metaspec/doingUS/*-UserStory-Tasks.md` 的可重用任务与 `## Trajectory` 轨迹模板。 |
| `.catdd/metaspec/WorkingProcessLog.md` | 本地工作状态 | 通过 gitignore 忽略个人命令跟踪、临时决策和未解决的本地笔记。 |
| `AGENTS.md` / `AGENTS.override.md`（根目录与嵌套） | 团队共享 | 提交该文件。它是安装器唯一就地修补的智能体文件：`CaTDD Codex instructions` 标记之间的区域可重新生成并归 CaTDD 所有，其余每一行归项目所有且绝不重写。`.clinerules/catdd.md` 等安装器生成的适配文件会被整体重写，不在此登记。 |

推荐的目标项目 `.gitignore` 规则：

```gitignore
/.catdd/metaspec/WorkingProcessLog.md
/.agents/metaspec/WorkingProcessLog.md
/.catdd/spec/WorkingProcessLog.md
```

## 提交区间

Px-SpecFlow 按"区间"而不是按"文件集合"切分提交，使每个提交都能说明它关闭了生命周期的哪一段。`SPEC_makePlan` 决定每个故事的提交粒度，并记录在配对的 `*-UserStory-Tasks.md` 中。

| 提交命令 | 覆盖的区间 | `manualMode` | `autonomousMode` |
| --- | --- | --- | --- |
| `SPEC_commitPreStoryWorks` | `SPEC_openUserStory` 之前的导入、分析与规划输入制品，例如 `pendingNews/` 移动、`analyzedNews/` 归档、`todoUS/` 故事以及 `README_UserStories.md` 台账。 | 可选 | 不适用：故事前阶段始终处于 `manualMode`。当导入阶段以 `analysis_mode: AUTONOMOUS` 无值守运行时该检查点成为默认，但这是命令级参数，不是 `execution_mode`。 |
| `SPEC_commitStepWorks` | 故事区间内单个已验证的生命周期步骤，且仅在 `SPEC_makePlan` 标记为 `commit_step = yes` 的边界上。 | 可选 | 每个已规划的步骤边界上的默认提交 |
| `SPEC_commitStoryWorks` | 整个 `SPEC_openUserStory -> SPEC_closeUserStory` 区间，包含终态生命周期/元文件变更；承担 `pre_close`、`post_close` 与 `span_end` 三个检查点。 | 可选 | 故事完成时的默认提交 |
| `SPEC_commitWorks` | 任意已暂存或最近修改的变更；与故事无关，先取暂存文件，其次取最近修改文件。 | 按需始终可用 | 仍可用，但绝不自动执行 |

```text
故事前区间                              故事区间：SPEC_openUserStory -> SPEC_closeUserStory
导入 / 分析 / 排队                      open -> makePlan -> design -> impl -> review -> close
SPEC_commitPreStoryWorks                SPEC_commitStepWorks   在已规划的步骤边界
                                        SPEC_commitStoryWorks  作为最终的 just-done 提交
```

### 提交计划决策规则

- `SPEC_makePlan` 仅对产生文件变更且具备显式 `PASS`/`GREEN` 门禁的步骤记录 `commit_step = yes`，对无文件变更的审查或规划门禁记录 `commit_step = no`。
- `manualMode` 默认：故事区间通过 `SPEC_commitStoryWorks` 收尾，步骤提交作为可选边界记录为 `commit_step = optional`。
- `autonomousMode` 默认：在每个已规划的步骤边界执行 `SPEC_commitStepWorks`，并由 `SPEC_commitStoryWorks` 完成最终的 just-done 故事提交。
- `single_story_commit = yes` 表示最后把步骤提交压缩为一个故事提交；在 `manualMode` 下 `SPEC_commitStoryWorks` 必须先与开发者确认再改写历史。
- 仅当故事在同一次工作会话中经由导入或分析排队时，才规划 `SPEC_commitPreStoryWorks`。
- 每个终态转换都会结束故事区间并路由到 `SPEC_commitStoryWorks`：`SPEC_closeUserStory` 之后为 `commit_checkpoint = post_close`，`SPEC_partialCloseUserStory`、`SPEC_abortUserStory` 或 `SPEC_suspendUserStory` 之后为 `commit_checkpoint = span_end`，确保没有任何泳道移动被留在未提交状态。
- `SPEC_commitWorks` 仍然是不属于任何区间的通用提交命令（例如文档或工具修复），它绝不推进生命周期状态。

## 流程图

### 第一部分：故事前阶段（到 SPEC_openUserStory）

```mermaid
flowchart LR
    Init["SPEC_initProjectContext"] --> Context[".catdd/metaspec/projectContext.md"]
    UpdateContext["SPEC_updateProjectContext"] --> Context
    Context --> ImportIssue["SPEC_importIssue"]
    Context --> ImportFeature["SPEC_importFeature"]
    Context --> ImportUserStory["SPEC_importUserStory"]

    ImportIssue --> Pending[".catdd/metaspec/pendingNews/*.md"]
    ImportFeature --> Pending
    ImportUserStory --> Todo
    Pending --> AnalyzeIssue["SPEC_analyzeIssue"]
    Pending --> AnalyzeFeature["SPEC_analyzeFeature"]
    AnalyzeIssue --> Todo[".catdd/metaspec/todoUS/*-UserStory.md"]
    AnalyzeFeature --> Todo
    AnalyzeIssue --> Analyzed[".catdd/metaspec/analyzedNews/*.md"]
    AnalyzeFeature --> Analyzed

    Todo --> PreStoryCommit["SPEC_commitPreStoryWorks"]
    PreStoryCommit --> Open["SPEC_openUserStory"]
```

### 第二部分 a：计划后需求与设计通道

本图覆盖计划后的规划、需求导向型更新和设计导向型工作。需求导向型工作更新项目级 `README_UserStories.md` 台账和配对的 `README_UserGuide.md`（以及当使用模块本地需求文档时的模块 `README_UserStory.md`），然后在审查后关闭或转移到设计导向型的下一步。

`SPEC_suspendUserStory` 在第二部分 a 和第二部分 b 中是一个全局中断：从任何活跃的开启后、关闭前的步骤，您可以挂起故事，之后通过 `SPEC_resumeUserStory` 恢复。为使图表可读，此中断只绘制一次，而非从每个节点重复箭头。

```mermaid
flowchart TB
    Open["SPEC_openUserStory"] --> Doing[".catdd/metaspec/doingUS/*-UserStory.md"]
    Doing --> ClearIntent["SPEC_clearStoryIntent"]
    Doing --> Plan["SPEC_makePlan"]
    ClearIntent --> QualityIntent{"intent aligned?"}
    QualityIntent -- "NO" --> ClearIntent
    QualityIntent -- "YES" --> Plan
    Plan --> Tasks[".catdd/metaspec/doingUS/*-UserStory-Tasks.md"]
    Plan --> PlanChoice{"work orientation?"}
    PlanChoice -- "intent unclear" --> ClearIntent
    PlanChoice -- "requirement-oriented" --> UpdateStory["SPEC_updateUserStory"]
    UpdateStory --> ReviewReqStory["SPEC_reviewUserStory"]
    ReviewReqStory --> ReqQuality{"story quality?"}
    ReqQuality -- "NO" --> UpdateStory
    ReqQuality -- "abort" --> Abort2a["SPEC_abortUserStory"]
    ReqQuality -- "YES" --> ReqTail{"after requirement update?"}
    ReqTail -- "requirement-oriented only" --> CommitReq["SPEC_commitStoryWorks"]
    CommitReq --> CloseReq["SPEC_closeUserStory"]
    CloseReq --> DoneReq[".catdd/metaspec/doneUS/*-UserStory.md"]
    ReqTail -- "design-oriented next" --> DesignChoice
    ReqTail -. "sync [x] & expand design tasks" .-> UpdatePlan["SPEC_updateMadePlan"]
    UpdatePlan --> Tasks
    Doing -. "may suspend from any active step" .-> Suspend["SPEC_suspendUserStory"]
    Suspend --> SuspendUS[".catdd/metaspec/suspendUS/*-UserStory.md"]
    SuspendUS -. "resume later with durable work reference" .-> Resume["SPEC_resumeUserStory"]
    Resume --> Doing
    PlanChoice -- "design-oriented" --> DesignChoice{"design state?"}
    PlanChoice -- "implementation-oriented" --> Part2b["continue to Part 2.b"]
    DesignChoice -- "initial arch" --> Arch["SPEC_takeArchDesign"]
    DesignChoice -- "follow-up arch" --> UpdateArch["SPEC_updateArchDesign"]
    DesignChoice -- "initial detail" --> Detail["SPEC_takeDetailDesign"]
    DesignChoice -- "follow-up detail" --> UpdateDetail["SPEC_updateDetailDesign"]
    Arch --> ReviewArch["SPEC_reviewArchDesign"]
    ReviewArch --> QualityArch{"architecture quality?"}
    QualityArch -- "NO" --> UpdateArch["SPEC_updateArchDesign"]
    QualityArch -- "abort" --> Abort2a
    UpdateArch --> ReviewArch
    QualityArch -- "YES" --> Detail
    Detail --> ReadmeDocs["project-root README*.md"]
    Detail --> ReviewDetail["SPEC_reviewDetailDesign"]
    ReviewDetail --> QualityDetail{"detail quality?"}
    QualityDetail -- "NO" --> UpdateDetail["SPEC_updateDetailDesign"]
    QualityDetail -- "abort" --> Abort2a
    QualityDetail -- "YES" --> TailChoice{"after design, what story type?"}
    UpdateDetail --> ReviewDetail
    TailChoice -- "design-oriented only" --> CommitDesign["SPEC_commitStoryWorks"]
    CommitDesign --> CloseDesign["SPEC_closeUserStory"]
    CloseDesign --> DoneDesign[".catdd/metaspec/doneUS/*-UserStory.md"]
    TailChoice -- "implementation follows" --> DesignReady["handoff to Part 2.b"]
    DesignReady -. "sync [x] & expand US/AC/TC slices" .-> UpdatePlan
    Abort2a --> AbortUS2a[".catdd/metaspec/abortUS/*-UserStory.md"]
    AbortUS2a -. "later re-analysis" .-> AnalyzeAbort2a["SPEC_analyzeAbortedUserStory"]
    AbortUS2a -. "new improvement input" .-> ImportIssue2a["SPEC_importIssue"]
```

### 第二部分 b：实现导向型活跃故事生命周期

此图仅在 `SPEC_makePlan` 将故事分类为实现导向型，或第二部分 a 标记了 `implementation follows` 后开始。如果需求准备度不确定，返回第二部分 a 进行 `SPEC_updateUserStory`；如果设计准备度不确定，返回第二部分 a 在测试设计前进行详细设计更新。

挂起在此处同样可用，遵循第二部分 a 中定义的相同全局中断规则，并且不从每个实现节点重新绘制。

```mermaid
flowchart TB
    Part2b["from SPEC_makePlan or Part 2.a"] --> ImplementationChoice{"implementation readiness?"}
    ImplementationChoice -- "design needs rework" --> ReviewStoryRef["return to Part 2.a SPEC_updateDetailDesign"]
    ImplementationChoice -- "pause work" --> Suspend["SPEC_suspendUserStory"]
    Suspend --> SuspendUS[".catdd/metaspec/suspendUS/*-UserStory.md"]
    SuspendUS -. "later resume" .-> Resume["SPEC_resumeUserStory"]
    Resume --> Part2b
    ImplementationChoice -- "abort" --> Abort2b["SPEC_abortUserStory"]
    ImplementationChoice -- "story is test-ready" --> DesignTests["SPEC_designTests"]

    DesignTests --> TESTDesign{"matching TEST_designXYZ exists?"}
    TESTDesign -- "YES" --> CategoryDesign["use TEST_designXYZ contract"]
    TESTDesign -- "NO, clear intent" --> MethodFallback["explicit methodPrompts fallback"]
    TESTDesign -- "NO, unclear intent" --> DetailGap["return to Part 2.a SPEC_updateDetailDesign"]
    CategoryDesign --> ImplTests["SPEC_implTests"]
    MethodFallback --> ImplTests
    ImplTests --> ReviewImplTests["SPEC_reviewImplTests"]
    ReviewImplTests --> ImplCode["SPEC_implProductCodes"]
    ImplCode --> RefactTests{"unit-test cleanup needed?"}
    RefactTests -- "YES" --> RefactTestsCommand["SPEC_refactTests"]
    RefactTestsCommand --> ReviewImplTestsAfterRefactor["SPEC_reviewImplTests"]
    ReviewImplTestsAfterRefactor --> ReviewCode["SPEC_reviewProductCodes"]
    RefactTests -- "NO" --> ReviewCode
    ReviewCode --> QualityCode{"product-code quality?"}

    QualityCode -- "NO, fix in current story" --> DesignRework["return to Part 2.a follow-up detail revision"]
    QualityCode -- "NO, abort current story" --> Abort2b
    QualityCode -- "YES" --> ReviewImplTestsAfterProductCode["SPEC_reviewImplTests"]
    ReviewImplTestsAfterProductCode --> UnitTestQuality{"unit-test review?"}
    UnitTestQuality -- "NO, fix tests/design" --> TestRework["return to SPEC_implTests or SPEC_designTests"]
    UnitTestQuality -- "cleanup needed" --> RefactTestsCommand
    UnitTestQuality -- "YES" --> Commit["SPEC_commitStoryWorks"]
    Commit --> Close["SPEC_closeUserStory"]
    ReviewImplTests -. "sync [x]/REVISE & append Trajectory" .-> UpdatePlan2b["SPEC_updateMadePlan"]
    ReviewCode -. "sync [x]/REVISE & append Trajectory" .-> UpdatePlan2b
    ReviewImplTestsAfterProductCode -. "sync [x]/REVISE & append Trajectory" .-> UpdatePlan2b
    ImplTests -. "step commit at planned boundaries" .-> StepCommit["SPEC_commitStepWorks"]
    ImplCode -. "step commit at planned boundaries" .-> StepCommit
    Close --> Done[".catdd/metaspec/doneUS/*-UserStory.md"]
    Close --> DoneTasks[".catdd/metaspec/doneUS/*-UserStory-Tasks.md"]
    Close -. "post-close lifecycle/meta changes" .-> CommitFinalize["SPEC_commitStoryWorks (post_close / span_end)"]
    Abort2b --> AbortUS2b[".catdd/metaspec/abortUS/*-UserStory.md"]
    AbortUS2b -. "span_end commit" .-> CommitFinalize
    AbortUS2b -. "later re-analysis" .-> AnalyzeAbort2b["SPEC_analyzeAbortedUserStory"]
    AbortUS2b -. "new improvement input" .-> ImportIssue2b["SPEC_importIssue"]
```

## 命令序列

1. 使用 [SPEC_initProjectContext](../commands/Px-SpecFlow/SPEC_initProjectContext.md) 创建第一个项目上下文。
2. 使用 [SPEC_updateProjectContext](../commands/Px-SpecFlow/SPEC_updateProjectContext.md) 当项目事实、约束或惯例发生变化时。
3. 使用 [SPEC_importIssue](../commands/Px-SpecFlow/SPEC_importIssue.md) 或 [SPEC_importFeature](../commands/Px-SpecFlow/SPEC_importFeature.md) 将议题或特性输入导入到 `.catdd/metaspec/pendingNews/`。
   - 使用 [SPEC_importProductRequire](../commands/Px-SpecFlow/SPEC_importProductRequire.md) 导入 PRD、BRD、SRS、RFP 或产品简报；该命令只保留原始材料与元数据，不创建用户故事。
4. 使用 [SPEC_importUserStory](../commands/Px-SpecFlow/SPEC_importUserStory.md) 将已存在的结构化用户故事输入直接排入 `.catdd/metaspec/todoUS/` 队列；优先使用每个模块或子模块的 `README_UserStory.md` 和 `README_UserGuide.md` 作为来源。
5. 使用 [SPEC_analyzeIssue](../commands/Px-SpecFlow/SPEC_analyzeIssue.md) 或 [SPEC_analyzeFeature](../commands/Px-SpecFlow/SPEC_analyzeFeature.md) 将待处理的议题/特性输入转换为 `.catdd/metaspec/todoUS/` 中的用户故事，并将原始输入移动到 `.catdd/metaspec/analyzedNews/`，同时强制追加 `## Chat History`（`chatHistory`）章节记录如何分析该议题或特性（尤其是 `BRAINSTORM` 模式下的开发者/CodeAgent 对话与决策）。
   - 使用 [SPEC_analyzeProductRequire](../commands/Px-SpecFlow/SPEC_analyzeProductRequire.md) 通过 `decompose`、`next_wave` 或 `reconcile_delta` 创建或演进配置的常驻 PRD。该命令不创建故事；随后将选定的 `PRD-FEAT-*` 特性传给 `SPEC_analyzeFeature(prd_feature_id)`。
   - 这些分析命令使用由 `.github/skills/` 中的需求分析 SKILLs 组合而成的流水线：`write-user-story`、`build-feature-tree`、`elicit-requirements-models`、`extract-business-rules`、`facilitate-example-mapping`、`validate-requirements-criteria`、`prioritize-requirements`。
   - 输出遵循 `SpecTodoUserStoryTemplate.md`。
   - 对于需要对已中止故事进行选择性纠正而非全范围重新分析的中止故事，使用 `SPEC_analyzeAbortedUserStory.md`（在 `## Abort Evidence` 下记录 `### Re-Analysis Chat History`，并在存在关联 `analyzedNews/` 文件时追加至其 `## Chat History`）。
   - 分析将故事排入队列后，使用 [SPEC_commitPreStoryWorks](../commands/Px-SpecFlow/SPEC_commitPreStoryWorks.md) 在开启故事前提交故事前导入/分析区间；当导入阶段以 `analysis_mode: AUTONOMOUS` 无值守运行时，该检查点为默认行为，否则故事前区间始终处于 `manualMode`。
6. 使用 [SPEC_openUserStory](../commands/Px-SpecFlow/SPEC_openUserStory.md) 将选定的用户故事移入 `.catdd/metaspec/doingUS/`。
7. 可选使用 [SPEC_clearStoryIntent](../commands/Px-SpecFlow/SPEC_clearStoryIntent.md)，当开发者意图与 CodeAgent 意图在规划前仍需对齐时。
8. 使用 [SPEC_makePlan](../commands/Px-SpecFlow/SPEC_makePlan.md) 创建配对的 `.catdd/metaspec/doingUS/*-UserStory-Tasks.md` 制品（基于 `slashCommands/templates/SpecDoingUserStoryTasksTemplate.md`），初始化只追加的 `## Trajectory` 轨迹表，将工作以 Markdown 复选框任务的形式表达，区分意图澄清型、需求导向型、设计导向型和实现导向型工作，区分初始设计与后续设计修订，并为已开启的故事选择下一步所需的 `SPEC_*` 步骤。在全部五个 `SPEC_review*` 审查关卡（`SPEC_reviewUserStory`、`SPEC_reviewArchDesign`、`SPEC_reviewDetailDesign`、`SPEC_reviewImplTests`、`SPEC_reviewProductCodes`）、返工循环、故事恢复或 `plan_drift` 检查点之后，使用 [SPEC_updateMadePlan](../commands/Px-SpecFlow/SPEC_updateMadePlan.md) 向 `## Trajectory` 追加时间顺序行、同步 `[ ]`/`[x]` 任务状态，并将粗粒度任务逐步细化为详细设计或 US/AC/TC 执行切片与步骤提交边界。
9. 使用 [SPEC_updateUserStory](../commands/Px-SpecFlow/SPEC_updateUserStory.md)，当计划为需求导向型且项目级 `README_UserStories.md` 与配对 `README_UserGuide.md`（以及采用模块文档时的模块需求文档）必须在下游工作前更新时。
10. 使用 [SPEC_reviewUserStory](../commands/Px-SpecFlow/SPEC_reviewUserStory.md) 在需求更新之后，并验证 `README_UserStories.md` 的 TODO/DOING/DONE 与 AC 追溯状态是否与生命周期制品一致；然后或者关闭纯需求导向型工作（`SPEC_commitStoryWorks` 然后 `SPEC_closeUserStory`，若关闭生成了文件变更则紧接 `SPEC_commitStoryWorks` 的 `post_close` 检查点），或者转移到设计导向型的下一步。
11. 使用 [SPEC_whatsNextTask](../commands/Px-SpecFlow/SPEC_whatsNextTask.md)，当你需要从当前状态获得单个下一步推荐时。
12. 当"确实有问题、但没有任何门禁或归属命令能说清问题是什么"时，使用 [SPEC_whatsWrong](../commands/Px-SpecFlow/SPEC_whatsWrong.md)：它会冻结流程、在 `manualMode` 下把会话从 SpecCoding 切换到 VibeCoding、把这次探索记录到本地工作状态，随后把发现按归属命令逐一回收，并通过 `HARNESS_evolveHarness`（`evolution_mode=auto`）与任意 `SPEC_doXYZ` 恢复命令回到流程。
13. 使用 [SPEC_takeArchDesign](../commands/Px-SpecFlow/SPEC_takeArchDesign.md)，当计划表明需要初始架构工作，在 `README_ArchDesign.md` 与 `README_UbiLang.md` 中产出初始高层架构设计、核心系统概念和模块边界时（应用战略 DDD、架构与安全技能 `define-bounded-contexts`、`define-ubiquitous-language`、`design-architecture-viewpoints`、`apply-architectural-tactics`、`document-architectural-decisions` 与 `design-tool-use-sandboxing`）。
14. 使用 [SPEC_reviewArchDesign](../commands/Px-SpecFlow/SPEC_reviewArchDesign.md) 在详细设计开始前把关架构质量。
15. 使用 [SPEC_updateArchDesign](../commands/Px-SpecFlow/SPEC_updateArchDesign.md) 进行后续架构修订，当架构审查、故事级反馈或已开启的更新故事识别出缺失或薄弱的架构设计时。
16. 使用 [SPEC_takeDetailDesign](../commands/Px-SpecFlow/SPEC_takeDetailDesign.md) 产出初始详细设计和验收标准，包括按需创建其他项目根 `README*` SPEC 文档（如 `README_DetailDesign.md`、`README_StateDesign.md`、`README_SecurityDesign.md`，应用 `design-architecture-viewpoints`、`apply-architectural-tactics` 与 `design-tool-use-sandboxing`）。
17. 使用 [SPEC_reviewDetailDesign](../commands/Px-SpecFlow/SPEC_reviewDetailDesign.md) 在实现导向型步骤之前把关详细设计质量。
18. 使用 [SPEC_updateDetailDesign](../commands/Px-SpecFlow/SPEC_updateDetailDesign.md) 进行后续详细设计修订，当详细审查发现缺失或薄弱的设计时。
19. 使用 [SPEC_designTests](../commands/Px-SpecFlow/SPEC_designTests.md) 进入 CaTDD 测试设计，通常通过 P0/P1/P2 流程，当计划表明故事已为测试准备好时。
20. 使用 [SPEC_implTests](../commands/Px-SpecFlow/SPEC_implTests.md)、[SPEC_reviewImplTests](../commands/Px-SpecFlow/SPEC_reviewImplTests.md)、[SPEC_implProductCodes](../commands/Px-SpecFlow/SPEC_implProductCodes.md) 和 [SPEC_reviewProductCodes](../commands/Px-SpecFlow/SPEC_reviewProductCodes.md) 进行测试优先的执行和审查，然后在故事区间提交前再次运行 `SPEC_reviewImplTests`。每次 `SPEC_reviewImplTests` 和 `SPEC_reviewProductCodes` 执行后（无论 `PASS` 还是 `REVISE`），使用 [SPEC_updateMadePlan](../commands/Px-SpecFlow/SPEC_updateMadePlan.md) 将审查结论追加到 `## Trajectory` 并更新 `*-UserStory-Tasks.md` 中的 `[x]`/`[ ]` 切片或返工状态。可选使用 [SPEC_refactTests](../commands/Px-SpecFlow/SPEC_refactTests.md) 进行 GREEN 状态下不改变行为的 unit-test cleanup；重构后运行 `SPEC_reviewImplTests`，当审查范围变化时重跑 `SPEC_reviewProductCodes`，并在故事区间提交前再次运行 `SPEC_reviewImplTests`。在计划标记为 `commit_step = yes` 的步骤边界上，该步骤门禁通过后使用 [SPEC_commitStepWorks](../commands/Px-SpecFlow/SPEC_commitStepWorks.md)。
21. 使用 [SPEC_suspendUserStory](../commands/Px-SpecFlow/SPEC_suspendUserStory.md)，当活跃工作需要暂停且必须保留可恢复的持久引用（例如 git 分支或 worktree）时；随后通过 `SPEC_commitStoryWorks` 以 `commit_checkpoint = span_end` 或等价的恢复分支 WIP 提交记录 `suspendUS/` 泳道移动。
22. 使用 [SPEC_resumeUserStory](../commands/Px-SpecFlow/SPEC_resumeUserStory.md) 将挂起故事恢复到活跃工作态并继续执行。
23. 使用 [SPEC_abortUserStory](../commands/Px-SpecFlow/SPEC_abortUserStory.md)，从第二部分 a 或第二部分 b，当活跃故事存在阻塞性的范围、假设、设计、测试或产品质量问题，应被保留而非继续就地修补时；随后通过 `SPEC_commitStoryWorks` 以 `commit_checkpoint = span_end` 提交 `abortUS/` 泳道移动。中止后，或者使用 `SPEC_analyzeAbortedUserStory` 分析已中止的故事以供后续故事轮次，或者使用 `SPEC_importIssue` 创建新的改进/细化输入。
24. 使用 [SPEC_commitStoryWorks](../commands/Px-SpecFlow/SPEC_commitStoryWorks.md) 以 `commit_checkpoint = pre_close` 提交整个 `SPEC_openUserStory -> SPEC_closeUserStory` 区间，然后使用 [SPEC_closeUserStory](../commands/Px-SpecFlow/SPEC_closeUserStory.md)，当关闭生成的元/生命周期文件发生变更时再以 `commit_checkpoint = post_close` 运行一次 `SPEC_commitStoryWorks`，随后在需要时执行合并/集成（例如 [SPEC_mergeWorks](../commands/Px-SpecFlow/SPEC_mergeWorks.md)）；若未使用专用故事分支，合并会自动跳过。区间内的已规划步骤提交使用 [SPEC_commitStepWorks](../commands/Px-SpecFlow/SPEC_commitStepWorks.md)，不属于任何区间的通用变更使用 [SPEC_commitWorks](../commands/Px-SpecFlow/SPEC_commitWorks.md)。
25. 使用 [SPEC_patchOriginalCaTDD](../commands/Px-SpecFlow/SPEC_patchOriginalCaTDD.md)，当已安装 CaTDD 的项目产生了有效的元文件改进并需要在非默认分支上回补到原始 CaTDD 仓库时。

## 循环守卫（死循环预防）

死循环（DeadLoop）是指在两个 `SPEC_*` 命令之间反复执行相同步骤或往复震荡，而未朝着故事目标取得任何可观测的实质进展。Px-SpecFlow 中的每个返工循环都必须是有界的，并且遵循“收敛或中止”原则：绝不能无限循环“直到其工作”。持续循环直至 `PASS`/`GREEN`、有界的返工计数耗尽，或出现无进展/所有权边界/中止信号，随后明确路由或中止，而非静默重新运行。

### 治理默认值

循环上限由 `codeAgents/utCodeAgentCLI/` 中的智能体可靠性策略和契约设定，并在理论上与 SGRM（arXiv:2607.16680 算法 1）的**闭环再生预算（Closed-Loop Regeneration Budget, $B$）**严格对齐：

- `maxStepRetry = 2`：相同失败生命周期步骤的最大重试次数。
- `maxRunCorrectionLoop = 3`：单次运行的最大纠错循环迭代次数（$B \le 3$）。
- `max_correction_attempts` 默认值 `3`：单命令局部限制输入（例如 `SPEC_implProductCodes`、`TEST_implTestCase`）。
- SGRM 算力预算协议（$B$）：拒绝采样重试循环必须是有界且有限的（$B \le 3$）。预算耗尽时，智能体严禁无限循环或暗中降低准入断言；必须回滚至干净工作区基线，输出结构化失败诊断报告，将 TC 标记为 `🚫 BLOCKED`，并升级转交人类治理层。
- ASR-R1：重试与纠错循环在预算耗尽时应是有界且确定性的。

### 通用终止条件

每个返工循环（`review -> update -> review`、`impl -> review -> impl` 及其测试/设计变体）在遇到以下首个条件时终止：

1. `PASS`/`GREEN` —— 满足关卡的退出条件。
2. 有界重试/纠错预算耗尽（`maxStepRetry`、`maxRunCorrectionLoop` 或 `max_correction_attempts` $B \le 3$）。
3. 重复的无进展证据 —— 相同失败持续存在，未向目标产生任何有效变更。
4. 范围膨胀超出已评审的设计或活跃故事。
5. 证据冲突或责任主体不明确 —— 向开发者提问（`ASK`）。
6. 中止 —— 问题改变了故事意图或使假设失效；使用 `SPEC_abortUserStory`。
7. 到达所有权边界 —— 路由至规范的 `SPEC_*`/`TEST_*`/`HARNESS_*` 责任命令。

无进展终止必须保留最新观测到的证据，将工作区回滚至上一个干净基线（防止半成品或脏代码污染），输出结构化失败诊断报告（`failure_type`、`attempt_count`、`sut_snapshot`、`assertion_diff`），将用例标记为 `🚫 BLOCKED`，并进行路由或提问；绝不能谎称成功。

### 路由而非重复循环

- 架构审查失败 -> `SPEC_updateArchDesign`，随后通过 `SPEC_reviewArchDesign` 重新把关，有界。
- 详细设计审查失败 -> `SPEC_updateDetailDesign`，随后通过 `SPEC_reviewDetailDesign` 重新把关，有界。
- 需求审查失败 -> `SPEC_updateUserStory`，随后通过 `SPEC_reviewUserStory` 重新把关，有界。
- 测试实现缺陷 -> `SPEC_implTests`；测试设计/覆盖缺口 -> `SPEC_designTests`；产品代码缺陷 -> 在 `SPEC_implProductCodes` 中局部有界纠正，或按其冲突守卫进行设计路由。
- 达到上限且无进展 -> 请求 `ASK` 决策；在 `manualMode` 下问题仍未证实时可使用 [SPEC_whatsWrong](../commands/Px-SpecFlow/SPEC_whatsWrong.md)；当问题改变了故事意图或使假设失效时，必须使用 `SPEC_abortUserStory`。

故障分类遵循 ASR-R3：仅对瞬态故障进行重试；对永久性故障进行确定性路由。若在达到上限后仍无进展，不要继续就地打补丁：`manualMode` 会话可在问题仍未证实时升级到 `SPEC_whatsWrong`；`autonomousMode` 运行无法切换纪律，必须暂停并把选择交给开发者；当问题改变了故事意图或使假设失效时，必须使用 `SPEC_abortUserStory` 将故事移入 `.catdd/metaspec/abortUS/` 供后续重新分析。

## 冲突守卫

- `Px SpecFlow` 仅定义生命周期编排；CaTDD 方法语义保留在 `methodPrompts` 中。
- `SPEC_*` 命令可以调用 `TEST_*` 命令，但不得替换 P0/P1/P2 类别规则。
- 不得在意图澄清型、需求导向型或设计导向型故事上执行 `autonomousMode`；仅实现导向型故事支持自主执行。若在非实现故事上触发了自主模式，必须暂停并强制回到交互式 `manualMode`。
- 在需求导向型工作中，不得跳过 `SPEC_reviewUserStory` 在 `SPEC_updateUserStory` 之后。
- 当 `README_UserStories.md` 的 TODO/DONE 或 AC 追溯状态过期时，不得将故事生命周期视为完成。
- `SPEC_takeArchDesign` 和 `SPEC_reviewArchDesign` 必须使架构保持以模块上下文为中心，并显式记录消费该模块的系统上下文。
- 当活跃故事的开发者意图和 CodeAgent 意图未明确时，不得开始设计。
- 当活跃工作有必须稍后恢复的变更时，不得在未保留可恢复的持久工作引用（如 git 分支或 worktree）时挂起故事。
- 在 `SPEC_makePlan` 之后，仅将 `SPEC_take*Design` 用于初始设计工作，将 `SPEC_update*Design` 仅用于针对现有设计证据、审查反馈或故事级设计缺口的后续设计修订。
- 每个产生设计的步骤（`SPEC_takeArchDesign`、`SPEC_updateArchDesign`、`SPEC_takeDetailDesign`、`SPEC_updateDetailDesign`）必须在后续生命周期步骤之前跟随其审查关卡。
- 每个已实现 unit-test 步骤（`SPEC_implTests`、`SPEC_refactTests`）必须在产品代码实现、产品代码审查交接或任何提交检查点（`SPEC_commitStoryWorks` 或已规划的 `SPEC_commitStepWorks` 边界）之前跟随 `SPEC_reviewImplTests`。
- 每个产品代码实现/审查步骤（`SPEC_implProductCodes`、`SPEC_reviewProductCodes`）必须在故事区间提交（`SPEC_commitStoryWorks`）或覆盖产品代码的已规划 `SPEC_commitStepWorks` 边界之前，跟随 `SPEC_reviewImplTests`。
- `SPEC_refactTests` 只能清理已经 GREEN 的已实现测试；若发现缺失行为、新覆盖、错误分类或验收歧义，必须路由回相应的设计或实现命令。
- 当发现的问题改变了故事意图、使假设失效或需要新的分析/改进轮次时，使用 `SPEC_abortUserStory` 而不是继续活跃故事。
- `SPEC_commitStoryWorks` 的 `pre_close` 检查点覆盖故事区间的实现与设计制品；由关闭生成的生命周期/元文件变更需要在关闭完成前立即进行 `post_close` 检查点。
- 不得把 `SPEC_commitWorks` 当作区间提交：它绝不推进生命周期状态，故事区间也绝不会由通用提交关闭。
- 不得在故事已移入 `.catdd/metaspec/doingUS/` 之后运行 `SPEC_commitPreStoryWorks`，也不得在 `SPEC_makePlan` 未标记为可提交的边界上运行 `SPEC_commitStepWorks`。
- `SPEC_patchOriginalCaTDD` 是仅下游到上游的（已安装项目到原始 CaTDD），不得用作上游到已安装的同步命令。
- 如果产品意图不明确，保持用户故事开启并向开发者询问，而不是编造需求。
- 不得使用 `SPEC_whatsWrong` 规避门禁、缺失需求、验收标准或写入验证；当存在归属命令时，应路由到该命令而不是切换纪律。
- 不得在 `autonomousMode` 下运行 `SPEC_whatsWrong`；智能体可以提出切换建议，但无人值守运行必须暂停并强制回到 `manualMode`。
- 不得在 VibeCoding 内暂停 `ONE-MORE-THING`，也不得在某个 `SPEC_*` 步骤重新采纳之前把探索性修改当成已采纳的故事工作，或纳入任何故事区间提交。
- 不得根据运行环境推断 `execution_mode`：人类聊天驱动方与 code agent 驱动方各自声明其模式，记录到制品中的就是该声明值。
- 不得让 code agent 驱动方越过导向边界：`autonomousMode` 默认值仍仅限实现导向工作，遇到意图澄清型、需求导向型或设计导向型故事必须暂停并退回 `manualMode`。
- 不得让 `AGENTS.md` 凌驾于方法语义、分类语义、门禁规则、追溯关系或项目事实之上；它只拥有"操作约定"，冲突必须上报而不是照办。
- 不得重写 `pre-existing` 或 `mixed` 的 `AGENTS.md` 手写区域；只有标记之间由 CaTDD 受管的区域归 CaTDD 所有且可重新生成。安装器生成的适配文件不含此类区域，不在范围内。
