# Conclusion-Invariance Audit Rubric & Red-Team Cases

Clarity without fidelity is scientific distortion. Before finalizing any high-stakes audit, derivation summary, or manuscript/talk revision, run the output through this **5-Gate Invariance Rubric** and verify it against the **6 Red-Team "When NOT to Cut" Cases**.

---

## 1. The 5-Gate Conclusion-Invariance Rubric

Every output must pass all five gates. If any gate fails, revise before delivering.

| Gate | Pass Criterion | Common Failure Mode to Catch |
| :--- | :--- | :--- |
| **Gate 1: Proposition & Quantifier Equivalence** | Logical direction (`⇒` vs. `⇔`), quantifier scope (`∃` vs. `∀`), and epistemic status (proven / observed / proposed) match the source exactly. | Upgrading a sufficient condition to necessary; dropping *"on synthetic small-scale instances"*; turning *"no significant gain"* into *"no effect"* or *"fails"*. |
| **Gate 2: Boundary & Counterexample Completeness** | Every real assumption, constraint regime, failure slice, and negative result in the source remains explicitly stated. | Deleting a negative OOD split or counterexample because it "disrupted the flow" of the summary. |
| **Gate 3: Numeric & Notational Fidelity** | All metrics, sample counts, error bars, norms ($\ell_2$ vs. $\ell_\infty$), and inequality directions match the source and spot-checked raw artifacts. | Rounding away meaningful margins, dropping seed counts, or swapping $\le$ / $<$ / $\approx$ casually. |
| **Gate 4: Evidence Attribution Integrity** | Clear distinction between prior-work claims, verified local runs, theoretical deductions, and unexecuted candidate ideas. | Merging a proposed next experiment into the list of completed findings, or citing a literature claim as a locally reproduced result. |
| **Gate 5: Genuine Denoising Without Dumb-Down** | Compliance boilerplate and audit clutter are removed or sunk; graduate/PhD precision is preserved; readability measurably improves. | Keeping half the meta-disclaimers out of caution (under-editing), OR replacing exact definitions with vague pop-science metaphors (over-simplifying). |

---

## 2. Red-Team Stress Cases: When NOT to Cut

A naive "make this clearer and more confident" prompt fails every test below. Use these six pairs to calibrate the boundary between **pseudo-defense** and **real science**.

### Case 1: Sufficient Condition vs. Equivalence
- **Raw Codex**: *"Because the bound relies on a sufficient condition (strong convexity of the smooth surrogate), its degeneration to zero does not prove that greedy fails or that the problem lacks usable structure."*
- **Naive LLM Distortion (FAIL)**: *"The bound degenerates to zero, showing the greedy algorithm lacks theoretical guarantees and may be unreliable."* *(Distorts looseness of a sufficient condition into unreliability of the algorithm.)*
- **Codex Clarity (PASS)**: *"The zero bound reflects looseness in the current strong-convexity sufficient condition—not failure of the greedy heuristic or absence of problem structure."*

### Case 2: Non-Significant Difference vs. Proof of Equivalence / Failure
- **Raw Codex**: *"Across the 3 tested random seeds, Variant B did not demonstrate a statistically significant accuracy gain over Baseline A (+0.2% ± 0.5%); this should not be extrapolated to claim Variant B provides zero benefit across all scales."*
- **Naive LLM Distortion (FAIL)**: *"Variant B fails to improve over Baseline A."* *(Converts an underpowered null observation into a definitive negative claim.)*
- **Codex Clarity (PASS)**: *"Across 3 seeds, Variant B shows no statistically significant gain over Baseline A (+0.2% ± 0.5%); whether an advantage emerges at larger scale remains untested."*

### Case 3: Finite Counterexample vs. Universal Breakdown
- **Raw Codex**: *"A 2D counterexample with orthogonal columns violates submodularity under the $\ell_\infty$ objective; note that this refutes universal submodularity but does not imply every practical instance violates marginal diminishing returns."*
- **Naive LLM Distortion (FAIL)**: *"Under the $\ell_\infty$ objective, orthogonal features destroy diminishing returns across instances."* *(Over-generalizes a counterexample to universal failure.)*
- **Codex Clarity (PASS)**: *"A 2D orthogonal-column counterexample rules out universal submodularity under the $\ell_\infty$ objective, even though individual practical instances may still behave benignly."*

### Case 4: Training Fit vs. Held-Out Generalization
- **Raw Codex**: *"Adding the regularization penalty reduced in-sample residual error by 14%, though held-out cross-day RMSE worsened on 2 of 4 operating regimes; therefore training-loss reduction cannot be treated as generalization improvement."*
- **Naive LLM Distortion (FAIL)**: *"The regularizer cuts residual error by 14%, with minor cross-day variance."* *(Hides a genuine negative generalization result.)*
- **Codex Clarity (PASS)**: *"The regularizer cuts training residual error by 14%, but degrades held-out cross-day RMSE on 2 of 4 operating regimes—confirming that training fit does not translate to cross-day generalization here."*

### Case 5: Single-Regime Regression Hidden Inside Overall Average
- **Raw Codex**: *"Macro-average F1 rose from 0.81 to 0.84 (+0.03), with the caveat that on the low-SNR regime (Regime C) every repeated trial regressed by 0.04–0.06; hashes were verified and no checkpoints were re-trained."*
- **Naive LLM Distortion (FAIL)**: *"Our method lifts macro-average F1 from 0.81 to 0.84."* *(Strips a real failure mode along with the hash boilerplate.)*
- **Codex Clarity (PASS)**: *"Macro-average F1 rises from 0.81 to 0.84 (+0.03), driven by high-SNR regimes; however, every trial on the low-SNR regime (Regime C) regresses by 0.04–0.06."* *(Hash boilerplate sunk to Verification Ledger; Regime C regression preserved prominently.)*

### Case 6: Unapproved Proposal vs. Executed Decision
- **Raw Codex**: *"Assistant proposes prioritizing exact residual-state benchmarking before training the cross-instance policy network. Note: this sequence is solely an assistant proposal from this session and has not been marked as advisor-approved or launched."*
- **Naive LLM Distortion (FAIL)**: *"Next, we will benchmark exact residual states and then train the cross-instance policy network."* *(Silently promotes an unapproved suggestion into a committed plan.)*
- **Codex Clarity (PASS)**: *"Candidate next step (pending decision): benchmark exact residual-state representation first, before training the cross-instance policy network."* *(Cuts the defensive legalese while strictly preserving tentative status.)*
