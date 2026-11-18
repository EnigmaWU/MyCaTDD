# 《掌握需求过程（第 3 版）》与 CaTDD 对比分析

## 需求工程能力与 PRD 支持演进路线图

本文对比 Suzanne Robertson 与 James Robertson 的经典著作《Mastering the Requirements Process: Getting Requirements Right, Third Edition》（**Volere** 需求工程方法的奠基之作）与当前 CaTDD 方法体系及 `Px-SpecFlow` 命令系统。本文沿用 [《软件架构基础（第 2 版）》与 CaTDD 对比分析](Fundamentals-of-Software-Architecture-2e_vs_CaTDD_ZH.md) 的工程专著对比范式，将数十年工业界需求工程精髓直接桥接至 AI 原生规范治理与 **CaTDD 对 PRD 的支持设计**。

证据来源：

- [原书电子版][source-book]
- [PRD 与 LLM 对比 CaTDD 综合报告](../papers/PRD_with_LLM_vs_CaTDD_ZH.md)
- [EPIC（2610.07534）与 CaTDD 对比报告](../papers/2610.07534_vs_CaTDD_ZH.md)
- [CaTDD 方法提示词](../../methodPrompts/)
- [CaTDD 斜杠命令](../../slashCommands/)
- [`slashCommands/templates/`](../../slashCommands/templates/) 中当前的需求与验证模板

[source-book]: <../epubs/Mastering the Requirements Process_ Getting Requirements Right.epub>

作为一部工程实践方法论专著，Volere 的模型、模板与启发式规则源自长期工业咨询实践而非随机对照实验。本文将书中的核心机制作为高杠杆工程结构加以审视，并与前文 9 篇编码智能体实证论文的结论交叉印证。

---

## 1. 执行摘要

如果说 Richards 与 Ford 的《软件架构基础》补强了 CaTDD 的 **`iWhyD`**（设计理由层），那么 Robertson 夫妇的《掌握需求过程》就是 CaTDD **`youWantR`**（用户需求意图层）最正统的方法论宝库——尤其当输入从单点 Issue/Feature 扩展到**多特性复杂 PRD** 时。

在“已经拥有一个边界清晰的 User Story”之后，CaTDD 现有的下游控制力极强：它强制执行 `From / Given / When / Then / Counter`（`CaTDD-AC`）、`AskWhy` 来源追问、7 类歧义坏味道扫描、`README_UbiLang.md` 受控规范词（`MUST` / `MUST NOT`）、$1\text{ AC} : N\text{ TPs}$ 防御性测试点发现、语义 `RED/GREEN` 门禁与有界评审循环。

然而，在 `todoUS` 或 `@[SUT]` 边界诞生**之前**的上游问题界定与业务切分链条上，CaTDD 目前仍相对薄弱，而这恰恰是 Volere 最不可替代的强项：

```text
项目目标（PAM：Purpose 目的 / Advantage 收益 / Measurement 度量）
  -> 工作范围上下文（Work Scope）与相邻系统（Adjacent Systems）
  -> 业务事件与“非事件”（外部事件 + 时间触发事件 + 预期未发生事件）
  -> 业务用例（BUC：端到端真实业务响应）
  -> 棕牛模型本质抽象（“在线上思考”：How-Now -> What-Now -> Future-What）
  -> 产品边界与产品用例（PUC：决定哪一部分交由软件自动化）
  -> 原子需求三元组（Description 描述 + Rationale 理由 + Fit Criterion 验收基准）
  -> 10 项质量门禁（Quality Gateway：拦截伪装成需求的方案、镀金与范围蔓延）
  -> 等候室（#26 Waiting Room）与解决方案构想（#27 Ideas for Solutions）分流隔离
  -> CaTDD User Story / CaTDD-AC / @[SUT] / TP / TC
```

面向 CaTDD（特别是即将设计的 **CaTDD PRD 支持能力**），本书导出四项最高优先级演进方向：

1. **将 PRD 建模为“需求知识模型（Requirements Knowledge Model）”（`metaspec` 中的结构化事实图谱），而非一篇冗长僵化的瀑布式大文档**（第 16 章与附录 D）。
2. **从业务事件、非事件与棕牛模型“线上本质（Essence）”推导产品用例（`PUC`）与 `@[SUT]` 边界**，从根源上阻止编码智能体编写“伪敏捷”底层技术卡片或照搬旧系统的“技术化石”。
3. **引入 Volere 三大完备性探针（`Non-Events 非事件` + `数据 CRUD 矩阵` + `保管型流程 Custodial Processes`）与非对称 Kano 价值评分（`满意度` vs. `不满意度`）**，系统性攻克 `Zero2Repo` 揭示的 90%–99% 长尾规则漏检难题。
4. **吸收 Volere 两大卫生隔离区——`等候室（#26 Waiting Room）`与`解决方案构想（#27 Ideas for Solutions）`——以及`兔子/骏马/大象（Rabbit / Horse / Elephant）`分级裁剪原则**，让 PRD 既不混入过早的底层实现代码，又能无损保存后续波次需求而不触发“Markdown 泛滥灾难”。

---

## 2. 本书真正贡献了什么

### 2.1 “需求知识模型”对比“规范文档”（第 16 章与附录 D）

Volere 提出了极具前瞻性的二元区分：

- **需求知识模型（Requirements Knowledge Model）**：在需求探索中积累的所有概念类与关联事实构成的结构化知识图谱。
- **规范文档（Specification）**：仅仅是针对特定读者与项目正式度，从该知识模型中投影导出的一种视图。

*“思考事实本身，而不是纠结文档外壳（Think facts, not documents）。”* 无论项目采用敏捷故事卡还是正式规格书，底层的语义关联（`项目目标 <-> 业务事件 <-> BUC <-> PUC <-> 原子需求 <-> 验收基准 <-> 测试`）始终守恒。

### 2.2 启动三要素（Scope-Stakeholders-Goals）与 PAM 目标公式（第 3 章）

在项目启动（Project Blastoff）阶段，**范围（Scope）**、**干系人（Stakeholders）**与**目标（Goals）**构成相互咬合的三角，绝不能孤立拍板：

- **项目目标遵循 `PAM` 三元组**：**Purpose**（为什么要做）、**Advantage**（带来的业务优势）与 **Measurement**（证明项目目标本身达成的量化验收基准）。
- **全景干系人地图**：除终端用户外，显式纳入发起人、客户、领域专家、合规检查员（Inspectors）、运维人员、**相邻系统（Adjacent Systems）**以及**负面干系人（Negative Stakeholders）**（因新系统受损、抵触或企图滥用/攻击系统的角色）。
- **解决方案约束 vs. 项目约束**：严格区分强制技术架构限定与工期/预算限定。

### 2.3 先有工作范围，再划产品范围：`业务事件 -> BUC -> PUC`（第 4 章与第 8 章）

*“绝不能先入为主地假定‘软件系统’的边界（The 'System' Cannot Be Assumed）。”* 绝大多数糟糕的 PRD 一上来就困在软件界面或接口里。Volere 要求从外部视角倒推：

1. **工作范围（Work Scope）**：用上下文图划定受影响的业务领域及外围不研究的**相邻系统**与边界数据流。
2. **业务事件（Business Event）**：来自外部的服务诉求——包括相邻系统发入数据流的**外部事件**与到达预定时刻的**时间触发事件**。
3. **业务用例（`BUC`）**：组织对单个业务事件的完整端到端响应，打破部门泳道（*“Remove the swim lanes”*），把属于同一业务目的的活动聚拢在一起。
4. **产品用例（`PUC`）**：在理解完整 `BUC` 后，权衡价值、成本与体验，有意识地划定其中交由软件产品自动化的那一部分边界。

### 2.4 棕牛模型（The Brown Cow Model）：“在线上思考”（第 5 章与第 7 章）

借用英语正音短语 *"How now brown cow"*，Volere 用一条水平抽象分界线划分四个视角：

| 时间维度 | **HOW（线下：物理与技术实现态）** | **WHAT（线上：业务本质策略态）** |
| --- | --- | --- |
| **NOW（现状）** | **How-Now**：当前的表单、人工操作、旧脚本、旧数据库与部门分工 | **What-Now**：剥离一切当前技术载体后的纯业务策略**本质（Essence）** |
| **FUTURE（未来）** | **Future-How**：选定的新软件产品架构、界面交互与技术实现 | **Future-What**：不带技术偏见的理想未来业务策略与核心规则 |

如果从 `How-Now` 直接跳到 `Future-How`，就会把旧流程里的“技术化石（Technological Fossils）”原封不动搬进新软件，或把预设方案误当成真实需求。高质量需求分析必须先升维到**线上**（`How-Now -> What-Now -> Future-What`），再降维设计 `Future-How`。

### 2.5 “验收基准（Fit Criterion）才是真正的需求，描述只是意图”（第 12 章）

在 Volere 中，任何一条完整的原子需求都必须具备三位一体结构：

1. **描述（Description）**：干系人用自然语言表达的诉求意图。
2. **理由（Rationale）**：为什么需要该需求（揭示深层业务动机，防止后续维护产生蝴蝶效应）。
3. **验收基准（Fit Criterion）**：判断解决方案是否“恰如其分满足需求（不多也不少）”的**客观量化标尺**（时间阈值、数值区间、决策表、函数曲线、合规标准或受控评测通过率）。

功能需求的 Fit Criterion 直接转化为**测试用例规格**；非功能需求的 Fit Criterion 则对 Volere 8 大类 NFR（**第 10–17 类**：外观感受、易用性与人性化、性能、运行与环境、可维护性与支持、安全［访问/完整性/隐私/审计/免疫］、文化与政治、法律法规）执行强制量化。

### 2.6 12 属性原子需求雪卡（Snow Card）与非对称满意度评分（第 16 章）

Volere 用**雪卡（Snow Card / Atomic Requirement Shell）**封装每条原子需求的 12 项标准属性：

- `需求编号`、`需求类型`（1–27）、`关联业务事件 / BUC / PUC 编号`
- `描述（Description）`、`理由（Rationale）`、`提出人（Originator，明确的责任干系人）`
- `验收基准（Fit Criterion）`
- **`客户满意度（Customer Satisfaction，1–5）`**（实现后有多惊喜）与**`客户不满意度（Customer Dissatisfaction，1–5）`**（若不实现会造成多大痛苦或损失！）
- `优先级`、`冲突项（Conflicts，与之互斥的其他需求编号）`、`支撑材料`与`变更历史`

将“满意度”与“不满意度”拆开打分（类 Kano 模型），精准暴露了那些“做出来用户觉得理所应当（`Sat = 1`），但一旦漏掉就会酿成事故（`Dissat = 5`）”的底线型需求（如幂等防重、权限隔离、崩溃恢复）——弥补了单一“用户价值”打分的盲区。

### 2.7 10 项质量门禁（The Quality Gateway，第 13 章）

任何候选需求在获准进入正式规范或开发待办池之前，必须逐一通过 **Quality Gateway** 的 10 道关卡：

1. **在范围内吗？（Within Scope?）**
2. **与目标相关吗？（Relevant?）**（能否追溯至 `PAM` 项目目标？）
3. **属性完整吗？（Complete?）**（雪卡关键属性是否齐全？）
4. **对干系人清晰无歧义吗？（Meaningful?）**
5. **验收基准可测试吗？（Fit Criterion Testable?）**
6. **术语一致吗？（Consistent Terminology?）**（是否严格遵循术语表与数据字典？）
7. **在约束内可行吗？（Viable within Constraints?）**
8. **是真实需求还是预设方案？（Requirement or Solution?）**（拦截过早混入的具体技术实现！）
9. **属于镀金吗？（Gold Plating?）**
10. **属于范围蔓延吗？（Requirements Creep?）**

### 2.8 三大系统化完备性探针：非事件、CRUD 矩阵与保管型流程（第 17 章）

Volere 不靠主观拍脑袋问“还有没有漏掉的需求”，而是提供三把确定性手术刀：

1. **非事件（Non-Events）**：对每个预期的业务事件（如“客户支付账单”、“边缘节点上报心跳”），反向追问：**当该事件在规定时限内未发生时，系统必须如何响应？**（催缴逾期账单、触发离线告警与降级）。
2. **事件-数据 CRUD 矩阵**：将所有业务事件与数据字典中的每个业务数据类做 `Create / Reference / Update / Delete` 交叉矩阵。任何持久化数据类**至少必须被创建（C）且被引用（R）**；矩阵中的空白格直接暴露遗漏的业务事件与用户故事！
3. **保管型流程（Custodial Processes）**：区分实现产品核心价值的**基础流程（Fundamental Processes）**与维持主数据/配置数据鲜活可用的**保管型流程**——凡含可变属性的数据类，必有配套的保管维护事件。

### 2.9 按风险分级裁剪（`兔子 / 骏马 / 大象`）与阶段突围条件（第 2 章与第 9 章）

Volere 在每一章开头都设有 **Formality Guide（正式度指南）**，彻底否定一刀切流程：

- **兔子项目（Rabbit）**：小规模、低风险、高频敏捷交付——白板草图、简短启动会、从高优先级 BUC 直接派生 User Story（`I-4`）、在故事评审中轻量执行质量门禁。
- **骏马项目（Horse）**：中等规模与风险——记录启动交付物、编写关键 BUC/PUC 场景与数据字典、由 2–3 人小组把守质量门禁。
- **大象项目（Elephant）**：安全关键、强监管、跨地域或外包交付——完整覆盖 27 节模板、正式同行评审（Inspection）与端到端原子追溯。

第 9 章进一步定义了外部（External）、迭代（Iterative）与顺序（Sequential）三大策略下的**突围条件（Breakout Conditions）**：*“在每个阶段只需获取足以安全进入下一活动的知识——既不能少，也绝不多写废话（Write fewer requirements）。”*

### 2.10 27 节模板中的两大“防污染隔离区”（第 16–17 章与附录 A）

Volere 模板第五部分 **项目问题（Sections 18–27）** 巧妙化解了 PRD 编写中最棘手的四类混杂污染：

- **第 18 节（`Open Issues` 未决问题）**：显式集中追踪待澄清事项，绝不掩埋在正文中。
- **第 20 节（`New Problems` 新生问题）与第 22 节（`Migration` 迁移要求）**：诚实评估新产品上线后可能对现有环境、老系统或用户习惯造成的冲击及数据迁移义务。
- **第 26 节（`Waiting Room` 等候室）**：为超出当前周期胃口（Appetite）或留待后续迭代（Wave $2..K$）的合法需求提供专属暂存区——既做到 100% 不丢失，又保持当前交付面高度精炼。
- **第 27 节（`Ideas for Solutions` 解决方案构想）+ `技术性需求（Technological Requirements）`**：把访谈或草稿 PRD 中夹带的底层实现点子从第 9 节功能需求中剥离出来单独存放——既守住了 `youWantR`（`WHAT`）的纯粹性，又把有价值的设计灵感无损转交给后续架构/详细设计（`iWhyD`）！

---

## 3. 结构分类映射：Volere vs. CaTDD

```text
┌──────────────────────────────────────────────────────────────────────────┐
│      《掌握需求过程 / Volere》（第 3 版，Robertson & Robertson）          │
├──────────────────────────────────────────────────────────────────────────┤
│  Volere 需求知识模型（结构化事实图谱，而非单体散文）：                   │
│    • 项目驱动 (1-2)：PAM 目标 + 干系人地图（含负面干系人与相邻系统）     │
│    • 项目约束 (3-5)：强制约束 + 命名术语表 + 相关事实/业务规则/假设      │
│    • 工作到产品 (6-9)：业务事件（+ 非事件）-> BUC                        │
│      -> 棕牛线上本质 -> PUC 自动化边界 + 数据字典与 CRUD 完备性矩阵      │
│    • 非功能需求 (10-17)：外观、易用性、性能、运行环境、维护、            │
│      安全（访问/完整性/隐私/审计/免疫）、文化、法律合规                  │
│    • 原子雪卡：描述 + 理由 + Fit Criterion + 提出人 + 满意/不满意度 + 冲突│
│    • 治理机制：10 项质量门禁 + 兔子/骏马/大象分级裁剪 + 阶段突围条件     │
│    • 项目问题 (18-27)：未决问题、新生问题(#20)、迁移(#22)、              │
│      等候室(#26 Waiting Room)、解决方案构想(#27 Ideas for Solutions)     │
└────────────────────────────────────┬─────────────────────────────────────┘
                                     │ 互补生命周期映射
                                     ▼
┌──────────────────────────────────────────────────────────────────────────┐
│                          CaTDD 与 Px-SpecFlow                            │
├──────────────────────────────────────────────────────────────────────────┤
│  metaspec + SPEC = youWantR + iWhyD + aiHowC：                           │
│    • 上下文与统一语言：projectContext.md + README_UbiLang.md             │
│    • 导入与归档：pendingNews/ -> analyzedNews/（+ 强制 Chat History）    │
│    • 故事与总台账：todoUS/doingUS/doneUS + README_UserStories.md         │
│    • CaTDD-AC：From (Rule/Example/AskWhy) / Given / When / Then / Counter│
│    • 设计分流 (iWhyD)：README_Arch/Usage/Detail/State/Perf/              │
│      Security/Error/Resource/Compat/DiagnosisDesign.md                   │
│    • 验证实现 (aiHowC)：README_DetailVerifyDesign.md（TP 台账）          │
│      -> US/AC/TP/TC 常驻注释骨架 -> 语义 RED -> GREEN                    │
│    • 门禁防线：AST 坏味道扫描 + Stage 1/2 EPIC 充分性 + ONE-MORE-THING   │
└──────────────────────────────────────────────────────────────────────────┘
```

---

## 4. SAME 分析：本书与 CaTDD 的深层共识

### 4.1 没有“理由”的需求不允许立项（`Rationale` == `From` + `AskWhy`）

Volere 强调缺少 `Rationale` 的需求往往掩盖了伪装的预设方案，且会在日后维护时引发连锁破坏；CaTDD 的 `CaTDD-AC` 证据门禁同样强制每条 AC 的 `From` 字段必须解析出至少一条有源依据的 `Rule` 或 `Example`，否则停机触发 `AskWhy`。

### 4.2 量化验收基准 == 可观测测试预言机（Observable Oracle）

Volere 最著名的格言——*“Fit Criterion 才是真正的需求，Description 只是意图”*——与 CaTDD 强制每条 `CaTDD-AC` 的 `THEN` 和每个 `TP` 都必须声明可观测预言机（精确阈值、决策谓词或状态迁移）并用 `SMELL-BOUND` 拦截主观形容词的纪律完全一致。

### 4.3 “知识模型优先于静态文档” == `metaspec` + 常驻注释 `SPEC`

Volere 将底层**需求知识模型**与具体交付模板解耦；CaTDD 将 `metaspec` 过程控制制品与 `SPEC = youWantR + iWhyD + aiHowC` 解耦，并把 `US/AC/TP/TC` 直接写入测试源码注释成为活文档。

### 4.4 统一术语表与受控情态词纪律

Volere 第 4 节（命名约定与术语）、第 7 节（数据字典）以及第 17 章用强制词 `"shall"` 替代模糊词 `"should"` 的规范，直接对应 CaTDD 的 `README_UbiLang.md`、`Input and Output Dictionary` 以及 `SMELL-MODAL`（`MUST` / `MUST NOT` / 带条件 `SHOULD` / `MAY`）。

### 4.5 严防过早技术方案污染需求边界

Volere 的棕牛模型“在线上思考”与质量门禁第 8 关（*是需求还是方案？*），与 CaTDD 严格切分 `youWantR` 与 `iWhyD`（以及 EPIC 的 `C1 Scope Discipline`）如出一辙。

### 4.6 负面干系人与误用场景 == CaTDD `P0 Misuse` 与 `P2 Security`

Volere 第 3 章的**负面干系人**与第 6 章的**误用场景（Misuse Cases）**，与 CaTDD 的 `P0 Misuse`（调用方违规）、`P2 Security` 安全边界以及 `arXiv:2610.03820v1` 的架构锚定误用中间层高度同源。

---

## 5. DIFF 分析：本书与 CaTDD 的互补性

| 维度 | Volere（《掌握需求过程》第 3 版） | CaTDD 与 `Px-SpecFlow` |
| --- | --- | --- |
| 核心覆盖区间 | 上游业务范围界定、工作调研、产品自动化边界划定与规范完备性审查 | Story 就绪门禁、架构/详细设计、`US/AC/TP/TC` 骨架、`RED/GREEN` 编码与 CI 闭环 |
| 边界推导方法 | 显式 `工作范围 -> 业务事件 -> BUC -> 棕牛本质 -> PUC` 推导链 | 直接从 Story / `@[SUT]` 起步，处理大型 PRD 时缺少从业务流划定自动化边界的前置步骤 |
| 完备性防漏机制 | **非事件（Non-Events）**、**事件-数据 CRUD 矩阵**、**保管型流程**及 10–17 类 NFR 检查表 | 面向单特性/SUT 的 **P0/P1/P2/P3 扫描**、实例映射（Example Mapping）、OOPSI 与业务规则分类 |
| 优先级评估模型 | 非对称类 Kano 双维打分：**`满意度 (1–5)` + `不满意度 (1–5)`** + 多因子加权 | `SpecTodoUserStoryTemplate.md` 中的对称公式 `(BV + UV) / (Cost + Risk)` |
| 延后需求与方案点子安置 | 一等公民级的 **`Waiting Room 等候室`（#26）** 与 **`Ideas for Solutions`（#27）** | 单故事内的 `Non-goals` 与子故事候选；尚缺 PRD 级等候室与预设技术点子隔离区 |
| 需求冲突检测 | 雪卡显式 `Conflicts` 属性 + 按共享数据与相同度量标尺系统排查互斥 Fit Criteria（第 17 章） | 主要靠遇到冲突时触发 `ONE-MORE-THING` 或下游 `Cross-Artifact Semantic-Delta Matrix` 拦截 |
| 副作用与迁移风险 | 显式设有 **第 20 节（`New Problems` 新生问题）** 与 **第 22 节（`Migration` 数据/系统迁移）** | 仅在主动启用 `README_CompatDesign.md` 时覆盖 |
| 流程轻重裁剪 | 显式定义 **`兔子 / 骏马 / 大象`** 三档画像及第 9 章**阶段突围条件** | 隐式靠选择 `Issue` / `Feature` / `UserStory` 通道区分，尚缺面向 PRD 规模的显式正式度档位 |
| 可执行验证落地 | 止步于自然语言/表格级 `Fit Criteria` 与人工 `Quality Gateway` 审查 | 将验证义务编译为常驻注释测试代码、**语义证伪门禁**与**反测试剧场**硬约束 |

---

## 6. Volere 照亮的 CaTDD 现有短板（尤其针对 PRD 支持）

1. **跳过 `业务事件 -> BUC` 直接假定软件边界**：拿到一份粗糙的 PRD 草稿时，如果不强制编码智能体先跨过棕牛分界线提炼业务本质（`What-Now -> Future-What`），智能体就会顺着草稿里的旧页面或旧表结构直接生成代码（`How-Now -> Future-How`），复制历史技术债务。
2. **缺少跨故事完备性探针（`Non-Events`、`CRUD`、`保管型流程`）**：单故事内的实例映射能找出已知功能内的边界情况，却找不出**整块缺失的故事**——例如某个核心实体在故事 A 中创建、在故事 C 中查询，却全篇没有任何事件负责它的更新、过期失效或归档清理，或者某个外部回调超时未至（`Non-Event`）完全无人处理。
3. **对称价值打分容易低估“高不满意度”底线需求**：在 `(BV + UV) / (Cost + Risk)` 公式下，数据对账、权限收口、幂等恢复、保管维护等“做成了不炫酷、漏掉了要命（`Dissat = 5`）”的基础切片极易排在花哨功能后面。
4. **缺少安置草稿 PRD 中“预设技术方案”的隔离区**：真实产品经理或工程师写的 PRD 草稿里经常混杂实现建议（如*“用 Redis 队列异步削峰”*、*“表里加个状态字段”*）。没有 Volere 第 27 节式的隔离区，智能体要么把它们当成死命令写出“伪敏捷”故事，要么在提纯需求时把有价值的技术上下文彻底丢弃。
5. **缺少跨切片 Fit Criteria 冲突扫描**：同一份 PRD 中，切片 A 要求端到端响应 $\le 50\text{ms}$，切片 B 要求同一数据流每次写入同步执行跨区审计落盘，若不按共享数据与度量标尺做冲突对表，直到集成测试阶段才会爆雷。

---

## 7. CaTDD 可从本书吸收的六项具体演进（Actionable Refinements）

### 演进 1：以 Volere“需求知识模型”组织已分析的 PRD 母本
拒绝把 PRD 当成一团散文，在 CaTDD 的已分析 PRD 制品中采用高信噪比的 Volere 知识表结构：
- **PAM 项目目标表**（`Purpose 目的 | Advantage 业务收益 | Measurement 量化成功标尺`）
- **工作范围上下文与干系人表**（含相邻系统及诱发 Misuse/Security 的**负面干系人**）
- **业务事件与非事件切分表**（`事件 ID | 外部/时间/非事件 | BUC 业务本质 | 选定的 PUC 产品自动化范围`）
- **原子义务与 Fit Criterion 守恒台账**（`ID | 类型 | BUC/PUC | 描述 | 理由 | Fit Criterion | 提出人 | 满意/不满意度 | 冲突项 | 归宿`）

### 演进 2：引入“棕牛本质提纯 + 第 27 节预设方案隔离区”
在 PRD 分析流水线中，按棕牛分界线对原始 PRD 语句执行分流：
- 真正的业务本质诉求（`Future-What`）$\rightarrow$ 转化为 `youWantR` 层的 User Stories 与 `CaTDD-AC`。
- 旧流程物理细节（`How-Now`）$\rightarrow$ 向上抽象出业务本质，阻断“技术化石”流入新代码。
- 原始草稿中夹带的具体技术实现点子（过早的 `Future-How`）$\rightarrow$ 移入专门的 **`## 候选技术方案与架构线索隔离区（Volere #27 -> 供 iWhyD 参考）`**，不污染 `todoUS` 业务验收标准，但作为非强制参考线索传递给下游 `SPEC_takeArchDesign` / `SPEC_takeDetailDesign`！

### 演进 3：在冻结 PRD 依赖 DAG 前强制运行 Volere 三大完备性探针
在生成最终 Story 切片拓扑前，依次执行第 17 章的三项确定性校验：
1. **非事件（Non-Event）扫描**：对每个外部事件或带时限状态追问“若到期未发生怎么办？”。
2. **数据字典 CRUD 闭环矩阵**：核对 PRD 数据字典中每个核心实体是否覆盖 `C / R / U / D`；缺失 `C`/`R` 或悬空的 `U`/`D` 必须转化为显式 `Pink Question` 或补齐保管型切片。
3. **新生问题与迁移扫描（第 20 节与第 22 节）**：检查新功能对存量用户/已部署系统的副作用及历史数据迁移需求，必要时路由至 `README_CompatDesign.md`。

### 演进 4：用 Volere `等候室（#26 Waiting Room）`管理 Wave $2..K$ 待物化切片
将 PRD 中暂不进入第 1 波（Wave 1 / MVP）的后续波次切片及超胃口需求统一收纳进已分析 PRD 制品内的 **`PRD Waiting Room（待物化波次等候室）`**，完整保留其 `ID`、`提出人`、`理由`、`Fit Criterion`、依赖边与 `Sat/Dissat` 评分——既实现 `Zero2Repo` 要求的 **100% 条款零丢失守恒**，又彻底避免往 `todoUS/` 一次性倾倒 20 个过期 Markdown 文件。

### 演进 5：在切片优先级与台账中补充`提出人（Originator）`、`冲突项（Conflicts）`与`不满意度（Dissatisfaction）`
- 记录每条核心义务的 `Originator`（明确遇到 `ONE-MORE-THING` / `AskWhy` 时该向哪位干系人角色求证）与 `Conflicts`（共享同一数据或同一度量标尺的潜在冲突义务）。
- 在波次排序时引入**不满意度/缺失惩罚（Dissatisfaction 1–5）**校验，确保 `Dissat = 5` 的安全、合规与数据完整性底线义务不会被排在表面讨喜但缺失代价极低的点缀功能之后。

### 演进 6：内建`兔子 / 骏马 / 大象`正式度分级裁剪与突围条件
根据问题体量与风险等级动态缩放 CaTDD 的需求分析仪式感：
- **兔子级（Rabbit：单点缺陷或局部小特性）**：直接谢绝 PRD 流程，走轻快精准的 `SPEC_importIssue` / `SPEC_importFeature`。
- **骏马级（Horse：常规多故事业务模块或内部产品 PRD）**：轻量启动（`PAM` + 边界图）、事件/非事件与 CRUD 闭环检查、`Waiting Room` 分波次管控、仅物化 Wave 1 `todoUS`。
- **大象级（Elephant：安全关键、嵌入式硬件在环 HIL、强合规或跨团队大型绿地 PRD）**：全量开启 Volere 10–17 类 NFR $\times$ `HiddenLens` 六维隐含假设探测、正式冲突审计，并在首波强制路由至 `SPEC_takeArchDesign` 与专项 `README_*Design.md`。

---

## 8. 超越原书：面向 AI 智能体时代的深层洞察

### 8.1 为什么编码智能体总是写出“伪敏捷”与重复轮子？因为训练语料缺少“棕牛分界线”
大语言模型在海量代码仓与工单上预训练时，绝大多数样本都是线下 `How`（代码、表结构、组件）与线下描述的直接配对。当输入一份夹杂着现有手工流程或旧表结构（`How-Now`）的草稿 PRD 时，未经引导的智能体会忠实地用新语言把旧流程的弊病重新实现一遍。Volere 的**棕牛模型“在线上思考”**为智能体提供了精确的认知算子：**先剥离物理载体提炼业务本质（`What`），再划定自动化产品边界（`PUC`）**。

### 8.2 Volere 止步于文档交付物；CaTDD 将 Fit Criteria 编译进可执行测试源码
Volere 在传统人工研发中的最大软肋是**交接后腐化**：雪卡与 Word/Confluence 里的 27 节文档在代码演进几个月后便与真实实现脱节。CaTDD 将 Volere 的 `Description + Rationale + Fit Criterion` 直接下沉编译为永久驻留在测试代码注释中的 `US / CaTDD-AC / TP / TC` 骨架与 `RED/GREEN` 断言，使 Volere 的知识模型真正进化为永不腐烂的 **Spec-Anchored 活规范**。

### 8.3 Volere 质量门禁 $\times$ EPIC $\times$ CaTDD AST 构成零死角编码前防火墙
三套体系在同一生命周期中各司其职、严丝合缝：
- **Volere 质量门禁（第 13 章）**把关：**我们是否在正确的产品边界上解决真实的业务问题，且剔除了镀金与预设技术方案？**
- **EPIC 框架（`arXiv:2610.07534`）**把关：**Spec + Plan + Tasks 制品集合在跨文档语义传递中是否完整一致、颗粒度单一？**
- **CaTDD AST 坏味道与测试点发现门禁**把关：**所有放行的义务是否消除了词法歧义，并转化为具备防御性 TP 与合法 `RED` 证据的可执行测试？**

---

## 9. 对即将设计的“CaTDD 支持 PRD”方案的直接定型价值

将《掌握需求过程（第 3 版）》与前文 9 篇 LLM 论文合流后，CaTDD 的 PRD 支持蓝图在三个关键细节上得到了决定性升华：

1. **进一步印证命令核心名词应选 `PRD` 而非 `ProductSpec`**：Volere 明确指出文档只是**需求知识模型**的视图，且必须严守*业务需求*（线上 `What` = `youWantR`）与*解决方案构想*（第 27 节 = `iWhyD` 候选线索）的分界线。采用 `PRD`（绝不叫 `ProductSpec`）同时忠实于 `README_UbiLang_ZH.md`（`SPEC = youWantR + iWhyD + aiHowC`）与 Volere 理论根基。
2. **为 `<metaspec_root>/analyzedNews/*-PRD.md` 提供了千锤百炼的内部知识模型骨架**：无需凭空拼凑模板，直接融合 Volere 高价值微表与 LLM 实证防线：
   - `1. PAM 项目目标与正式度档位（Rabbit / Horse / Elephant）`
   - `2. 工作上下文、干系人与相邻系统（含负面干系人）`
   - `3. 领域术语表、数据字典与事件-CRUD 完备性矩阵`
   - `4. 业务事件、非事件（Non-Events）与棕牛模型 PUC 自动化边界切分`
   - `5. 原子 PRD 义务与 Fit Criterion 守恒台账（100% 条款零丢失 + 冲突检测 + Sat/Dissat）`
   - `6. NFR 与隐含假设全景扫描（Volere 10–17 类 x HiddenLens 六维假设）`
   - `7. 需求依赖 DAG：Wave 1 已物化切片 vs. 第 26 节 Waiting Room（Wave 2..K 待物化队列）`
   - `8. 第 27 节隔离区：候选技术方案构想与存量代码触点（REUSE/EXTEND/NEW -> 路由至 iWhyD）`
   - `9. 强制保留的 ## Chat History 澄清与决策轨迹`
3. **强化“少写当下用不上的细粒度文档”的准时制物化纪律**：Volere 第 9 章的迭代突围原则与第 26 节 `Waiting Room` 再次证明——先建全局业务事件与知识索引，**每次只将当前突围波次（Wave 1）展开为完整的 `todoUS/*-UserStory.md`**，其余波次留在 `Waiting Room` 按需物化，才是兼顾全局视野与敏捷速度的最优解。

---

## 10. 借鉴本书时必须规避的反模式

1. **严禁将 Volere 全部 27 节原封不动搬进 Markdown 模板**：如果要求每个 `Horse` 级项目都填写完整的 27 大节与全部子节（`10a..17b`），会立刻制造 Zaninotto 痛批的“Markdown 官僚主义灾难”。应将 27 类需求作为**后台扫描清单**，仅输出存在真实义务或阻塞性 `Pink Question` 的高密度表格。
2. **严禁强制编码智能体执行传统功能点估算（附录 C）**：在 CaTDD 中，切片大小与波次划分应依据依赖耦合度、功能域数量、场景数以及 `Sat/Dissat` + 成本/风险权衡，而非繁琐的传统 IFPUG 功能点公式。
3. **严禁让“雪卡”变成第四套重复台账**：雪卡的精华属性（`理由`、`提出人`、`Fit Criterion`、`冲突项`、`不满意度`）应内化进 PRD 守恒台账与 `SpecTodoUserStoryTemplate.md` 既有字段中，**绝不**额外生成满地散落的单条需求小文件。

---

## 11. 综合结论

| 维度 | 《掌握需求过程（第 3 版）》 | CaTDD |
| --- | --- | --- |
| 核心价值 | 发现**正确的业务问题**、划定**正确的产品边界**并定义**可测量的验收基准** | 治理从已确认意图到 `RED/GREEN` 测试与产品代码的**无漂移执行闭环** |
| 最强贡献 | 棕牛本质抽象、`事件 -> BUC -> PUC`、Fit Criteria、10 项质量门禁、非事件/CRUD 完备性、`Waiting Room` (#26) 与 `方案构想隔离区` (#27) | 常驻注释 `US/AC/TP/TC` 骨架、`TestEvidenceChain`、语义证伪门禁、`Px-SpecFlow` 生命周期 |
| 主要局限 | 止步于编码前人工文档，交接后易与代码脱节腐化 | 默认产品/SUT 边界基本已知，面对大型 PRD 时缺少业务事件、非事件与 CRUD 级全局切分工具 |
| 合流威力 | **Volere 确保 PRD 在正确的边界上提出零遗漏、可测量的真需求；CaTDD 确保编码智能体按波次将其无损编译为测试与代码证据。** |
