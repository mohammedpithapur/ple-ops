# Forensics: why the HARD gate (G) is 0, and whether HARDBIND would have caught it (dec 9)

**Evidence:** `results/runs/{r2a..r7b,s29a,sub10a,heavy4a,heavy6a,thinsmoke}/*.attempt*.txt` (121 files: grader JSON, harness log and final message) and `data/all_scores.csv`. I parsed the grader JSON with a bracket-repair step for truncated blobs. The scripts are `/tmp/fx/{load,ext,agg,cls}.py`. I did not open `truth.json`. I also skipped the task-spec JSON embedded in the rubric-task files (`ee-*`, `ce01-*`, `t*-*`, `task.json`), because it contains the expected answers. "Hard" comes from the grader's `hard_families` list or `tag:"hard"` (div26, seismic, frame), from the family prefix stated in the task (heat H01–H14+S15, mv/cooling H*, foundation F01–F22), or from the G=0/G=1 contrast (lv).

## 0. Headline findings

1. **"Recall is high" holds for only half the tasks.** Hard recall is 0.9–1.0 on lv, foundation, heat (0.81–1.0), cooling (0.87–1.0) and frame. On seismic (0.23–0.37), wind (0.45–0.67), mv (0.46–0.72), div26 (0.29–0.53) and eor (0.65–0.82), recall alone keeps G at 0, so no physics fix can flip them.
2. **Our own deliverables report numbers that disagree with the grader's recomputation.** This was the main hidden cause where the model believed it passed:

| task / run | model's reported value | grader's recomputed value | limit |
|---|---|---|---|
| heat r2a, annual makeup | 2,985 kgal | 15,453 | ≤12,600 |
| heat r2a, peak demand | 300 kW | 622 | ≤590 |
| heat r6a, peak demand | 376 kW | 594 | ≤590 |
| seismic r3b, installed cost | $350k | $420k | ≤$395k |
| cooling r3b, required head | 56.7 ft | 105 ft | — |

   Any check that reads the model's own number passes in all of these cases.
3. **The model's own bound self-checks already existed and passed on G=0 trials.** Examples:
   - lv r5a "56 PASS/0 FAIL, no HARD without a check"; r6a "every HARD id has a bound `check_read` against the deliverable"; r7a 77/0. All three had G=0.
   - frame r5a 85/0, foundation r3a 40/0, seismic r3b 50 PASS, cooling r7b 46/0. All had G=0.

   HARDBIND moves the same comparison from the model into harness code. The data shows honesty was not what failed.
4. **A third of the zero scores are validity failures, not hard families:**
   - data-center-site-model: "no IfcBuilding entities" in 9/9 trials.
   - data-hall-mep-routing: clash, connectivity or IFC schema errors in 10/10.
   - seismic: the grader crashed ("collector is a dict, not an id") in 3/9, and "deck_zones and wall_lines must be objects" in 2/9.
   - roof-deck: "no usable rows in sheet Zones".
   - heat r5a, cooling r5b and sub10a: valid=0.
5. **The two closest tasks cannot be diagnosed from what we keep.** lv `grade.json` is cut at about 20 KB, so the per-family notes are lost. foundation `per_pad.notes` are empty. These are the two tasks closest to G=1.

## 1. Hard families that fail most, per task (family-graded tasks)

"n/N" is the number of graded trials in which the family failed on at least one item. Reasons are short quotes of the grader's text.

| task (graded/total) | most-failed HARD families (n/N) | grader's reason (typical) | cause class |
|---|---|---|---|
| **lv-cable-sizing** (9/9) | F21 6/9 (all 17 circuits); D3 7/9 (hard status unclear); F20 3/9 (all circuits); F04, F07, F02 (1–9 circuits) | not captured (grade.json truncated) | package-level design-basis declaration (one family fails on every circuit), plus a few per-circuit sizing misses |
| **frame-extension-method** (5/5) | F06 5/5, F07 5/5, F03 3/5, F02/F04 2/5, F12 2/5, register forfeits (R04, R08, R29, R44) 2/5 | "SF-3 leg carries 6000 lb against 6098 required"; "2 planks leave 17 in open … > 9.5 in"; "'RS-16' is not a post in the shoring catalogue"; "forms struck 6 days after pour; allows 7"; "overlaps L3-Z-B-N" | marginal capacity, geometry, catalogue choice, one-day schedule miss, register |
| **foundation-strategy** (7/7) | F01 4/7, F18 5/7, F06 5/7, F14 3/7, F12 3/7, F11 2/7 | none (notes empty); physical_hard_pass 0, hard_documented 0.86 | physical (unknown which check) |
| **heat-rejection-LCC** (8/9) | H08 8/8, H07 7/8, H14 6/8, H10 5/8, H11 5/8, H02 4/8, H06 4/8 | "peak demand 594–675 kW vs MCC spare 590/641"; "annual makeup 15,453 > 12,600"; "net savings −1.0 × best known"; "pad not inside equipment zone / one framing zone"; "recomputed CWS 86.4 vs scheduled 84.0"; "COC 7.98 vs allowable 4.76" | value disagrees with grader calc (S14/S16 fail 7–8/8), spatial, derived limit |
| **cooling-water-flush** (4/7) | H08, H17, H20, H11, H03 4/4; H07 3/4; H12 3/4 | "basis volume 2350 is not circuit system volume 8553"; "dose 0.89 vs 0.098 gal" (about 10×); "need 251 ft, skid gives 123"; "crew booked on two stages at once"; "HX sees 64.2 ft vs 58 max" | wrong basis quantity (computation), schedule logic, equipment limit |
| **mv-conveyance** (9/9) | H02 9/9, H07 9/9, H01 9/9, H03 9/9, H05 8/9, H11 8/9, H04/H06/H09 7/9 | "not perpendicular / vertical clearance −8.8 in"; "manhole 30 ft from paving"; "TRAY-EN not permitted"; "HDD cover 68 < 120"; "pull missing from Pulls"; "trench in protection zone of T-201"; "273 A ×2 vs 560" | spatial routing, categorical method, missing rows; recall 0.46–0.72 |
| **seismic-diaphragm** (4/9 graded) | G1, G3, G10, G15, F2, F6: "requirements not in the register" 4/4; G4 4/4; G9 4/4; G12 3/4; F1/F7/F9 3–4/4 | "R01–R07 not in register" (recall 0.23–0.37); "3 piers, as-built has 5"; "sfrs not a catalogue system"; "cost 420k > cap 395k" (model reported 350k); "823 plf > 663" | register, input transcription, categorical, value disagreement, plus grader crashes |
| **wind-diaphragm** (4/4) | about 20 of 22 families "UNREGISTERED" in every trial; F9–F13 "_AGREE" 4/4 | recall 0.45–0.67; reported shear/reaction/drift ≠ recomputed | register, value disagreement |
| **division-26** (8/9) | SCOPE_EXCLUSIONS 8/8 (every section); FMT_NO_UFC 8/8; FMT_ISSUABLE 5/8; GROUNDING, GENERATOR_*, STUDIES_SCOPE, LIGHTING_* 8/8 (one section each) | "failed [(…-A16,{})]" (required statement absent); "UFC citations: ['UFC 3-520-01']"; "17 unresolved [____] blanks" | spec text content (missing or forbidden text); objective only 0.04–0.08 even with G=1 |
| eor-review (2/2) | F10, F11, F12, F15, S05, S08, D3, J1 on 16–19 of 19 items | none | far from G=1 |
| data-hall-device-takeoff (4/4) | E-01, E-05…E-13, E-16 4/4 (h = 5/14) | "marks wrong: F3 26 vs 3 …"; "counted only what is drawn, ignoring keyed notes" | quantity take-off wrong |

**Rubric tasks** (no G; weight 9–10 criteria act as the hard items):

| task | high-weight criteria lost |
|---|---|
| spillway | w10 "states that no record grants the discharge right" (3/3) |
| les-mesh | five w7–9 items (4/4): the note says a criterion is met where the grader expects "not met", and does not state what the files lack |
| fire-test-memo | ten w10 items (3/3): explicit causal or limiting statements not made |
| landscape | w8/w10 determination and commitment items (4/5): the opposite call to the grader's |
| solar-supplemental | w10 disposition statement |
| backfeed / PTO / estimate / fill-compaction | the top-line determination itself (w10) |

## 2. General cause classes (hard-family failure instances, trial × family)

| class | ~instances | where | can HARDBIND catch it? |
|---|---|---|---|
| Spec/document text missing or forbidden | 113 | div26 | No: numeric ops only; text binding returns "no-number" |
| Hard requirement not in the register | 77 (+ wind ~40) | seismic, wind, frame, cooling forfeits | No: it binds only rows that already exist |
| No reason captured (grader output truncated or empty) | ~120 | lv, foundation, eor | Unknown (lv's own bound checks passed) |
| Numeric limit violated | ~85 | heat H07/H08/H05, cooling H03/H13/H14, mv H03/H04/H10, frame F06, seismic F1/F7/F9 | Partly: only if the reported value equals the grader's recompute, the limit is a literal in the register row, and the worst item is the one bound. In heat and seismic the model's own value passed |
| Reported value disagrees with grader recompute | 23 (+ wind *_AGREE 16) | heat S14/S16/S27, seismic D1–D3/D8, cooling S21 | No: it compares the model's value with the model's limit |
| Spatial / geometry (inside zone, separation, overlap) | 42 | mv, heat H10/H11, seismic G7/G8 | No |
| Categorical choice (catalogue, permitted method, offered size) | ~20 | frame F03, seismic G9, mv H01, heat H09/H13 | No |
| Schedule logic (overlaps, one day early, spans) | ~10 | cooling H20, frame F02/F04/F12 | Only "day ≥ 7" if bound per item |
| Format/validity (entire task zero) | 25 trials | site-model 9/9, mep 10/10, seismic 5/9, roof-deck, valid=0 ×3 | No |

## 3. Tasks closest to G=1

| rank | task | best observed | blockers | upside if G=1 |
|---|---|---|---|---|
| 1 | **lv-cable-sizing** | r3a: 16/17 circuits G=1 (hard_pass 0.95) → 0.807 | Each losing run fails a **different** 1–2 package-level families on all 17 circuits: r4a F20 only; r5a F21; r2a F21+D1; r6a F21+F01; r7a F20+D2; s29a F19+F21+F23. A few circuits also miss F04, F07 or F02. Recall 1.0 in r2a–r7a. | +0.48 (O′ 0.80) |
| 2 | **frame-extension-method** | mean_p 0.80–0.91; O 0.60–0.72 already computed | 2–4 per run: F06 marginal leg/plank capacity (1.6–3 % short); F07 plank gap or width; F03 non-catalogue shore id on all items (r5a, r7a); F02/F04 strike or reshore one day early (s29a, all items); F12 zone overlap (r5a); register forfeits R04/R08/R29/R44 (r3a all 7, r7a) | about +0.35 |
| 3 | **foundation-strategy** | recall 0.91–1.0, mean_p up to 0.84 | 1–3 physical hard families: r6a F11 (+F06 on 2 pads); r3a F01 (+F18 on 3); r5a F01+F18; r7a F01+F12+F14. Reasons not emitted. | Cost $402–482k vs bound $367k (r7a $6.7M outlier), so O′ only if repricing beats naive |
| 4 | heat-rejection-LCC | — | 4–7 per run; H08 and H07 every time, driven by under-computed demand and makeup (see §0), plus siting | O′ up to 0.88 seen in 3plain (STATE) |
| 5 | cooling-water-flush | — | 6–9 per run; dosing basis volume about 10× off, skid head, crew overlaps | small |

Rubric tasks closest to full marks:

| task | score | what is lost |
|---|---|---|
| pre-app | 1.0 (×2) | r2b lost only three w1 "tracker side-effect not performed" items |
| landscape | 0.896 (r4b) | — |
| solar-supplemental | 0.753 | one w10 item |
| spillway | 0.568 | one w10 "absence of authorization" statement, every trial |

## 4. Winners vs losers of the same task

**lv r3a (0.807) vs r2a/r4a/r5a/r6a/r7a (0.28–0.32):**
- **Same:** pipeline (thin, 65-line brief, 147-min work step); register (52–73 model rows + about 530 flood rows, recall 1.0 except r6a 0.96); self-check claims (all "0 HARD without a check"); and cost (r3a $151,822 vs r4a $151,657).
- **Different:**
  - r3a passed **every package-level family**, and only 1 circuit had per-circuit misses. Each loser failed one or two package-level families on all circuits, and a different one each time.
  - r3a spent the longest same-conversation gate round (76 min vs 45–69). Its final message lists late design-basis corrections: the vd_load basis, EGC sizing over all admissible sizes, and re-citing a mis-cited row.
  - Losers varied on design-basis choices: duct sets (r3a split SE-1 over non-adjacent ducts; others used contiguous D1–D5/D6/D10), transformer_reset (r7a Yes, the others No), earth temperature (20 °C vs 27.45 °C) and ampacity basis (r6a "free-air").
- **Conclusion:** G on lv is decided by getting about 6 single-point design-basis decisions right, all at once. Variance is high (2 of 31 lv runs above 0.5). We cannot name which decision unless we keep the full grader notes.

**Rubric winners:**
- **landscape:** r4b (0.896) and r6b (0.39) ran the same harness. r4b made the opposite top-line determination on the w8/w10 items. r6b also spent 130 min in earlygap adding register rows, which the rubric does not grade.
- **spillway:** r6b/s29a (0.568) vs r3b (0.27): r3b additionally omitted a w10 statement of a governing flow value.
- **pattern:** winners differ in the call itself and in explicit statements, not in process.

## 5. HARDBIND verdict (`hard_bind_round`, `BINDCHECK`, `binding_defects`, `hard_rows`)

**What it catches:** a HARD register row whose literal limit is violated by a single-cell value that the model reported correctly. From the evidence:
- heat r4a H08 (model reported 701 kW > 590);
- cooling H13 sewered volume, mv HDD cover 68 < 120, frame F02 "struck day 6 < 7" (but only if the bound cell is the failing item);
- seismic F1/F7/F9 limit checks (only where the model's forces match the grader's).

I estimate this at 10–15 % of hard-failure instances, and **in no trial would it have flipped G to 1 on its own**, because every trial also had a register, text, spatial, categorical or recompute blocker.

**Structural limits in the design:**
1. **It reads the model's own number.** The dominant numeric failure is that this number is wrong (heat makeup 5× low, peak kW 2× low, seismic cost 17 % low). Binding confirms the error.
2. **One binding per row means one cell.** The CSV `key|column` read returns the first matching row, so per-circuit, per-zone-lift and per-scenario requirements are checked on one item only. Most graders score per item.
3. **The "limit must appear in the register row" rule blocks derived limits.** Examples: allowable COC from silica, required head, load current vs ampacity, 4× intended load. Those are exactly where heat, cooling, frame and mv fail.
4. **There are only numeric ops.** No catalogue membership, contains / not-contains (div26 FMT_NO_UFC, `[____]` blanks, required exclusions), polygon containment, distance, or interval overlap.
5. **It does nothing for recall**, which is the binding problem on seismic, wind, mv, div26 and eor.
6. **Smaller issues:**
   - `hard_rows` treats any cell equal to `h` (an hours unit) or starting with "hard" ("hardware") as HARD.
   - With 64–128 HARD rows (lv r4a and sub10a), three rounds of 20 defects each will spend the late budget editing the design. STATE.md already records late-edit regressions: lv s29a ledger $153k vs repriced $177k, and gate-fix bloat.

## 6. General changes that would catch more (ordered by expected value per effort)

1. **Validity smoke tests before anything else** (whole-task zeros, about 25 trials):
   - type-check the deliverables against the schema the instruction states (ids must be strings, not objects; objects where objects are required; no empty required sheets);
   - for IFC: `ifcopenshell.validate` plus the required entity types present (IfcSite/IfcBuilding/storey), plus a network connectivity check from the service entry.
2. **Independent recomputation and cross-document agreement:**
   - a fresh-context auditor re-derives each governing quantity from the delivered design and the task documents, without the designer's calc;
   - code flags any quantity reported in two places with different values (ledger vs JSON cost; reported vs recomputed).

   This targets the S14/S16/D1/D8/S21/*_AGREE failures and the hidden causes behind H07, H08 and G12.
3. **Per-item bindings:** allow `"where": "Sheet!F:F"` or `"key|column"` over all rows, apply the op to every item, and report the failing item ids.
4. **Derived limits with provenance:** let `limit` point at a cell or expression, as long as its inputs trace to register rows. Also require the most restrictive of the register rows that bind the same quantity.
5. **Non-numeric ops:** `in <list from a doc table>`, `contains` / `not_contains` regex over text deliverables, `inside polygon`, `distance >=`, and `no overlap` on (resource, start, end) tables.
6. **Margin rule for capacity checks:** fail a capacity comparison that passes by less than about 3 %. These grader failures were all thin misses (0.5–3 %), and grader recomputation differences decide them: F06 6000 vs 6098, H08 593.8 vs 590, F5 36.8 vs 36.0, F1 666 vs 663. PLE_RESERVE exists but is off.
7. **Recall, driven from the document side:** for tasks with recall below 0.8, every strong "shall/max/min + number" clause from the brief needs a register row or an explicit not-applicable note. HARDBIND does not address this.
8. **Instrumentation:** stop truncating grade.json. Keep `families` plus `notes`/`details` first. Without this we cannot diagnose lv (the closest task) or foundation.
9. **Rubric tasks:**
   - state each requested determination explicitly in the named section;
   - state what the record does **not** contain;
   - perform requested system side-effects (tracker rows);
   - do not let earlygap or register rounds take time on rubric tasks (landscape r6b spent 130 min).
