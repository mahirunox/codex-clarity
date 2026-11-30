# Codex Defensive-Language Diagnostic Manual

Use this manual to diagnose systematic defensive prose failures in **Codex-generated research outputs** (both English and Chinese) and reconstruct clear graduate/PhD-level academic writing with **100% Conclusion Invariance**.

---

## 1. The Golden Dichotomy Matrix: True Scientific Boundaries vs. Pseudo-Defensive Noise

Before rewriting any cautious qualifier, negation, or disclaimer, classify it using this matrix:

| Dimension | Pseudo-Defensive Noise *(Cut / Rewrite / Sink to Ledger)* | True Scientific Boundary *(Keep Intact, Relocate Cleanly)* |
| :--- | :--- | :--- |
| **Origin** | Leaked anti-hallucination system prompts, permission self-protection, workflow audit logs pasted into prose | Mathematical theorem hypotheses, counterexamples, experimental scope limits, statistical/metric distinctions |
| **Does removing it change scientific truth value?** | **No** — deleting or moving it to a Verification Ledger leaves every scientific proposition unchanged | **Yes** — removing it causes overclaiming, metric confusion, or mathematical error |
| **Typical English Examples** | *"This ordering is only a tentative suggestion and has not been formally approved."*<br>*"We do not extrapolate this to claim all methods in this class fail."*<br>*"Although the study does not establish that it is the cheapest or fastest choice for every application..."*<br>*"Re-aggregated metrics and verified SHA-256 hashes without re-running training."* | *"Under an $\ell_\infty$ objective, the set utility fails submodularity even when feature columns are orthogonal (proven by a 2D counterexample)."*<br>*"Cross-domain evaluation covers only two out-of-distribution datasets; on the noisy-shift split, all 5 seeds regress by 1.8–2.4 pts."*<br>*"Lower training MSE does not guarantee improved held-out calibration."* |
| **Typical Chinese Examples** | “该推进顺序仅属本轮建议，尚未记作正式确认或已启动任务。”<br>“不外推成某类方法普遍无效。”<br>“本次仅重汇总并核对文件哈希，未重新运行求解器。”<br>“此说明不代表用户仍未阅读原论文。” | “在 $\ell_\infty$ 目标下，即使候选特征列彼此正交，集合增益函数仍不满足次模性（已有二维反例）。”<br>“当前仅验证了单传感器的跨日漂移，且高湿工况下全部重复样本均出现预测退步。”<br>“训练集平方误差下降并不保证留出集泛化误差同步降低。” |
| **Treatment** | **Delete** pure compliance boilerplate; **sink** operational audit records to the end **Verification Ledger** | **Preserve verbatim in logical strength**, consolidated in a dedicated **Validity Conditions & Boundaries** block |

---

## 2. Six Codex Defensive Failure Modes & Repair Playbook

### Mode 1: Meta-Disclaimer Leakage (防幻觉免责模板泄漏)
- **Symptoms**: Internal alignment or collaboration guardrails leak verbatim into body paragraphs and repeat across multiple sections (*"not yet approved"*, *"do not treat assistant suggestions as finalized decisions"*, “仅属助手建议未获确认”, “不能替代人工核验”).
- **Damage**: Forces the reader to constantly context-switch between scientific reasoning and AI self-protection.
- **Repair**:
  - Replace repeated compliance boilerplate with **one precise attribution label** (*"Candidate next step (pending decision)"* / “候选推进路线（待确认）”).
  - Strip reviewer-defensive disclaimers out of presentation scripts and executive summaries completely.

### Mode 2: Buried Lede & Audit Clutter (结论倒置与工程底账前置)
- **Symptoms**: Opening paragraphs spend 5–10 lines on timestamps, version mappings, unexecuted scope, warm-up iterations, `1e-13` floating-point residuals, or script flags before stating what the experiment or proof actually found.
- **Damage**: A researcher reads half a page and still does not know whether the hypothesis held or broke.
- **Repair**:
  - **Invert the structure**: Lead with the core scientific conclusion and key quantitative/theoretical evidence.
  - **Separate the ledger**: Move hashes, rerun confirmation, tolerance settings, and file mappings to the end **Verification Ledger**.

### Mode 3: Double-Negation & Self-Sabotage (多重否定与自我拆台)
- **Symptoms**: Heavy reliance on *"cannot be treated as..."*, *"this does not negate X, only Y"*, *"neither proves A nor proves B"*, “不能把……当作……”, “这不否定……只否定……”, “不自动蕴含……”. Often frames genuine intermediate breakthroughs (e.g., establishing a clean baseline or isolating a tight counterexample) as failures.
- **Damage**: High parsing friction; buries positive research progress under negative rhetorical framing.
- **Repair**:
  - Convert *"cannot treat A as B"* into a **positive contrast**: **"What is established: A. What remains open: B (requiring condition C)."** / **“已确立的是 A；仍待确立的是 B（两者相差条件 C）。”**
  - State strict negations in direct affirmative syntax: instead of *"bound degeneration does not mean the problem lacks structure nor that greedy fails"*, write *"the vacuous bound reflects looseness in the current sufficient condition rather than failure of the greedy heuristic."*

### Mode 4: Unanchored Nominalization (无直觉锚点的抽象名词堆叠)
- **Symptoms**: Long chains of compressed noun phrases (*"box-constrained residual conditional optimal value operator under coupled capacity bounds"*, “带独立含零盒约束的受界剩余问题条件最优值函数”) introduced without explaining the structural mechanism.
- **Damage**: Even domain specialists have to re-read prior sections to reconstruct what mathematical or physical tension the object models.
- **Repair**:
  - **Keep every exact term and symbol**, but insert **1 concise sentence of structural intuition** right before the definition or formula.
  - *Example*: Before writing a bounded residual projection formula, anchor the tension—*"When already-selected variables hit their box upper bounds, projecting purely onto the orthogonal complement discards residual capacity: a new variable aligned with a saturated direction can still reduce the remaining error."*

### Mode 5: Inline Caveat Interruption (局部边界打断全局主线)
- **Symptoms**: Almost every main claim is interrupted mid-sentence by parenthetical qualifiers, scope clauses, and version tags, shattering the overarching argument (*Question → Evidence → Conclusion → Next Step*).
- **Damage**: Prevents building a coherent mental model of the research trajectory.
- **Repair**:
  - Keep only the **minimal truth-critical condition** inline (e.g., *"under linear additivity and box constraints"*).
  - Gather secondary coverage limits, dataset caveats, and alternative settings into a structured **Validity Conditions & Boundaries** list immediately following the main narrative.

### Mode 6: Register Mismatch & Translationese (语域错位与机械翻译腔)
- **Symptoms**: Oral presentation scripts written like legal contracts or peer-review rebuttals; dense passive constructions; awkward phrasing or literal Chinese-to-English calques (*"for suitable parts and materials"* repeated on every slide, *"unilluminated regions should remain liquid"*, *"electrical paths become easier to use"*).
- **Damage**: Unnatural to speak aloud; distracts listeners and signals defensiveness rather than scholarly authority.
- **Repair**:
  - Match the exact target register:
    - **Research Memo**: high density, structured, crisp declarative prose;
    - **Paper / Technical Report**: restrained, idiomatic academic phrasing;
    - **Oral Talk / Lab Meeting**: active voice, smooth verbal transitions, aligned with slide visual flow (limitations belong on the Limitations slide, not inside the Motivation or Contribution slide).

---

## 3. Generalized Before / After Micro-Pairs (EN & ZH)

### Pair 1: Experiment Evaluation Memo (English — Modes 1, 2 & 3)

**Raw Codex Output**:
> Based on the re-aggregated logs (SHA-256 verified, 3 warm-up runs excluded, numerical drift < 1e-12, no new training jobs launched), we reviewed the sparse-attention ablation. Current status: baseline parity, throughput measurement, and memory profiling have initial evidence; long-context stability above 32k tokens and multi-node scaling are not yet established. This does not negate the 8k–16k speedup, nor does it imply the method will necessarily fail at 64k, though it cannot be treated as production-ready. The assistant suggests profiling KV-cache eviction sensitivity next; this ordering is only a suggestion and has not been formally approved.

**Clarified Reconstruction (100% Conclusion-Invariant)**:
> **Core Finding**: Sparse attention matches baseline accuracy on 8k–16k contexts while delivering verified throughput and memory gains. However, behavior beyond 32k tokens and multi-node scaling remain untested.
>
> **Validity Conditions & Boundaries**:
> - Verified gains apply strictly to single-node 8k–16k regimes; extrapolating to 64k+ or production deployment is premature (neither failure nor success beyond 32k has been established).
>
> **Candidate Next Step (Pending Decision)**: Profile KV-cache eviction sensitivity above 32k tokens before investing in multi-node scaling.
>
> *(Operational verification details—SHA-256 check, 3 excluded warm-up runs, `<1e-12` log drift, no re-training—moved to Verification Ledger.)*

---

### Pair 2: Theoretical Bound Degeneration (Chinese — Modes 3 & 5)

**Codex 原文**：
> 结论：在 $\ell_\infty$ 最大误差目标下，现成的弱次模保证给出的是退化空界——而且“理论界退化”与“贪心启发式实际表现良好”同时成立。限定：$\gamma$ 是受限枚举下的上界；数值结果仅覆盖所测小规模随机合成矩阵，不外推到真实工程矩阵。最后一条是充分条件。界退化不表示问题没有结构，也不表示贪心必然失败。

**清晰化重构（结论与边界 100% 等价）**：
> **核心发现**：在 $\ell_\infty$（最大误差）目标下，现有弱次模理论只能给出退化空界，无法为贪心算法提供有效下界保证；但同一批小规模对照实验中，精确贪心仍能逼近最优值。
> - **理论与数值依据**：现有分段线性损失下的强凸/弱次模路线推得下界退化为 $0$；在所测小规模随机合成实例上，受限枚举测得的次模比上界趋近于 $0$，而贪心实测误差很小。
> - **研究含义**：不能再直接套用经典 $1 - 1/e$ 弱次模定理为 $\ell_\infty$ 贪心背书。界退化说明的是**该充分条件过松**，而非贪心失效或问题毫无结构；后续需要构造更贴合该问题族的新结构量。
> - **适用边界**：上述数值诊断仅基于小规模随机合成矩阵与受限枚举，尚未在真实工程响应矩阵上检验。

---

### Pair 3: Conference Presentation Script (English — Modes 1 & 6)

**Raw Codex Output**:
> This sensor architecture offers high sensitivity and mechanical conformability in this particular design, although the study does not establish that it is the cheapest or fastest choice for every application.

**Clarified Reconstruction (Spoken Academic Register)**:
> This architecture combines high sensitivity with strong mechanical conformability on curved surfaces—making it well suited for wearable motion and physiological monitoring.
> *(Note: If cost or manufacturing throughput limits are documented in the source paper, place them explicitly on the **Limitations** slide rather than undercutting the **Key Advantages** slide.)*
