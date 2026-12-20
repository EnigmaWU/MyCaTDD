# Xyz 与 CaTDD 对比报告模板

使用本模板把一个来源（**Xyz**：论文、博客或书籍）与当前的 CaTDD 进行对比。它把 [refDocs 对比报告](../../refDocs/papers/)（如 [SGRM](../../refDocs/papers/2607.16680_vs_CaTDD_ZH.md) 与 [RepoMaster](../../refDocs/papers/2505.21577v3_RepoMaster_vs_CaTDD_ZH.md)）的 “VS” 结构固化下来，并加入 [learnXyzAgent](README.md) 的证据与评审规则。[English](README_Xyz_vs_CaTDD_Template.md)

## 谁、做什么、何时、何地、为什么

- **谁：** 目前由开发者手动执行 `llmAnalysis`，从 V1 起由 learnXyzAgent 运行时执行。每份报告都由 CaTDD 开发者在 `devReview` 中评审。
- **做什么：** 每个来源一份报告，包含七个编号章节和一个 Usage Example，并附一份标题结构相同的中文镜像。
- **何时：** 在 `llmAnalysis` 步骤中执行：`keyCaTDD` 已加载[基线](README_latestCaTDD.md)之后、`devReview` 之前。
- **何地：** 报告保存为来源旁的 `<id>_<Name>_vs_CaTDD.md`，例如放在 `Papers/` 中；同目录还有 `<id>_<Name>_vs_CaTDD_ZH.md` 与运行轨迹 `<id>_<Name>_trajectory.md`。
- **为什么：** 固定骨架让报告之间以及与 refDocs 之间可以比较，让漏掉的分析一目了然，也让运行时能够机械地检查结构。缺少它时，第一版 [DLA 报告](Papers/3805760.3814904_DLA_vs_CaTDD_ZH.md)只沿用了文件名，没有沿用结构。

## 怎么做

1. 复制下方的报告骨架，替换所有 `{{Placeholder}}`。把 `Xyz` 换成来源的简称。每个编号章节标题冒号前的文字保持不变。
2. 按顺序填写各章节。某章节没有发现时，保留标题并如实说明；不要删除，也不要凑内容。
3. 编写 `_ZH.md` 镜像。翻译标题与正文；与 refDocs 镜像一致，`##` 与 `###` 标题保留英文，使两份文件的标题层级与数量相同。
4. 在 [README](README.md) 的路线图或 Usage Example 中链接报告，并在运行轨迹中记录本次运行。

每份报告都遵循以下规则：

- **两侧都要引用。** 每条来源结论注明章节、页码、表格或代码清单；每条 CaTDD 结论链接到规范的 CaTDD 制品。
- **区分证据与推断。** 来源未直接陈述的结论标注为 **我们的推断**。
- **说明局限。** 记录版次或版本、获取方式、研究类型、样本规模，以及证据无法证明的内容。
- **先查再称新。** 检索以往的对比报告与当前契约，并在每项改进中写明已有的 CaTDD 对应机制。
- **给出建议与验证方式。** 每个改进标题以 `ADOPT`、`TRY`、`DEFER` 或 `REJECT` 结尾，并说明受影响的制品以及如何验证所声称的收益。
- **守住评审边界。** 在 `devReview` 记录决定之前，所有建议均为待开发者评审。报告从不修改 CaTDD 方法、[README_latestCaTDD.md](README_latestCaTDD.md)、[跟踪列表](README_followingLists.md)或 SpecFlow 状态。
- **标注推测。** 第 6 节是想法，不是发现；为每个想法给出可检验它的证据。

## Usage Example

在仓库根目录下，从骨架开始一份新报告，然后检查两份 DLA 报告是否遵循模板章节：

```sh
template=workAgents/learnXyzAgent/README_Xyz_vs_CaTDD_Template_ZH.md
skeleton() { awk '/^````markdown$/{f=1;next} /^````$/{f=0} f' "$template"; }
skeleton > /tmp/Xyz_vs_CaTDD_ZH.md && grep -c '{{' /tmp/Xyz_vs_CaTDD_ZH.md
pattern='^## ([0-9]+\. [^:]+|Usage Example)'
for report in workAgents/learnXyzAgent/Papers/3805760.3814904_DLA_vs_CaTDD{,_ZH}.md; do
  diff <(skeleton | grep -oE "$pattern") <(grep -oE "$pattern" "$report") && echo "follows template: ${report##*/}"
done
```

预期先输出待填写的行数，然后每份报告输出一行 `follows template:`。若输出 `diff`，则其中列出缺失、多余或顺序错误的章节。该检查只覆盖结构；内容由 `devReview` 判断。

## 报告骨架

````markdown
# {{SourceId}} ({{Xyz}}) 与 CaTDD 对比分析与演进路线图

**{{手动或智能体}} `llmAnalysis` · {{YYYY-MM-DD}} · 基线 `{{revision}}` · 建议：{{例如 1 TRY、1 REJECT}} · 待开发者评审**

来源：{{作者}}，*{{标题}}*，{{发表处、版次或版本、页码}}。[{{DOI 或 URL}}]({{link}}) · [运行轨迹]({{trajectory}}) · [English]({{report}}.md)

**学习议题：** {{开发者本次运行的问题，以及对可接受改动的约束。}}

---

## 1. Executive Summary & Context

{{用两三句话说明 Xyz 要回答的问题和 CaTDD 要回答的问题。}}

- **{{Xyz}} 证明了什么：** {{主要结论，注明章节或页码。}}
- **CaTDD 已具备什么：** {{当前实践，链接到规范来源。}}
- **证据局限：** {{研究类型、样本、运行次数、版本、获取方式，以及证据无法证明的内容。}}

| 证据 | 观察 | 局限 |
| --- | --- | --- |
| {{章节、页码或表格}} | {{来源展示了什么。}} | {{它不能证明什么。}} |

**发现：** {{对学习议题最具决策价值的结果；或写“无可执行发现”并说明原因。}}

---

## 2. Structural Taxonomy: {{Xyz}} vs. CaTDD

| {{Xyz}} 概念 | CaTDD 对应物 | 契合度 |
| --- | --- | --- |
| {{概念（章节）}} | {{[制品](link)，或 (none)}} | {{等价、部分（缺什么）、CaTDD 更强，或缺口}} |

**如实解读：** {{映射薄弱或缺失之处，以及其影响。不要强行匹配。}}

---

## 3. SAME Analysis: Deep Conceptual Alignments

### 3.1 {{共同原则}}

**{{Xyz}}：** {{原则，附引用。}} **CaTDD：** {{对应实践，附链接。}} **意义：** {{这一一致性证实了什么。}}

---

## 4. DIFF Analysis: Divergences & Complementarities

| 维度 | {{Xyz}} | CaTDD |
| --- | --- | --- |
| {{维度}} | {{做法。}} | {{做法。}} |

### 4.1 {{分歧}}

{{差异是什么、哪一方在何种目的下更强，以及它是缺口、互补还是有意选择。}}

---

## 5. WHAT We May Learn to Refine CaTDD (Actionable Evolution)

### Refinement 1: {{改动}} — {{ADOPT、TRY、DEFER 或 REJECT}}

- **来自 {{Xyz}} 的洞见：** {{证据，附引用。}}
- **已有的 CaTDD 对应机制：** {{最接近的现有控制或以往对比，附链接；或写“未找到”并说明检索范围。}}
- **CaTDD 行动：** {{有边界的改动及受影响的制品。}}
- **如何验证：** {{能显示收益及成本的试点或度量。}}

---

## 6. Beyond CaTDD: Emergent Ideas & Next-Generation Insights

*推测，不是来源发现或建议。*

### 6.1 {{想法}}

{{想法本身、对比为何引出它，以及可检验它的证据。}}

---

## 7. Synthesis: {{CaTDD 相对 Xyz 的定位}}

| 维度 | {{Xyz}} | CaTDD |
| --- | --- | --- |
| {{维度}} | {{概括。}} | {{概括。}} |

### Conclusion

{{提交 devReview 的内容、保持不变的内容，以及未决问题。}}

---

## Usage Example

{{在仓库根目录下可复制执行、能复现关键证据的命令。}}

```sh
{{command}}
```

{{预期输出，以及它无法证明的内容。}}
````
