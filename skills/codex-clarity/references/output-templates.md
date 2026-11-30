# Output Templates & File-Safety Protocol

Select the template matching the requested mode. Adapt or omit sections proportionally to document length—never pad empty slots just to satisfy a template.

> **Language Adaptation Rule**: When delivering in **Chinese**, translate section headings into crisp, idiomatic Chinese academic equivalents (e.g., `一、核心结论`, `二、核心机制与证据链`, `三、真边界 vs 伪防御分拣`, `四、待决研究问题与候选方向`, `五、核验底账与来源索引`) while preserving the exact structural logic.

---

## Mode A: Research Audit & Clarification *(Default)*

Best for 1–3 Codex research memos, derivations, experiment evaluations, or literature syntheses. Output in chat only by default.

```markdown
### 1. Core Conclusions (Bottom Line Up Front)
In 2–4 crisp, rigorous sentences, state directly what the document (and spot-checked raw artifacts) actually establishes, what it falsifies, and what remains open. Zero audit clutter or compliance disclaimers.

### 2. Core Mechanism & Evidence Chain
Break down the logic as **Research Question → Structural/Mathematical Intuition → Empirical or Theoretical Evidence**:
- Before any dense definition or equation, add 1 sentence of structural intuition explaining the core tension, then state exact notation and key numbers.
- Explicitly highlight **substantive progress buried under Codex's negative/defensive framing**, if any.

### 3. True Scientific Boundaries vs. Pseudo-Defensive Noise
- **True Boundaries to Keep (affect validity, generalization, or publication claims)**:
  1. [Exact assumption / counterexample / dataset scope / metric distinction] (with source pointer)
  2. ...
- **Stripped Pseudo-Defense & Operational Noise**:
  - Briefly summarize which disclaimers, repeated negations, or audit logs were removed/sunk—and why doing so leaves every scientific conclusion invariant.
- *(Optional—include only if spot-checking raw artifacts surfaced a gap)* **Primary-Evidence Cross-Check**: Note any subtle mismatch or over-conservatism between Codex prose and underlying data/code/papers.

### 4. Open Research Questions & Candidate Next Steps
Distill Codex's scattered closing suggestions into 2–3 concrete candidate directions, each noting the core question tested, expected payoff, and main risk (clearly marked as open decisions, not approved tasks).

### 5. Verification Ledger & Source Index
Consolidate links to the raw Codex documents, spot-checked underlying files (JSON/scripts/papers/slides), and any recorded reproducibility metadata (hashes, tolerances, rerun status).
```

---

## Mode B: Draft / Script / Report De-Hedging

Best for conference talk scripts, seminar notes, course/project reports, and manuscript drafts.

```markdown
### 1. Overall Audit Summary
- **Scientific Accuracy & Consistency**: Confirm alignment with raw papers, experiment results, or slides; flag any numerical, notational, or structural discrepancies explicitly.
- **Dominant Prose Failure Modes**: Summarize the main Codex issues detected (meta-disclaimers, self-sabotage, buried ledes, translationese, register mismatch).
- **File-Protection Notice**: Explicitly list **Modified Files** vs. **Untouched Files** (especially frozen deliverables such as `.pptx`, `.pdf`, raw data, or final reports).

### 2. Key Revision Table (Substantive Changes Only)
| Location (Slide / Section) | Original Codex Text | Failure Mode | Revised Text | Invariance Rationale |
| :--- | :--- | :--- | :--- | :--- |
| ... | ... | ... | ... | ... |

### 3. Clean Final Output (or Updated File Link)
- If delivered in chat: provide the complete, polished, ready-to-use text (or bilingual side-by-side layout if requested).
- If authorized to edit on disk: link the updated file and report helpful metadata (word count, estimated speaking time for oral scripts, slide alignment).
```

---

## Mode C: Multi-File Research Synthesis

Best for reconstructing the big picture from a folder of chronological Codex logs or preparing for lab meetings / advisor check-ins.

```markdown
### 1. One-Paragraph Project Status
Where the project stands today, which core line of evidence is solid, and what 1–2 technical bottlenecks actually gate progress right now.

### 2. Research Trajectory (Denoised Logical Arc)
Connect milestones by scientific logic rather than chronological log dumps:
1. **Starting Problem & Baseline** → `[source link]`
2. **Key Falsifications & Pivots** (dead ends ruled out, what counterexamples revealed) → `[source link]`
3. **Established Theoretical / Empirical Foundation** → `[source link]`
4. **Active Focus & Core Bottleneck** → `[source link]`

### 3. Boundary & Q&A Defense Checklist
Distill the 3–5 real assumptions, failure regimes, or experimental limits a PI or reviewer is most likely to probe—each paired with its primary evidence pointer.

### 4. 3-Minute Verbal Briefing Outline
A crisp 4-part speaking skeleton:
1. **Context & Goal**
2. **What Is Now Established**
3. **Real Boundaries / Bottlenecks Found**
4. **Decision Needed for Next Step**
```

---

## Mode D: Non-Destructive Companion File Output

Use **only** when the user explicitly requests saving the clarified version to disk.

1. **Never silently overwrite raw Codex research files or audit records**:
   - Respect any workspace rules (`AGENTS.md`, `CLAUDE.md`, Obsidian relative Markdown links, etc.) when present.
   - By default, write a new companion file (e.g., `<name>.clarity.md` or `<name>_清晰审察版.md`, or the exact path requested by the user) with a concise header or YAML frontmatter:
     ```yaml
     ---
     source_files:
       - path/to/raw-codex-note.md
     clarity_audit: conclusion-invariant
     ---
     ```
   - Include a 1-line provenance note at the top pointing back to the raw Codex records for full derivation steps, scripts, and verification logs.
2. **Never tamper with user state**:
   - Do not auto-check personal reading checklists, approval markers, or experiment status flags unless the user explicitly instructs you to update them.
3. **In-Place Edits Require Explicit Authorization**:
   - Modify an existing draft in place only when explicitly requested (e.g., *"edit `talk-script.md` directly"*). Always report exact modified and untouched files afterward.
