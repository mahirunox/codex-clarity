# Worked Examples & Conclusion-Invariance Audits

Every example in this directory shows a **realistic, fully self-contained Before / After run** of `codex-clarity`, accompanied by:
1. **Raw Codex Input** — exhibiting typical anti-hallucination boilerplate, buried ledes, double negatives, or oral-script self-sabotage;
2. **Pattern Diagnosis** — mapping each flaw to the 6 Failure Modes in [defensive-patterns.md](../skills/codex-clarity/references/defensive-patterns.md);
3. **Clarified Output** — reconstructed using the corresponding mode template;
4. **5-Gate Conclusion-Invariance Audit** — proving that zero scientific assumptions, counterexamples, or numeric boundaries were distorted.

| Example | Mode | Language | Research Domain | Key Failure Modes Demonstrated |
| :--- | :--- | :--- | :--- | :--- |
| [01-experiment-evaluation-en.md](./01-experiment-evaluation-en.md) | **Mode A** (Audit & Clarification) | English | ML Systems (Sparse Attention Evaluation) | Buried Lede & Audit Clutter, Meta-Disclaimer Leakage, Double Negation |
| [02-theory-counterexample-zh.md](./02-theory-counterexample-zh.md) | **Mode A** (Audit & Clarification) | 中文 (Chinese) | Optimization Theory ($\ell_\infty$ Bound Degeneration) | Double Negation & Self-Sabotage, Unanchored Nominalization, Inline Caveat Interruption |
| [03-conference-talk-script-en.md](./03-conference-talk-script-en.md) | **Mode B** (Script De-Hedging) | English | Hardware / Bio-Sensing Oral Talk | Register Mismatch, Self-Sabotage on Advantage Slides, Translationese |

## How to Self-Test `codex-clarity`

After installing the skill in your preferred agent (Claude Code, Cursor, Antigravity, Codex CLI, etc.), you can test it directly on any raw Codex memo in your own project—or paste the **Raw Codex Input** from any example above and run:

```text
Use codex-clarity (Mode A) to audit this Codex note. Strip defensive boilerplate,
keep every mathematical assumption and negative result intact, and include the
5-gate conclusion-invariance check at the end.
```
