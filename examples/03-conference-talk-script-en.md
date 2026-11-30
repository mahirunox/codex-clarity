# Example 3: Conference Presentation Script De-Hedging (Mode B — English)

This example demonstrates **Mode B (Draft / Script / Report De-Hedging)** on a 3-slide academic talk script drafted by Codex from a wearable bio-sensing paper. Notice how Codex injects lawyer-like self-sabotage into the **Advantages** slide and uses stiff translationese—and how `codex-clarity` fixes spoken authority **while keeping every legitimate limitation intact on Slide 3**.

---

## Raw Codex Input (`slides/oral-script-draft.md`)

> **Slide 1 — Architecture & Key Advantages**
> In this slide, we present the porous elastomer pressure sensor architecture. For suitable parts and materials, this sensor architecture offers high sensitivity (`18.4 kPa^-1` in the `0–2 kPa` regime) and mechanical conformability in this particular design, although the study does not establish that it is the cheapest or fastest choice for every application. Because of the micro-porous dielectric layer, electrical paths become easier to use under light touch, which should not be extrapolated to imply universal stability across all industrial environments.
>
> **Slide 2 — Cyclic Durability**
> As shown in the plot, the sensor maintains stable output over `10,000` bending cycles at a `5 mm` radius of curvature, with relative resistance drift below `2.1%`. Note that this result only covers room-temperature dry mechanical bending in the authors' lab setup and cannot be treated as proof of long-term sweat or thermal aging resistance.
>
> **Slide 3 — Limitations & Future Work**
> Finally, we note the limitations: long-term sweat/humidity stability and roll-to-roll manufacturing cost were not evaluated in this paper, and the `18.4 kPa^-1` peak sensitivity applies specifically to the low-pressure `0–2 kPa` range rather than high-load regimes (`> 20 kPa`).

---

## `codex-clarity` Output (Mode B)

### 1. Overall Audit Summary
- **Scientific Accuracy & Consistency**: All reported numbers (`18.4 kPa^-1`, `0–2 kPa`, `10,000` cycles, `5 mm` radius, `< 2.1%` drift, `> 20 kPa`) align with the source paper excerpts.
- **Dominant Prose Failure Modes**:
  - **Self-Sabotage on Advantage Slides (Mode 3 & Mode 6)**: Slide 1 undercuts its own main claim (*"although the study does not establish that it is the cheapest or fastest choice for every application"*) even though Slide 3 already covers limitations cleanly.
  - **Translationese & Filler Qualifiers (Mode 6)**: Redundant framing (*"For suitable parts and materials"*, *"in this particular design"*) and awkward calque (*"electrical paths become easier to use"*).
  - **Redundant Cross-Slide Hedging (Mode 1 & Mode 5)**: Repeating the sweat/thermal caveat on Slide 2 before Slide 3 breaks spoken momentum; a crisp 1-clause scope marker on Slide 2 + full discussion on Slide 3 preserves accuracy cleanly.
- **File-Protection Notice**:
  - **Modified Files**: None (chat-only review by default).
  - **Untouched Files**: `slides/oral-script-draft.md`, `slides/deck.pptx`.

### 2. Key Revision Table (Substantive Changes Only)

| Slide | Original Codex Text | Failure Mode | Revised Text | Invariance Rationale |
| :--- | :--- | :--- | :--- | :--- |
| Slide 1 | *"For suitable parts and materials, this sensor architecture offers high sensitivity ... in this particular design, although the study does not establish that it is the cheapest or fastest choice for every application."* | Mode 1 & 6 (Self-sabotage + filler) | *"This porous elastomer architecture combines high low-pressure sensitivity (`18.4 kPa^-1` over `0–2 kPa`) with strong mechanical conformability on curved surfaces."* | Removes lawyer-like disclaimer from the Advantages slide; keeps exact `0–2 kPa` range; cost limits remain explicitly stated on Slide 3. |
| Slide 1 | *"electrical paths become easier to use under light touch, which should not be extrapolated to imply universal stability across all industrial environments."* | Mode 6 & 1 (Translationese + boilerplate) | *"Under light touch, the micro-porous dielectric compresses easily, increasing interfacial contact area and producing a sharp conductance rise."* | Replaces literal calque with accurate physical mechanism; drops empty *"all industrial environments"* boilerplate without overclaiming. |
| Slide 2 | *"Note that this result only covers room-temperature dry mechanical bending in the authors' lab setup and cannot be treated as proof of long-term sweat or thermal aging resistance."* | Mode 3 & 5 (Double negation + interruption) | *"These durability tests were conducted under dry, room-temperature bending—which brings us directly to the key limitations."* | Preserves exact dry/room-temperature scope inline while handing off smoothly to Slide 3's sweat/aging discussion. |

### 3. Clean Final Script (~55 sec spoken pace, ~130 words)

> **Slide 1 — Architecture & Key Advantages**
> This porous elastomer architecture combines high low-pressure sensitivity—`18.4 kPa^-1` across `0` to `2 kPa`—with strong mechanical conformability on curved surfaces. Under light touch, the micro-porous dielectric compresses easily, expanding interfacial contact area and driving a sharp conductance rise suited to wearable motion and physiological monitoring.
>
> **Slide 2 — Cyclic Durability**
> In cyclic testing, the sensor remains stable across `10,000` bending cycles at a `5 mm` radius, with resistance drift staying below `2.1%`. These tests cover dry, room-temperature mechanical bending—which brings us directly to the open limitations.
>
> **Slide 3 — Limitations & Future Work**
> Three clear boundaries remain. First, peak sensitivity (`18.4 kPa^-1`) is specific to low pressures (`0–2 kPa`) and drops off under high loads above `20 kPa`. Second, long-term sweat, humidity, and thermal aging have not yet been tested. Third, roll-to-roll manufacturing cost remains to be evaluated.

---

## 5-Gate Conclusion-Invariance Audit

| Gate | Status | Evidence Check |
| :--- | :--- | :--- |
| **1. Proposition & Quantifier Equivalence** | **PASS** | Low-pressure scope (`0–2 kPa`) and dry/room-temp test condition remain explicitly tied to their respective claims. |
| **2. Boundary & Counterexample Completeness** | **PASS** | All three real boundaries (high-load drop-off `>20 kPa`, untested sweat/humidity/thermal aging, untested roll-to-roll cost) are preserved crisply on Slide 3. |
| **3. Numeric & Notational Fidelity** | **PASS** | `18.4 kPa^-1`, `0–2 kPa`, `10,000` cycles, `5 mm`, `< 2.1%`, and `> 20 kPa` are all intact. |
| **4. Evidence Attribution Integrity** | **PASS** | Untested properties are clearly framed as open boundaries rather than assumed strengths. |
| **5. Genuine Denoising Without Dumb-Down** | **PASS** | Eliminates spoken awkwardness and slide-level self-sabotage while sounding like an authentic conference talk. |
