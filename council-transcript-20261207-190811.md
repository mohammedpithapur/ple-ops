# Council transcript 20261207-190811

## Original question (verbatim)
What are we doing about the zeros and less then 0.2 ones how are we going to improve them let's do one thing spin up as many agents as you want and do counciling, research, brainstorming, stratagysing which all the information you have and tell me the results when you are done

## Framed question
MATTER: Our plan for the next 5 days to maximise the chance of a top-3 prize in Kaggle's "Google - Agent Harness on Physical-Engineering's Last Exam" (PLE) hackathon.

Format: we submit an agent harness (GitHub repo + commit), dev-set artifacts for 29 public engineering tasks, and a 2,000-word writeup. Stage 1: humans judge the writeup (insight 25, engineering reasoning 25, cross-model generalisation 15, efficiency/scaling 20, clarity 15); top ~100 advance. Stage 2: organisers run our harness on 56 hidden tasks (mechanical 23, electrical 18, civil 9, structural 6) with ONE sponsored model we declare, 3 runs each; prizes for the top entries on the score-vs-cost Pareto frontier (research reading: top 3 by score among frontier entries). Dates: code freeze Dec 13, submission Dec 20, deadline Jan 5. Scoring per item: 0.4p + 0.6·G·O'; one failed or unregistered HARD requirement zeroes G; a constraint register (doc, clause, requirement, value) must list requirements; precision floor 0.6 voids the register.

Team: one student + an AI agent; no money (Azure student credit ~6,000 INR ≈ 170 VM-hours max, ~60 planned; 10 tasks at a time; a 29-task run ≈ 8-10 h). Dev model: GLM 5.3 Flash via a free NVIDIA API (data-terms question pending with hosts). We cannot run any sponsored model; artifacts from a non-listed dev model are allowed if documented (staff ruling).

Results so far (single runs, ~15-point per-task noise): 3-way on 13 tasks: strong mode (phased: understand -> deliver -> rubric review -> gate -> gate-fix; register flood; keep-best) mean 0.259 paired, 12/13 non-zero; plain single-loop agent 0.229, won 8 of 12 tasks; old pipeline 0.182. Latest 29-task strong run (s29a, ongoing): 19 graded, mean 0.241, 5 zeros. External bars: Hugging Face measured GLM-5.3-Flash at 0.273 with the minimal Terminus-2 harness (29 tasks x 3 runs). Reference board (ple-bench.com): Gemini 4 Neon 0.507, Opus 5.5 0.46-0.49 ($13-17/task at $4/$20 per M tokens), Gemini 4 Hydrogen 0.29-0.44 ($1.50/$7.50), Gemini 3.8 Flash 0.17-0.28, GLM-5.2 0.22-0.25, gpt-oss-120b ~0.04, Gemma 4 26B ~0.01-0.05. The PLE paper: harness spread for a fixed strong model is small (median 3 points); Opus fully meets hard requirements on only 41% of items.

Forensics tonight (4 reports) found mostly HARNESS bugs behind zeros/low scores: (a) a regression I introduced emptied the requirements brief in every s29a task (lv 0.796 -> 0.250) — already fixed; (b) starter stub files counted as delivered; no stall watchdog in strong mode's deliver phase (100+ min with no file on 2 tasks); no write-now step; (c) graded-script crashes surface only at the final gate; (d) register flood voided a register (precision 0.479); (e) keep-best keeps bigger packages with more defects; placeholder check misses "[_____]"; no template-shape check (JSON dict crashed a grader); (f) plain wins mostly via its own register rows written after the design and one continuous conversation (no phase restarts). Research: thin loop + deterministic monitors/gates, forced early complete draft by ~30 min, API signature cards, "measured value and margin for every hard requirement before done"; drop LLM self-review loops; A/B needs 29 tasks x 2 runs because 3-task tests are noise.

Evidence files (read as needed): /home/claude/ple-ops/council/forensics_ifc.md, forensics_structural.md, forensics_elecmech.md, research.md; /home/claude/ple-ops/paper_notes.md; /home/claude/ple-ops/kaggle_discussions.md.

QUESTIONS: (1) Which fixes, in what order, within ~60 VM-hours, and how to test them given the noise? (2) Architecture: keep strong mode, move to a thin plain loop with our checks as tools/gates, or a hybrid? (3) Which sponsored model to declare for Stage 2, given we can't test any of them? (4) What experiments must the writeup contain?
Constraints: no rule-bending, no task-specific hacks, no reading graders/answers at run time.
STAKES: a $250k first prize; realistic goal top-3; failure modes are wasting the remaining budget on noisy tests or submitting a harness that breaks on the declared model in Stage 2 (no troubleshooting between stages).


## Advisor responses

### The Contrarian
The fatal flaw: you are tuning a harness on GLM Flash for a contest decided by a model you have never run.
1. You're below the baseline. Minimal Terminus-2 scored 0.273 on your dev model; strong 0.259, s29a 0.241. Plain won 8/12. Paper: harness moves a strong model ~3 points. Strong mode's phases, flood, keep-best are complexity that produced most zeros. Drop it; ship a thin loop with deterministic checks as tools/gates — least likely to break on an untested model.
2. Budget allows one real experiment (60h ≈ 6 runs; a proper A/B is 4). Don't A/B individual fixes: fix the known bugs (stubs, watchdog, placeholder regex, template shape, register precision cap) as correctness bugs with unit tests. Then one paired 29×2 thin vs old, and stop.
3. Stage 2 is where you can fail outright: timeouts, stall thresholds, context budgets, tool-call parsing, token caps are tuned to GLM. Make thresholds scale with the model; fail soft. Also, "top 3 by score among frontier entries" is your interpretation, not quoted rule text; at $13-17/task × 56 × 3, Opus may lose to Hydrogen on cost. Get the rule text in writing before choosing.
4. Stage 1 is the gate you can lose. Cross-model is 15 points and you have no cross-model evidence: get it from free models (another NVIDIA model, Gemma) and report it.
5. NVIDIA data-terms is unresolved: if bad, every artifact is unusable. Resolve before Dec 13.

### The First Principles Thinker
You're asking the wrong question: the contest is decided by Stage 1 (a human-judged writeup; reach top ~100) and in Stage 2 mostly by the declared model (harness ~3 points; Neon 0.507 vs GLM ~0.25 — model choice matters ~80x more than any harness change you can measure with ±15 noise). The highest scorer is always on the frontier, and prizes rank frontier entries by score, so declare the strongest model (Neon if cost acceptable).
Zeros come from G (missed hard requirement, voided register, stub, crashed grader): model-independent, the one harness gain that transfers.
Architecture: thin single loop; deterministic non-LLM tools/gates (watchdog, 30-min draft, stub/placeholder incl. "[_____]", template shape, early graded-script runs, register after design capped for precision ≥0.6); remove keep-best.
Testing: stop A/B for score; use VM hours to find what breaks: zero rate falls, no false gate firings; run on a second free model family to catch tool-format/parsing breakage = cross-model evidence.
Writeup: forensics mapping zeros to G failures and which gate removes each; thin vs phased; cross-model run; cost per task. Insight: hard-requirement compliance, not reasoning, decides scores.

### The Expansionist
The prize sits in G, not p. Score = 0.4p + 0.6·G·O', and Opus fully meets hard requirements on only 41% of items — the biggest lever is turning hard compliance from luck into a guarantee, model-independently. The paper's 3-point spread measured harnesses that don't attack G.
1. Architecture: thin plain loop with forensics as deterministic tools it must pass (stub/placeholder incl. "[_____]", template shape, early graded-script runs, 30-min forced draft, register after design with precision guard, done-gate requiring measured value + margin per hard requirement). These gates help more on a stronger model; scores well past 0.5 possible.
2. Model: Gemini 4 Hydrogen — widest board range (0.29-0.44) means the harness matters most there; ~1/10 of Opus per token; claim score and cost.
3. Writeup: lead with forensics — most zeros were harness failures, with a taxonomy. Cross-model: same harness on GLM and one more free model; report if lift is biggest on the weaker model.
4. Testing: no feature A/Bs; two 29-task runs of the final harness; spare hours for the second-model run.

### The Outsider
Reading cold: your elaborate harness hasn't shown it beats nothing special. Strong 0.259 vs plain 0.229 on 13 single runs with 15 points noise is not a result; plain won 8/12; HF's minimal harness got 0.273 — more than either. Paper: ~3 points between harnesses. Your forensics agree most zeros came from your machinery.
s29a was scored with the brief emptied: it measures a broken harness.
Stage 2 runs a model you've never touched: every phase restart and gate tuned on GLM is a new way to break; simple code travels better.
(2) Thin plain loop; checks as deterministic tools and one final gate; drop strong.
(1) 60h ≈ six runs: one honest comparison, not fix tests. Fix cheap certain bugs blind (stubs, watchdog, placeholder regex, template shape, register cap). Run the thin loop 29 × 2 and compare with HF 0.273.
(3) If prizes are top 3 by score on the frontier, the highest scorer is always on it: declare the strongest model (Neon). But verify the rule text yourself.
(4) The writeup is judged first: "our complex harness lost to a simple one, and here is why" is a real insight.
Also: judges won't know what p, G, O', "lv", "register flood" mean. Define everything.

### The Executor
The s29a run is a poisoned baseline (requirements-brief regression in every task) — stop it now and save the VM-hours.
Monday (zero VM-hours): fix the deterministic bugs, verify offline by replaying saved s29a/3-way artifacts — no live runs. 1. Stub files never count as delivered; placeholder regex catches "[_____]"; template-shape check (dict-vs-list fails pre-grader). 2. Stall watchdog: no file written by minute 25 -> forced "write complete draft now." 3. Smoke-run graded scripts after the first draft, not just at the final gate. 4. Register precision cap: only rows with a quoted clause + value; a simple precision check that keeps it well above 0.6. 5. Keep-best picks fewest defects, not biggest package. Each is a pure function — unit-test each against a real failed artifact.
Architecture: build the hybrid now, stop debating. Plain won 8/12 and is simpler. Take plain, bolt on the checks as tools plus a hard exit gate ("measured value + margin for every HARD requirement before done"); drop phase restarts and LLM self-review. ~1 day of porting.
Testing (~60 VM-hours): one A/B, plain+gates vs strong-fixed, 29 tasks × 2 runs each ≈ 40h. Accept the winner if it leads by >~3 points mean; otherwise ship plain (simpler). Leaves ~10h for one frozen run before Dec 13, ~10h buffer. No 3-task tests.
Declared model: real risk is breakage. Run 5 tasks on a second free model from a different family; harden the adapter (tolerant tool-call parsing, retries, timeouts, context cap, per-task cost ceiling). Declare Gemini 4 Neon; fall back to Hydrogen if cost makes it an outlier. Decide by Dec 11.
Writeup: only existing/scheduled experiments: 3-way on 13 tasks, forensics bug list with before/after replays, the 29×2 A/B with error bars, the portability run, cost per task.

## Peer reviews
Reviewer 1: Strongest A (only executable schedule: stops poisoned s29a, offline replay of pure-function fixes, budget math 40/10/10, >3-pt rule, Neon by Dec 11, adapter hardening). B close second (NVIDIA data terms, model-scaled thresholds). Biggest blind spot C (Hydrogen on unsupported 'harness matters most' logic; no Stage 2 breakage plan; 'well past 0.5' unsupported; no comparison). D's '80x' arithmetic wrong. All missed: clean-machine install test of repo/commit in organisers' env (deps, endpoint config, rate limits, concurrency); weighting by hidden domain mix (mech 23, elec 18, civil 9, struct 6); gate/forced-draft turns raise cost on pricey models (cap retries); no time booked for the writeup.
Reviewer 2: Strongest A; merge B's flags (data terms; prize rule is our reading). Blind spot C (reversed argument; ignores top scorer always on frontier; no breakage plan; no budget; no data terms). D: Neon vs GLM ~25 pts = ~8x harness spread, not 80x. All missed: register RECALL vs precision (unregistered HARD zeroes G; a tight cap trades void for misses: recall needs its own gate/measurement); unknown Stage 2 wall-clock/token limits (watchdog timings tuned to GLM may be wrong); writeup time; dev-set overfitting, check gates by discipline.
Reviewer 3: Strongest A; D sharpest insight (zeros from G, model-independent) but no schedule. Blind spot C. All missed: calendar time (29x2 ≈ 36-40 h back-to-back + ~1 day porting barely fits before Dec 13); measure turns/tokens per task now to project Stage 2 cost/Pareto; dev-set overfitting / false gate firings on hidden formats; Stage 2 runs each task 3x: variance and zero rate matter as much as mean.
Reviewer 4: Strongest A, but a 3-pt threshold on 29x2 with 15-pt per-task noise is near the noise floor; choose by zero rate, not mean alone. Blind spot C (range reflects variance; no Stage 2 breakage plan; no data terms; no controlled comparison). All missed: overfitting (fixes from forensics on the same 29 tasks that test them; no hold-out); cost projection (tokens/task thin vs strong); gate termination (done-gate needs a max retry count and a fallback that still submits).
Reviewer 5: Strongest A; B close second (data terms; prize rule unverified). Blind spot C (also skips data terms, rule check, jargon). All missed: guarding against another silent regression (cheap end-to-end canaries before freeze: brief non-empty, register has rows); projecting cost on the declared model (log tokens per task on GLM; gate retry limits); hidden-task mix vs dev mix.


## Anonymization map
Response A -> The Executor
Response B -> The Contrarian
Response C -> The Expansionist
Response D -> The First Principles Thinker
Response E -> The Outsider

## Chairman's synthesis
## Where the Council Agrees
- Architecture: a thin single-conversation loop with deterministic checks. All five reject strong mode's phases, restarts, LLM self-review and keep-best. Plain won 8/12; Hugging Face's minimal Terminus-2 scored 0.273, above both our modes; forensics show plain wins via its own register rows and one continuous context.
- Fix the known bugs as correctness bugs with unit tests, not A/B tests: stubs counted as delivered, "[_____]" placeholders, template shape, a watchdog keyed to real deliverable changes, graded-script dry run after the first draft, forced complete draft by ~30 min, register precision, a done-gate that needs a measured value and margin for every HARD row.
- No 3-task tests (single runs vary ~15 points per task); only 29-task runs count.
- Stage 1 decides whether we play Stage 2. Lead the writeup with the forensics: most zeros came from the harness, not the model's reasoning.

## Where the Council Clashes
- Contrarian vs Expansionist: the Expansionist wanted Hydrogen ("harness matters most there"); every reviewer rejected it. The Contrarian is right that the Stage 2 risk is breakage and that "top 3 by score among frontier entries" is our reading, not quoted rule text. The Expansionist keeps one point: hard compliance (G) is the lever that carries across models.
- First Principles vs Executor: the Executor wanted a 29x2 A/B of thin vs strong-fixed (~40 h). Ruling: drop the strong-fixed arm. The choice turns on Stage 2 portability, not a GLM gain at the noise floor. Spend those hours on portability and final artifacts. (First Principles' "80x" was wrong; it is ~8x, the point stands.)
- The Outsider: our complex harness has not yet beaten a simple one; say so plainly and define p, G, O', register and flood for the judges.

## Blind Spots the Council Caught
1. Register recall: one unregistered HARD requirement zeroes G; a tight precision cap trades a voided register for misses. Measure recall_hard and precision separately; the model's own rows after design bought recall, flood volume did not.
2. Gates need an exit: cap done-gate retries at 2-3, then submit; forced turns cost money on the declared model.
3. Silent regressions: canaries that fail loudly (brief > 0 lines, register has rows, deliverables differ from starters).
4. Stage 2 unknowns: wall-clock/token limits, clean-machine install, endpoint config, tool-call parsing, empty turns cut at the output limit.
5. Overfitting: gates come from the same 29 tasks they are tested on; count false firings per discipline (hidden set weighted to mechanical/electrical).
6. Calendar and writeup time must be booked explicitly.
7. Don't stop s29a: it saves ~3 VM-hours and is a free ablation (empty brief vs restored: lv 0.796 -> 0.250).
8. Ask whether `kaggle b auth` credits allow a few dev tasks on Neon/Opus: that would change the model decision.

## The Recommendation
- Dec 8: let s29a finish. Post forum questions (with the data-terms question): exact prize-ranking rule text; Stage 2 wall-clock/token limits; whether the gateway maps Neon xhigh to high; whether dev credits exist. Write fixes as pure functions with unit tests on real failed artifacts: starter hashing, placeholder regex, template shape, register reconcile (model rows after design; flood off/capped; exact document-ID matching), precision >= 0.6 guard with recall reported separately.
- Dec 9: port to the thin loop: one conversation, checks as tools, watchdog on deliverable changes, graded-script dry run after first draft, 30-min forced draft, done-gate with retry cap and submit fallback, canaries, model-scaled timeouts, tolerant tool-call parsing, empty-turn retry, per-task cost ceiling. Replay gates offline on s29a/3-way artifacts, then a ~3 VM-hour smoke run for breakage only.
- Dec 9 night - Dec 10: thin run 1 (29 tasks, ~10 h); fix crashes and false firings only; start run 2.
- Dec 11: analyse 29x2: zero rate and valid-completion first, then mean vs plain 0.229, strong 0.259, HF 0.273. Ship thin unless clearly worse (more zeros and mean < ~0.22), else revert to frozen strong-fixed. Portability pass on a second free model family (~10 h). Decide the model: default Opus 5.5 (flat harness spread 46-49 suits an untested harness; Neon's 2.4-pt lead is noise); Neon only if organisers confirm full effort and score ranking; Hydrogen only if the rule weights cost and we can test it. Log tokens/turns per task.
- Dec 12: harden the adapter for the declared model; clean-machine install from the exact commit; freeze-candidate 29-task run = submitted artifacts (must pass canaries).
- Dec 13: freeze and tag. Budget ~46 VM-hours (3 s29a + 3 smoke + 20 for 29x2 + 10 portability + 10 final), ~14 h buffer for a second frozen run (error bars).
- Dec 14-20: writeup only; submit Dec 18-19. Experiments: 3-way on 13 tasks; brief-regression ablation; zero-cause taxonomy before/after (offline replays); thin 29x2 with SD, per-task range, zero rate and minimum detectable effect; cross-model GLM vs second model; gate firings vs outcomes; tokens and cost per task with projection; honest limitation that strong was not re-run after fixes. Define every term; run the ple-writeup-rewrite skill.
- Data terms: if NVIDIA says no, every artifact is at risk; have a fallback free dev model by Dec 11.

## The One Thing to Do First
Today, before any coding, post the forum questions (prize-ranking text, Stage 2 limits, Neon effort mapping, dev credits). The answers decide the declared model by Dec 11, and the forum is the one part of the plan we cannot speed up.

