# PRD 与大语言模型（LLM）对比 CaTDD 综合研究：广度与深度洞察、架构蓝图及命令命名分类学

本文综合 **2025–2026 年 9 篇前沿学术论文**与 **2 篇极具影响力的业界规范驱动开发（SDD）批判长文**（Thoughtworks 与 Marmelab），系统回答一个在敲定具体 `SPEC_*` 命令名称之前必须先想透的架构问题：**在 CaTDD（`Px-SpecFlow`）体系中，“支持 PRD”在广度（Width）与深度（Depth）上究竟意味着什么？怎样设计才能既不丢长尾业务规则，又不陷入重型瀑布与 Markdown 审查灾难？**

同目录配套分篇深度对比报告（`refDocs/papers/`）：

- [PRDBench (2510.24358v3) 与 Zero2Repo (2609.38269v3) 对比 CaTDD](2510.24358v3_PRDBench_vs_CaTDD_ZH.md)
- [SeGa (2604.23509v3)、Spec-Driven PBT (2611.15920v1) 与 AttackTrees (2610.03820v1) 对比 CaTDD](2604.23509v3_SeGa_vs_CaTDD_ZH.md)
- [Scalable Interactive Oversight (2602.04210v2)、HiddenLens (2610.29996v1) 与 SWE-Clar (2610.31854v1) 对比 CaTDD](2602.04210v2_InteractivePRD_vs_CaTDD_ZH.md)
- [FeatureLoop (2610.35488v2) 与业界 SDD 批判博文对比 CaTDD](2610.35488v2_FeatureLoop_vs_CaTDD_ZH.md)
- 基础治理理论参照：[SGRM (2607.16680) 对比 CaTDD](2607.16680_vs_CaTDD_ZH.md) 与 [EPIC (2610.07534) 对比 CaTDD](2610.07534_vs_CaTDD_ZH.md)
- 配套经典需求工程专著对比：[《掌握需求过程 / Volere（第 3 版）》对比 CaTDD](../books/Mastering-the-Requirements-Process-3e_vs_CaTDD_ZH.md)

---

## 1. 执行摘要：为什么 PRD 绝不仅仅是一个“大号 Feature”

在当前的 `Px-SpecFlow` Pre-Story 阶段，需求入口覆盖了三种窄形态：
1. `SPEC_importIssue -> SPEC_analyzeIssue`：$1 \to 1$ 缺陷修复型 Story（观测行为 vs. 预期行为）。
2. `SPEC_importFeature -> SPEC_analyzeFeature`：$1 \to 1$ 价值特性型 Story（单一功能构想）。
3. `SPEC_importUserStory`：$1 \to N$ 直接排队导入*已结构化*的 `US-*` / `AC-*` 条目（不做分析拆解）。

最直觉的想法是直接仿照 `Feature` 克隆出一对 `SPEC_importDraftPRD` / `SPEC_analyzeDraftPRD`，把一份草稿 PRD 一次性拆成 $N$ 个 `todoUS/*-UserStory.md`。**然而，9 篇学术论文与 2 篇业界一线实践报告共同证明：这种“$1\text{ 份 PRD} \to \text{事前一次性倾倒 } N\text{ 个 }\texttt{todoUS}$”的简单克隆方案会在五个维度上系统性失效：**

| 实证失效模式 | 学术与一线工程证据 | 简单克隆方案的后果 |
| --- | --- | --- |
| **1. 长尾规则蒸发（“90–99% 惜败定律”）** | **Zero2Repo (`2609.38269v3`)**：78.5% 的失败提交通过了 $\ge 90\%$ 测试；顶尖智能体 67%–100% 的失败源于漏掉 PRD 中单条低频规则。 | 把散文 PRD 概括改写为 User Story 时，低频边界、豁免条件与精确错误区分会被静默摘要抹平。 |
| **2. 原始长 PRD 与全量上下文污染** | **SeGa (`2604.23509v3`, ISSTA 2026)**：工业级 PRD 达 1.3 万–11.5 万 tokens；直接喂原始 PRD 使 F1 从 0.75 暴跌至 0.32，不过滤不相关功能则精确率崩盘。 | 下游执行必须消费归一化后的**功能条目与语义不变量索引**，绝不能把 10 万 token 原始 PRD 全量灌给编码会话。 |
| **3. 开放式提问疲劳与未声明 NFR 漏检** | **Scalable Oversight (`2602.04210v2`)**：普通开放式多轮对话反而降低对齐率 (`0.464 -> 0.359`)；**HiddenLens (`2610.29996v1`)**：每条需求平均隐藏 2.71 个未写出的 NFR 假设 $W(R) \setminus E(R)$。 | 扁平开放式 `BRAINSTORM` 既让开发者疲劳，又漏掉文本表面未提及的 6 大 NFR 隐含假设。 |
| **4. 事前“Markdown 泛滥灾难”与存量失明** | **FeatureLoop (`2610.35488v2`)**：一次性全量输入仅 40.3% 通过，而按 DAG 分波次推进达 64.1%；**Böckeler & Zaninotto**：事前生成 8–20 个规范文件造成瀑布式审查过载与重复造轮子。 | 事前一次性往 `todoUS/` 倾倒 20 个详尽 Markdown 文件根本没人审得完，且第 1 波代码一落地后面 15 个文件立刻过期。 |
| **5. 项目中期 PRD 版本演进与共享状态撕裂** | **FeatureLoop (`2610.35488v2`)**：85/147 个需求组属于演进期新增信息；32.4% 高难死因是共享状态冲突；75.3% 失败实现仅测了内部 helper。 | 只面向一次性“Draft PRD”的静态导入无法处理 `PRD v1 -> v2` 增量变更，也无法防御跨切片状态撕裂与伪验证。 |

---

## 2. 将 PRD 精准定位于 CaTDD 核心公式（`SPEC = youWantR + iWhyD + aiHowC`）

在 [README_UbiLang_ZH.md](../../README_UbiLang_ZH.md) 中，CaTDD 的根基公式为：

```text
SPEC = youWantR + iWhyD + aiHowC
```

一份 **PRD** 在这个公式中究竟处于什么位置？

- **PRD 绝不等于 `SPEC`**：如果把命令或概念命名为 `ProductSpec`，就会混淆 CaTDD 最核心的统一语言边界——PRD 里既没有经验证的架构权衡理由（`iWhyD`），也没有常驻注释可执行验证与实现代码（`aiHowC`）。
- **PRD 是“宏观 `youWantR` 需求母体 + 候选 `iWhyD` 架构驱动源”**：
  1. **宏观 `youWantR` 义务集合**：业务目标、用户角色、功能特性树、跨 Story 产品工作流与生命周期不变量（`Spec-Driven PBT`）、业务计算规则以及低频边界/异常条款（`Zero2Repo`）。
  2. **候选 `iWhyD` 架构驱动因素（负责显化并路由，而非塞进 `todoUS` 内硬解）**：面向 `README_UbiLang.md` 的新增领域术语候选、面向 `README_UsageDesign.md` 的公开 CLI/API/UI 契约义务（响应 `PRDBench` / `Zero2Repo` 固定接口铁律）、面向 `README_ArchDesign.md` / `README_StateDesign.md` 的跨切片共享状态热点（`FeatureLoop`），以及面向 `README_Security/Perf/Error/Resource/CompatDesign.md` 的六维隐含 NFR 与跨信任域误用候选（`HiddenLens` + `AttackTrees`）。
  3. **跨波次持久活跃的 `metaspec` 控制母本**：单点 `Issue` 或 `Feature` 一旦产出一个 `todoUS` 并移入 `analyzedNews/` 后就基本成为静态历史归档；而一份经分析的 PRD 是横跨 **Wave $1..K$ 多波次物化**与 **`PRD v1 -> v2` 版本演进**的活跃父级依赖图（Requirement Dependency DAG）！

---

## 3. 广度轴（WIDTH）：真实工程中的五类 PRD 入口与全生命周期场景

成熟的“CaTDD 支持 PRD”设计必须完整覆盖 PRD 在真实研发全周期中的 **5 种广度场景（W1–W5）**：

| 场景编号 | 起始输入形态 | 真实研发触发时机 | CaTDD 应当执行的精确行为 |
| --- | --- | --- | --- |
| **W1：产品种子 / 粗略简报** | 一段话构想、立项简报或甲方粗略委托（`SWE-Clar`、`2602.04210`） | 绿地新项目启动或大型新子系统构思，手里尚无成形文档 | 先做规模分级：若仅涉单一小特性，直接改走 `SPEC_importFeature`；若属多模块产品级范围，导入简报并通过 5 模块递归决策树 `BRAINSTORM` 低负担收敛核心边界。 |
| **W2：多模态草稿或基线 PRD** | 5K–100K tokens 的 `.md`、转换后的 `.pdf`/`.docx`，含表格、流程图与 `TBD`（`SeGa`、`PRDBench`） | 产品经理、客户或架构师交付完整或半成品多特性 PRD | 支持子智能体无损导入（`import_mode: auto`）、表格/流程图语义归一化、100% 条款与全局不变量守恒提取、依赖 DAG 构建，且**默认仅物化第 1 波（Wave 1）** `todoUS`。 |
| **W3：后续波次准时制物化** | `analyzedNews/` 中已建好 DAG、尚有 Wave $2..K$ 待物化节点的 PRD（`FeatureLoop`） | 第 1 波（Walking Skeleton）Story 已在 `doneUS/` 闭环合入，准备启动第 2 波 | 重新读取第 1 波落地后的真实存量上下文（`projectContext.md` 与已更新的 `README*`），准时制（Just-in-Time）物化第 2 波 `todoUS/*-UserStory.md`，彻底杜绝过期规范。 |
| **W4：演进式 PRD 版本修订 (`v1 -> v2`)** | 产品迭代期新增、修改或砍掉部分需求的修订版 PRD（`FeatureLoop`、`DRILS`） | 开发中途需求变更或二期 PRD 升级 | 将 `PRD v2` 与 `PRD v1` 的条款台账及 DAG 做增量比对（`UNCHANGED`、`ADDED`、`MODIFIED`、`RETIRED`），严格保护 `doneUS`/`doingUS`/`todoUS` 中既有的 `StoryIdAlias`，仅生成增量 Story 或对受影响的未完结 Story 发出修订信号。 |
| **W5：已结构化的 US/AC 清单** | 已具备明确 `US-*` / `AC-*` 结构的文档或模块 `README_UserStory.md` | 已有规范化需求资产 | 边界防呆拦截：不重复跑 PRD 分解流水线，直接路由至 `SPEC_importUserStory`。 |

---

## 4. 深度轴（DEPTH）：融合学术实证与反瀑布教训的七层分析内核

为逐一攻克 9 篇论文与 2 篇业界批判揭示的全部失效模式，CaTDD 的 PRD 分析内核需要采用**“文档级宏观提取（Phase A）$\to$ 波次级准时物化（Phase B）”双层深度架构**：

```mermaid
flowchart TB
    Raw["原始 PRD / 产品简报 (.md, PDF->MD, DOCX->MD)"] --> Intake["Step 0: 无损导入与规模分级防呆"]
    Intake --> Pending[".catdd/metaspec/pendingNews/*-PRD.md"]

    subgraph Macro["Phase A: 文档级宏观分析（持久化于 analyzedNews/*-PRD.md）"]
        Tree["A1. 五模块递归决策树 BRAINSTORM 选项引导 (2602.04210 + SWE-Clar)"]
        Clause["A2. 原子级 PRD 条款与长尾规则守恒台账 — 100% 归宿守恒 (Zero2Repo)"]
        SemKB["A3. 功能条目知识库与跨 Story 全局工作流不变量 (SeGa + Spec-Driven PBT)"]
        Hidden["A4. 表面坏味道 E(R) + 六维隐含假设 W(R)\\E(R) + 信任域误用候选 (HiddenLens + 2610.03820)"]
        Brown["A5. 存量资产表面映射 REUSE / EXTEND / NEW + 共享状态热点识别 (Böckeler + FeatureLoop)"]
        DAG["A6. 需求组依赖 DAG (Q1 ⊂ Q2 ⊂ ... ⊂ QK) 与反“伪敏捷”过滤"]
        Tree --> Clause --> SemKB --> Hidden --> Brown --> DAG
    end

    Pending --> Tree
    DAG --> Analyzed[".catdd/metaspec/analyzedNews/*-PRD.md（条款台账 + 依赖 DAG + Chat History）"]

    subgraph Micro["Phase B: 分波次受控物化（默认仅物化 Wave 1 / MVP 最小闭环）"]
        Wave1["仅物化当前波次切片 -> todoUS/*-UserStory.md"]
        Defer["将 Wave 2..K 保留为轻量化待物化 DAG 节点（根除 Markdown 泛滥）"]
        EntryGate["在完成条件中强制声明公开入口级 SysTesting/UserTesting（根除 75.3% 伪验证）"]
        Ledger["在 README_UserStories.md 注册当前波次 US + StoryIdAlias + 依赖边"]
        Wave1 --> EntryGate --> Ledger
    end

    DAG --> Wave1
    DAG --> Defer
    Defer -. "待前序波次在 doneUS/ 闭环后按需触发" .-> Wave1
```

### 七大深度防线速览

1. **按规模分级与反官僚主义门禁**（*Böckeler*）：若输入仅涉及 $\le 1$ 个功能域且预期 $\le 5$ 个场景，立即终止重型 PRD 流程并建议转用 `SPEC_analyzeFeature` 或 `SPEC_analyzeIssue`。
2. **五模块递归决策树 `BRAINSTORM`**（*Scalable Interactive Oversight* `2602.04210` + *SWE-Clar* `2610.31854`）：围绕*业务目标/角色*、*核心能力/边界*、*规则/数据字典*、*六维 NFR 假设*、*波次切分拓扑*，每次提供 3–5 个排序封闭选项（外加 `沿用 projectContext 默认值 [DontCare]` 与 `挂起为阻塞问题 [DontKnow]`），在 `## Chat History` 中持久化偏好传播轨迹。
3. **100% PRD 条款与长尾规则守恒台账**（*Zero2Repo* `2609.38269`）：为 PRD 中每条显式业务/数据/异常规则编号（`PRD-CL-01..M`），强制校验每条条款均落入 `MATERIALIZED(US-...)`、`PLANNED(WAVE-k)`、`ARCH_DRIVER(README_...)` 或 `EXCLUDED(已批准)` 四种显式归宿之一，零静默丢失。
4. **功能条目知识库与跨 Story 语义不变量**（*SeGa* `2604.23509` + *Spec-Driven PBT* `2611.15920`）：在检视代码前提炼跨切片产品工作流与状态不变量，且每个物化切片仅挂载与其直接相关的功能条目与不变量引用，防止下游编码智能体被无关章节干扰。
5. **双重探针：表面坏味道 $E(R)$ + 六维隐含假设 $W(R) \setminus E(R)$ + 信任域误用/故障候选**（*HiddenLens* `2610.29996` + *AttackTrees* `2610.03820`）：主动探测性能、安全、可扩展性、易用性、可靠性、领域合规六类未写出假设，并与 `projectContext.md` 团队惯例对表，标注下游必需的 `README_*Design.md` 设计表面。
6. **存量代码 `REUSE / EXTEND / NEW` 映射与共享状态热点标记**（*Böckeler* + *FeatureLoop* `2610.35488`）：排查存量模块表面防止重复造类；识别跨切片共享状态热点（占高难失败的 32.4%），强制第 1 波进入 `SPEC_takeArchDesign` / `README_StateDesign.md` 统一状态契约。
7. **波次准时制物化 + 公开入口验证硬约束**（*FeatureLoop* + *Zaninotto*）：
   - 拦截纯底层建表/DTO 等“伪敏捷”假 Story，严禁在需求制品中混写实现代码。
   - 默认 `wave_scope = wave_1`（仅生成 1–4 个 Walking Skeleton / MVP 故事），其余保留在 DAG 待物化队列中。
   - 强制所有面向用户/外部调用方的切片在 `## Story Completion Conditions (EPIC E3.4)` 中声明公开入口级 `SysTesting` / `UserTesting` 验收义务，彻底堵死 75.3%“只测内部 helper 却没接通真实入口”的漏洞。

---

## 5. 基于统一语言的命令拓扑与命名分类学（Naming & Command Topology）

在对广度（W1–W5）与深度（七大防线）建立完整认知后，回看最初的直觉命名 `SPEC_importDraftPRD` / `SPEC_analyzeDraftPRD`，就能清晰看出命名上值得推敲的三个关键点：

### 5.1 来自 CaTDD 统一语言的三条命名洞察

1. **从命令名中去掉 `Draft`，将成熟度（`prd_maturity`）下沉为输入参数**：
   - `Px-SpecFlow` 所有既有命令的名词均代表**核心领域制品类别**（`Issue`、`Feature`、`UserStory`、`ArchDesign`、`DetailDesign`），从不把临时草稿状态写死在命令名里（例如我们叫 `SPEC_importIssue`，而不叫 `SPEC_importDraftIssue`）。
   - 如果叫 `...DraftPRD`，面对场景 **W1**（一句话构想简报）、**W2**（已正式评审的基线 PRD v1.0）与 **W4**（二期修订版 PRD v2.0）时都会名实不符。用输入字段 `prd_maturity: seed | draft | baseline | revision` 表达文档成熟度，命令本身保持纯净的制品类名，即可一套命令优雅通吃 W1–W4。
2. **优先选用 `PRD`，避免 `ProductSpec` 与 `ProductRequireDocument`**：
   - **避免 `ProductSpec`**：在 [README_UbiLang_ZH.md](../../README_UbiLang_ZH.md) 中，`SPEC` 是拥有严格数学定义的顶层保留词（`SPEC = youWantR + iWhyD + aiHowC`）。把纯需求侧输入叫成 `ProductSpec` 会违反 `EPIC I2.1` 术语唯一性原则，混淆 `R` 与完整 `SPEC`。
   - **避免 `ProductRequireDocument`**：英文语法上 `Require` 缺了名词后缀 `-ments`，总长超过 35 个字符，且与短名配对时不对称。
   - **为什么 `PRD` 最优**：`PRD`（Product Requirements Document）在产研界与学术界（`PRDBench`、`MetaGPT`）零歧义，大小写风格与仓库现有的 `SPEC_patchOriginalCaTDD` 中保留专有缩略词大写的惯例完全一致（即 `SPEC_importPRD`、`SPEC_analyzePRD`；生成的 Codex 技能适配器自动映射为简洁的 `spec-import-prd`、`spec-analyze-prd`），且精准锚定在 `youWantR` 一侧。
3. **明确“后续波次物化（W3）”与“版本增量演进（W4）”的命令承载方式（双命令 vs. 三命令拓扑）**：

### 5.2 候选命令拓扑与命名对照矩阵

| 架构方案 | 命令集合 | 如何覆盖 W1–W4 全场景 | 核心优势 | 潜在代价 |
| --- | --- | --- | --- | --- |
| **方案 1（推荐）：对称双命令 + 波次/增量动作模式** | `SPEC_importPRD` + `SPEC_analyzePRD` | • `SPEC_importPRD`：无损导入 W1/W2/W4 多模态或文本 PRD 至 `pendingNews/*-PRD.md`（长文档 `auto` 自动委派子智能体）。 • `SPEC_analyzePRD`：支持三种显式 `prd_operation`：`decompose`（首次宏观分析 + 建 DAG + 物化 Wave 1 `todoUS`）、`next_wave`（W3：从 `analyzedNews/*-PRD.md` 准时物化下一波 `todoUS`）、`reconcile_delta`（W4：比对 `PRD v1 -> v2` 增量并保护既有 `StoryIdAlias`）。 | 与现有的 `SPEC_importIssue`/`SPEC_analyzeIssue`、`SPEC_importFeature`/`SPEC_analyzeFeature` **保持 100% 形态对称**；命令表面最精简，心智负担最低。 | `SPEC_analyzePRD` 内部承载首次拆解、后续波次物化、增量修订三种子操作，需在契约中把三种入口分支写得清晰分明。 |
| **方案 2：显式三命令多波次生命周期** | `SPEC_importPRD` + `SPEC_analyzePRD` + `SPEC_slicePRD`（或 `SPEC_materializePRDWave`） | • `SPEC_importPRD`：原始导入至 `pendingNews/*-PRD.md`。 • `SPEC_analyzePRD`：仅负责宏观澄清、条款/不变量/隐含假设提取、依赖 DAG 构建及 `v1 -> v2` 增量修订，产出/更新 `analyzedNews/*-PRD.md`。 • `SPEC_slicePRD`：专门负责从已分析的 PRD DAG 中按波次物化 `todoUS/*-UserStory.md`。 | 严格遵循单一职责：将**文档级宏观分析/演进**与**波次级 Story 物化切片**拆成两个正交命令，职责极其纯粹。 | Pre-Story 阶段多增加第 3 个命令，首次产出一个可打开的 Wave 1 `todoUS` 需要多走一步命令（除非 `analyzePRD` 允许顺带产出首波）。 |
| **方案 3：全拼名词变体** | `SPEC_importProductRequirements` + `SPEC_analyzeProductRequirements` | 机制与方案 1 完全相同，将缩略词 `PRD` 展开为 `ProductRequirements`，天然涵盖 PRD、BRD、SRS、RFP 等各类产品需求文档。 | 字面上直接涵盖商业需求文档（BRD）与软件需求规格书（SRS）。 | 斜杠命令偏长（`/SPEC_analyzeProductRequirements`），不如 `/SPEC_analyzePRD` 干脆利落。 |

---

## 6. 已锁定的开发者拍板决策（`2026-11-18`）

上述架构决策已全部与开发者确认对齐，并作为正式用户故事 `US-specDeveloper-supportProductRequirementsInSpecFlow`（`US-261118.221254`）注册入库至 [README_UserStories.md](../../README_UserStories.md) 与 [.catdd/spec/todoUS/20261118-prd-specflow-support-UserStory.md](../../.catdd/spec/todoUS/20261118-prd-specflow-support-UserStory.md)：

1. **常驻宏观 `youWantR` 表面（`SPEC = youWantR + iWhyD + aiHowC`）**：由于 `.catdd/metaspec` 是记录研发进度的 `metaspec`，常驻演进的宏观产品需求模型承载于项目根目录 **`README_ProductRequirements.md`**（由 `slashCommands/templates/README_ProductRequirementsTemplate.md` 初始化，在采用 PRD 流程的项目中作为必需表面，并由 [README_UserStories.md](../../README_UserStories.md) 中的切片级故事支撑与落地）；每次导入的原始快照与 `## Chat History` 则归档于 `<metaspec_root>/analyzedNews/*-ProductRequire.md`。
2. **标准对称双命令命名**：**`SPEC_importProductRequire`** + **`SPEC_analyzeProductRequire`**（与 `SPEC_takeArchDesign` / `SPEC_takeDetailDesign` 保持一致的精炼动词+宾语词干风格）。
3. **全生命周期三大子操作**：`SPEC_analyzeProductRequire` 完整覆盖 **`decompose`**（首次构建 `README_ProductRequirements.md` + 物化 Wave 1 `todoUS` + 将 Wave `2..K` 存入 `Waiting Room`）、**`next_wave`**（结合最新存量代码上下文从 `Waiting Room` 准时物化后续波次）与 **`reconcile_delta`**（处理 `PRD v1 -> v2` 增量修订且严格保护既有的 `StoryIdAlias` / `CreatedAt` 身份映射）。
