<p align="center">
  <img src="./assets/logo.svg" alt="Codex Clarity logo" width="96" height="96" />
</p>

<h1 align="center">Codex Clarity</h1>

<p align="center">
  <strong>Conclusion-invariant de-hedging and academic clarity for Codex research outputs — across any AI coding agent.</strong>
</p>

<p align="center">
  <strong>English</strong> | <a href="./README.zh-CN.md">简体中文</a>
</p>

---

## Why Codex Clarity?

In graduate and PhD research workflows, **Codex** is an extraordinary backend engine for literature extraction, mathematical derivations, counterexample searches, controlled ablations, and reproducibility checks.

But its built-in anti-hallucination guardrails regularly leak **defensive boilerplate** directly into prose, turning your own research memos into dense legal disclaimers:

- **Meta-disclaimer leakage**: Repeating *"this suggestion has not been approved"* or *"does not prove optimality across every application"* across every section.
- **Buried ledes & audit clutter**: Opening a memo with SHA-256 checksums, warm-up step counts, `1e-13` residuals, and untouched-file notices while burying the actual scientific finding at the bottom.
- **Double-negation self-sabotage**: Chaining *"cannot be treated as..."*, *"does not negate X, only Y"*, and *"does not automatically imply..."* until solid breakthroughs read like failures.
- **Register mismatch & translationese**: Turning conference talk scripts into lawyer-like caveats and stiff calques.

**Codex Clarity** is a single, platform-agnostic `SKILL.md` package that runs inside **Claude Code, Cursor, Antigravity (AGY), Codex CLI, Gemini CLI, or any Agent Skills–compatible assistant**. It reads your Codex research files, spot-checks underlying data/papers/scripts, cuts **pseudo-defensive noise**, and delivers crisp graduate/PhD prose (in **English or Chinese**) with **100% Conclusion Invariance**.

---

## Instant Before / After

> **Raw Codex Output (Buried Lede + Boilerplate + Double Negation)**
>
> *"Session note (no training re-executed; SHA-256 verified; 3 warm-up runs excluded; drift < 2.1e-13). Based on `eval_v4.json`, `BSA-64` shows `1.42x–1.78x` latency speedup and accuracy parity on 8k–16k (`p > 0.4`), though all 3 seeds regress `4.6–5.9` pts on 32k middle-context retrieval. This note does not establish universal optimality across all hardware, nor does it negate the 8k–16k gains or automatically imply adaptive routing cannot recover 32k. Assistant suggests profiling top-k routing next; this ordering is only tentative and has not been formally approved."*

> **After `codex-clarity` (Conclusions First, 100% Conclusion-Invariant)**
>
> **Core Finding**: On single-GPU fp16 (A100-80GB), `BSA-64` matches dense FlashAttention-2 accuracy at 8k–16k while delivering `1.42x–1.78x` speedup and `23%` lower peak VRAM. However, it is **not drop-in equivalent at 32k**: every seed regresses `4.6–5.9` pts on middle-context retrieval.
>
> **True Boundaries**: Verified gains apply strictly to single-GPU fp16 8k–16k regimes; whether adaptive routing recovers 32k accuracy remains untested.
>
> **Candidate Next Step (Pending Decision)**: Profile lightweight top-k block routing on the 32k failure slice before investing in 64k or multi-node sweeps. *(SHA-256, warm-up exclusions, and `2.1e-13` drift moved to end Verification Ledger.)*

See full worked runs (including the 5-Gate Invariance Audit) in [`examples/`](./examples/README.md).

---

## Architecture

```mermaid
flowchart LR
    Codex["Raw Codex Outputs\nMemos · Evaluations · Derivations · Talk Scripts"]
    Evidence["Primary Artifacts\nJSON / CSV · Scripts · Papers · Slides"]
    Skill["codex-clarity (SKILL.md)\nClaude Code · Cursor · Antigravity · Codex · Gemini CLI"]
    Cut["Strip or Sink\nMeta-Disclaimers · Audit Clutter · Double Negatives"]
    Keep["Preserve 100% Invariant\nClaim Strength · Assumptions · Counterexamples · Numbers"]
    Out["Graduate/PhD Prose (EN / ZH)\nConclusions First · Intuition Anchors · Clean Boundaries"]

    Codex --> Skill
    Evidence -.->|"spot-check when tangled"| Skill
    Skill --> Cut
    Skill --> Keep
    Keep --> Out
```

---

## Quick Installation (Cross-Agent)

### Option 1: Universal One-Line Install via `skills` CLI (Recommended)

```bash
npx skills add mahirunox/codex-clarity
```

### Option 2: Multi-Platform `install.sh` Script

```bash
git clone https://github.com/mahirunox/codex-clarity.git
cd codex-clarity

# Universal Agent Skills path (~/.agents/skills/codex-clarity) — works with Codex, Cursor, Antigravity, Gemini CLI
bash install.sh

# Or target specific platforms (flags can be combined):
bash install.sh --claude        # Claude Code (~/.claude/skills/codex-clarity)
bash install.sh --codex         # Codex CLI (${CODEX_HOME:-~/.codex}/skills/codex-clarity)
bash install.sh --cursor        # Cursor (~/.cursor/skills/codex-clarity)
bash install.sh --antigravity   # Full Antigravity plugin (~/.gemini/config/plugins/codex-clarity)
bash install.sh --all           # Install to all five global targets at once

# Or install locally inside a single research repo:
bash install.sh --project /path/to/your-research-repo
bash install.sh --project /path/to/your-research-repo --claude

# Preview paths without modifying disk:
bash install.sh --all --dry-run
```

### Option 3: Native Plugin Installation

- **Antigravity (AGY)**: `bash install.sh --antigravity` deploys the full plugin bundle (`plugin.json`, logo, and `skills/codex-clarity/`) to `~/.gemini/config/plugins/codex-clarity` with live hot-reload.
- **Claude Code**: This repository ships a standard [`.claude-plugin/plugin.json`](./.claude-plugin/plugin.json) alongside root `skills/codex-clarity/SKILL.md` for auto-discovery, or install the standalone skill via `bash install.sh --claude`.

---

## Core Design Principles

1. **Conclusion Invariance (Hard Red Line)**: Never upgrade a sufficient condition into an equivalence, turn *"no statistically significant gain"* into *"method fails"*, extrapolate small-scale synthetic results into universal claims, or hide negative regimes for smoother prose. Every run passes a **5-Gate Invariance Rubric** ([`invariance-checklist.md`](./skills/codex-clarity/references/invariance-checklist.md)).
2. **Golden Dichotomy — True Boundaries vs. Pseudo-Defense**: Separates real scientific boundaries (mathematical assumptions, counterexamples, scope limits) from leaked AI compliance templates and operational audit logs ([`defensive-patterns.md`](./skills/codex-clarity/references/defensive-patterns.md)).
3. **Native Bilingual Support (English & Chinese)**: Single unified English-core skill that automatically matches the language of your documents and requests—handling both English academic hedging/self-sabotage and Chinese anti-hallucination boilerplate / translationese without splitting into separate skills.
4. **Evidence-Grounded Clarification**: Automatically respects workspace conventions (`AGENTS.md`, `CLAUDE.md`, index files) when present and spot-checks linked JSON/scripts/papers/slides whenever a paragraph looks suspiciously tangled.
5. **Non-Destructive by Default**: Outputs in chat only unless explicitly authorized to write; never touches binary or frozen deliverables (`.pptx`, `.pdf`, raw experiment outputs, signed-off reports).

---

## Four Built-in Modes

| Mode | Best For | Deliverable |
| :--- | :--- | :--- |
| **Mode A: Research Audit & Clarification** *(default)* | 1–3 Codex memos, proofs, experiment evaluations, lit syntheses | Conclusions-first summary + mechanism & evidence chain + True Boundary vs. Pseudo-Defense triage + open questions + end Verification Ledger |
| **Mode B: Draft / Script / Report De-Hedging** | Conference talk scripts, seminar notes, paper drafts, reports | Substantive revision table (with invariance rationale) + clean final text + Modified/Untouched file notice |
| **Mode C: Multi-File Research Synthesis** | Folder of chronological Codex notes before lab meetings | Denoised logical trajectory + PI/reviewer Q&A boundary checklist + 3-minute verbal briefing outline |
| **Mode D: Companion File Output** | Saving a clean reading copy to a Markdown repo or Obsidian vault | New companion file with provenance frontmatter linking back to raw Codex records (never overwrites audit logs) |

---

## Example Prompts

Once installed, simply prompt your agent naturally in **English or Chinese**:

- *"Use `codex-clarity` to audit the latest Codex evaluation memo in `notes/`. Strip defensive boilerplate, preserve every negative split and assumption, and put conclusions first."*
- *"Review `slides/talk-script.md` against the paper and slide outline (Mode B). Remove self-sabotaging disclaimers and translationese without touching `.pptx` files."*
- *"Synthesize all Codex logs in `experiments/` (Mode C) into a 3-minute lab-meeting briefing plus a boundary checklist for PI Q&A."*
- *"读取 `reading/` 里 Codex 最新的理论推导笔记，用 `codex-clarity` 剥离防幻觉免责腔和多重否定，在不改变任何数学前提与反例的前提下整理出清晰的硕博级解读。"*

---

## Worked Examples & Red-Team Verification

Inspect full end-to-end runs and invariance proof tables in [`examples/`](./examples/README.md):

- [Example 1 (English · Mode A)](./examples/01-experiment-evaluation-en.md): ML sparse-attention evaluation memo — separating 8k–16k speedup parity from a 32k middle-context regression while sinking SHA-256 audit noise.
- [Example 2 (Chinese · Mode A)](./examples/02-theory-counterexample-zh.md): $\ell_\infty$ weak-submodularity bound degeneration & orthogonal counterexample — anchoring dense optimization terminology with structural intuition without distorting sufficient-condition logic.
- [Example 3 (English · Mode B)](./examples/03-conference-talk-script-en.md): 3-slide conference oral script — removing self-sabotage from the Advantages slide while preserving every real limitation on the Limitations slide.
- [Red-Team "When NOT to Cut" Cases](./skills/codex-clarity/references/invariance-checklist.md): 6 tricky academic edge cases comparing *Naive LLM Distortion (FAIL)* vs. *Codex Clarity Invariant Rewrite (PASS)*.

---

## FAQ

**Why not just ask an LLM to "make this clearer and more concise"?**
Generic rewrite prompts routinely commit silent scientific errors: dropping seed counts, deleting a single failing OOD split to make the summary flow better, turning *"sufficient condition degenerates"* into *"algorithm fails"*, or upgrading an unapproved proposal into a committed plan. `codex-clarity` enforces an explicit dichotomy between compliance noise and truth-critical boundaries, backed by a 5-gate invariance check.

**Can Codex itself run `codex-clarity`, or do I need a second agent?**
Both work—with a clear tradeoff:
- **Best results (Recommended — Cross-Agent Handoff)**: Let **Codex** write the raw research notes and experiment artifacts, then invoke `codex-clarity` from **Claude Code, Cursor, Antigravity, or Gemini CLI** in the same workspace. A different model family has no Codex hedging reflex, giving the strongest prose clarity, structural intuition, and natural oral-script flow.
- **Codex-only fallback (Fresh Second Pass)**: You can also run `codex-clarity` directly inside **Codex CLI**, provided you start a **clean, separate editing thread** over the saved files rather than asking Codex to research and de-hedge in the same long session. Structure and audit-ledger separation improve sharply with near-zero risk of overclaiming, though the prose remains slightly drier than a cross-model frontend.

**Does it work on outputs from Claude Code or Deep Research too?**
Yes. While the failure taxonomy is calibrated specifically for Codex's unusually strong front-end defensive templates, the workflow handles any over-hedged AI research memo cleanly.

---

## Repository Structure

```text
codex-clarity/
├── skills/
│   └── codex-clarity/
│       ├── SKILL.md                               # Unified cross-agent skill (EN core, EN & ZH native)
│       └── references/
│           ├── defensive-patterns.md              # Golden Dichotomy Matrix + 6 failure modes (EN & ZH)
│           ├── output-templates.md                # Adaptable templates for Modes A–D + file safety
│           └── invariance-checklist.md            # 5-Gate audit rubric + 6 Red-Team stress cases
├── examples/
│   ├── README.md
│   ├── 01-experiment-evaluation-en.md             # Mode A (EN) worked example + invariance table
│   ├── 02-theory-counterexample-zh.md             # Mode A (ZH) worked example + invariance table
│   └── 03-conference-talk-script-en.md            # Mode B (EN) oral script de-hedging example
├── plugin.json                                    # Antigravity (AGY) plugin manifest
├── .claude-plugin/
│   └── plugin.json                                # Claude Code plugin manifest
├── assets/
│   └── logo.svg
├── install.sh                                     # Multi-agent global & project-local installer
├── uninstall.sh                                   # Matching multi-agent uninstaller
├── README.md                                      # English documentation
├── README.zh-CN.md                                # Chinese documentation
└── LICENSE                                        # MIT License
```

---

## Uninstall

```bash
bash uninstall.sh              # Remove universal Agent Skill (~/.agents/skills/codex-clarity)
bash uninstall.sh --claude     # Remove from Claude Code
bash uninstall.sh --all        # Remove from all five global locations
bash uninstall.sh --project /path/to/repo
```

## License

MIT License © 2026 [mahirunox](https://github.com/mahirunox)
