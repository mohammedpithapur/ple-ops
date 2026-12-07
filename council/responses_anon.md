**Response A:**
The s29a run is a poisoned baseline (requirements-brief regression in every task) — stop it now and save the VM-hours.
Monday (zero VM-hours): fix the deterministic bugs, verify offline by replaying saved s29a/3-way artifacts — no live runs. 1. Stub files never count as delivered; placeholder regex catches "[_____]"; template-shape check (dict-vs-list fails pre-grader). 2. Stall watchdog: no file written by minute 25 -> forced "write complete draft now." 3. Smoke-run graded scripts after the first draft, not just at the final gate. 4. Register precision cap: only rows with a quoted clause + value; a simple precision check that keeps it well above 0.6. 5. Keep-best picks fewest defects, not biggest package. Each is a pure function — unit-test each against a real failed artifact.
Architecture: build the hybrid now, stop debating. Plain won 8/12 and is simpler. Take plain, bolt on the checks as tools plus a hard exit gate ("measured value + margin for every HARD requirement before done"); drop phase restarts and LLM self-review. ~1 day of porting.
Testing (~60 VM-hours): one A/B, plain+gates vs strong-fixed, 29 tasks × 2 runs each ≈ 40h. Accept the winner if it leads by >~3 points mean; otherwise ship plain (simpler). Leaves ~10h for one frozen run before Dec 13, ~10h buffer. No 3-task tests.
Declared model: real risk is breakage. Run 5 tasks on a second free model from a different family; harden the adapter (tolerant tool-call parsing, retries, timeouts, context cap, per-task cost ceiling). Declare Gemini 4 Neon; fall back to Hydrogen if cost makes it an outlier. Decide by Dec 11.
Writeup: only existing/scheduled experiments: 3-way on 13 tasks, forensics bug list with before/after replays, the 29×2 A/B with error bars, the portability run, cost per task.

**Response B:**
The fatal flaw: you are tuning a harness on GLM Flash for a contest decided by a model you have never run.
1. You're below the baseline. Minimal Terminus-2 scored 0.273 on your dev model; strong 0.259, s29a 0.241. Plain won 8/12. Paper: harness moves a strong model ~3 points. Strong mode's phases, flood, keep-best are complexity that produced most zeros. Drop it; ship a thin loop with deterministic checks as tools/gates — least likely to break on an untested model.
2. Budget allows one real experiment (60h ≈ 6 runs; a proper A/B is 4). Don't A/B individual fixes: fix the known bugs (stubs, watchdog, placeholder regex, template shape, register precision cap) as correctness bugs with unit tests. Then one paired 29×2 thin vs old, and stop.
3. Stage 2 is where you can fail outright: timeouts, stall thresholds, context budgets, tool-call parsing, token caps are tuned to GLM. Make thresholds scale with the model; fail soft. Also, "top 3 by score among frontier entries" is your interpretation, not quoted rule text; at $13-17/task × 56 × 3, Opus may lose to Hydrogen on cost. Get the rule text in writing before choosing.
4. Stage 1 is the gate you can lose. Cross-model is 15 points and you have no cross-model evidence: get it from free models (another NVIDIA model, Gemma) and report it.
5. NVIDIA data-terms is unresolved: if bad, every artifact is unusable. Resolve before Dec 13.

**Response C:**
The prize sits in G, not p. Score = 0.4p + 0.6·G·O', and Opus fully meets hard requirements on only 41% of items — the biggest lever is turning hard compliance from luck into a guarantee, model-independently. The paper's 3-point spread measured harnesses that don't attack G.
1. Architecture: thin plain loop with forensics as deterministic tools it must pass (stub/placeholder incl. "[_____]", template shape, early graded-script runs, 30-min forced draft, register after design with precision guard, done-gate requiring measured value + margin per hard requirement). These gates help more on a stronger model; scores well past 0.5 possible.
2. Model: Gemini 4 Hydrogen — widest board range (0.29-0.44) means the harness matters most there; ~1/10 of Opus per token; claim score and cost.
3. Writeup: lead with forensics — most zeros were harness failures, with a taxonomy. Cross-model: same harness on GLM and one more free model; report if lift is biggest on the weaker model.
4. Testing: no feature A/Bs; two 29-task runs of the final harness; spare hours for the second-model run.

**Response D:**
You're asking the wrong question: the contest is decided by Stage 1 (a human-judged writeup; reach top ~100) and in Stage 2 mostly by the declared model (harness ~3 points; Neon 0.507 vs GLM ~0.25 — model choice matters ~80x more than any harness change you can measure with ±15 noise). The highest scorer is always on the frontier, and prizes rank frontier entries by score, so declare the strongest model (Neon if cost acceptable).
Zeros come from G (missed hard requirement, voided register, stub, crashed grader): model-independent, the one harness gain that transfers.
Architecture: thin single loop; deterministic non-LLM tools/gates (watchdog, 30-min draft, stub/placeholder incl. "[_____]", template shape, early graded-script runs, register after design capped for precision ≥0.6); remove keep-best.
Testing: stop A/B for score; use VM hours to find what breaks: zero rate falls, no false gate firings; run on a second free model family to catch tool-format/parsing breakage = cross-model evidence.
Writeup: forensics mapping zeros to G failures and which gate removes each; thin vs phased; cross-model run; cost per task. Insight: hard-requirement compliance, not reasoning, decides scores.

**Response E:**
Reading cold: your elaborate harness hasn't shown it beats nothing special. Strong 0.259 vs plain 0.229 on 13 single runs with 15 points noise is not a result; plain won 8/12; HF's minimal harness got 0.273 — more than either. Paper: ~3 points between harnesses. Your forensics agree most zeros came from your machinery.
s29a was scored with the brief emptied: it measures a broken harness.
Stage 2 runs a model you've never touched: every phase restart and gate tuned on GLM is a new way to break; simple code travels better.
(2) Thin plain loop; checks as deterministic tools and one final gate; drop strong.
(1) 60h ≈ six runs: one honest comparison, not fix tests. Fix cheap certain bugs blind (stubs, watchdog, placeholder regex, template shape, register cap). Run the thin loop 29 × 2 and compare with HF 0.273.
(3) If prizes are top 3 by score on the frontier, the highest scorer is always on it: declare the strongest model (Neon). But verify the rule text yourself.
(4) The writeup is judged first: "our complex harness lost to a simple one, and here is why" is a real insight.
Also: judges won't know what p, G, O', "lv", "register flood" mean. Define everything.
