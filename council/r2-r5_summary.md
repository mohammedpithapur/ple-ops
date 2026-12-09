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
