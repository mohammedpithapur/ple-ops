# Council input: rounds r2-r5 (Dec 8-9), thin loop

All rounds: GLM-5.3-Flash (NVIDIA free), 3 h budget, 12 tasks in 2 waves of 6, 8 fixed tasks + 4 rotating.
Single-run noise: same task, near-identical code, consecutive rounds: lv .807 -> .280, seismic .143 -> 0, foundation .328 -> .194.

## Means
| round | code | flags added | mean (12) | fixed-8 mean | non-zero |
|---|---|---|---|---|---|
| s29a (strong pipeline) | c5a1e97 | - | .188 (r2 set) / .209 (r3 set) | .089* | |
| r2 | 2428dc7 | THIN, REQBRIEF, #7-#12 | .204 | .138 | 9 |
| r3 | 0ed29ec | +FLOODNOTE | .245 | .216 | 10 |
| r4 | ed23317 | +EARLYGAP (did not fire: bug) | .200 | .124 | 9 |
| r5 | fe3b596 | +EARLYGATE, GATEMORE | .139 | .129 | 9 |
| r6 | c6e1c35 | +EARLYGAP register finder | .214 | .138 | 9 |
| r7 | 6e65704 | +empty-turn compaction | .176 | .163 | 10 |
*s29a fixed-8: data-hall 0, foundation .225, heat .193, lv .25, mv .017, data-center 0, div26 .112, seismic 0.

## Per task (fixed 8)
| task | s29a | r2 | r3 | r4 | r5 |
|---|---|---|---|---|---|
| data-hall-mep-routing | 0 | 0 | 0 | 0 | 0 (passed schema+clash; ERR_CONNECTIVITY) |
| foundation-strategy | .225 | .294 | .328 | .194 | .269 |
| heat-rejection-lcc | .193 | .186 | .250 | .221 | 0 (DXF schedule layer) |
| lv-cable-sizing | .250 | .301 | .807 | .280 | .318 |
| mv-conveyance-study | .017 | .153 | .095 | .164 | .133 |
| data-center-site-model | 0 | 0 | 0 | 0 | 0 (no IfcBuilding; empty turns) |
| division-26-specs | .112 | .168 | .107 | .136 | .167 |
| seismic-diaphragm-shear | 0 | 0 | .143 | 0 | .141 |

Rotating: les-mesh .110/.110 (early stop), pre-app .923, device-takeoff .139/.139, wind .176/.157, frame .352/.342, cooling .197/0, spillway .270 (early), fire-test .385/.303 (early), landscape .896 (early, fine), eor-review .094.

## Changes #7-#19 (see changes.md)
Quick scan before flood; big-PDF skip; in-document scan budget stop; proportional gate reserve; one-defect gate after empty reply; ifcopenshell.api spatial recipe; milestone logging; flood start retry; FLOODNOTE (29-49 new requirement lines mid-run); EARLYGAP (register gaps for early finishers; register finder fixed in r6); EARLYGATE (gate at 25% time check); GATEMORE (up to 8 gate rounds while defects change); empty-turn compaction.

## Open questions for the council
1. Thin loop vs strong: thin is ahead on 12-task means in 3 of 4 rounds, within noise. Freeze on thin?
2. The two IFC tasks (data-hall, data-center) are 0 in every run; data-hall now fails only connectivity. Worth a connectivity check aligned to the task's own contract docs?
3. flood_register("final") added 2659 rows to one register: drop REGFLOOD in thin, cap it, or keep?
4. Model empty turns (~10 min each) on IFC/large-file tasks: compaction (#19) enough, or cap read_file size for large text formats (IFC/DXF)?
5. Declared Stage 2 model and what experiments the writeup still needs (freeze Dec 20).

## r6 and the key finding (Dec 9)
- r6 fixed 8: data-hall 0, foundation .316, heat .214, lv .278, mv .183, data-center 0, div26 .110, seismic 0. Early finishers: les-mesh .207, spillway .568, fire-test .303, landscape .390.
- KEY FINDING from grader sub-metrics (48 trials r2-r5): hard_pass_rate = 0 on almost every trial while register_recall_hard is 0.77-1.0 and register precision 0.77-1.0. G = 0, so scores are ~0.4*p^2. Every big score (lv r3 .807, landscape .896, pre-app .923, solar .753) is a trial where all hard requirements passed. Proposal on the table: a code-checked hard-requirement binding gate (model binds each HARD register row to a deliverable location + comparison; harness reads the value and compares).
- Free sponsored-model access: none via NVIDIA (gpt-oss-120b, Maverick end-of-life). Google Cloud Free Trial ($300, Vertex Gemini) or Vertex express mode is the only free route; user is emailing ple-bench@google.com for dev credits.

## r7 (Dec 9) and the baseline question
- r7: data-hall 0 (our gate: 0 defects at round 3; grader still fails: our connectivity check does not match the grader's), foundation .334, frame .342, heat .264, lv .276, mv .156, cooling .211 (recovered from 0), data-center 0 (11 empty turns even with compaction), device-takeoff .139, div26 .105, seismic .165, wind .122.
- Empty turns are common (9 of 12 tasks), compaction fired 3x on foundation; data-center still stalls.
- BASELINE: kit plain loop (3plain, 1 run, Dec 5) on 11 shared tasks 0.245 vs our thin rounds r2-r5 average 0.204. Terminus-2 (HF, 3 attempts, all 29) 0.273 vs our s29a 0.246 (23 scored). Our harness is not measurably better than ordinary harnesses on GLM. Decide: paired plain-vs-ours round (same 12 tasks, same day) as r9? Which components to cut?
- HARDBIND (#21, 546f720) runs for the first time in r8 (12:20Z-~15:40Z): look for "hardbind N: X HARD rows, Y bound, Z pass".
