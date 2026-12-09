# Council Verdict: PLE Harness, Dec 10-13

## Where the Council Agrees
- **Build on a smaller base.** Every advisor wants REGFLOOD, FLOODNOTE, EARLYGAP, EARLYGATE, GATEMORE and HARDBIND removed. They add complexity, and the data does not show them helping.
- **Fix the plumbing bugs before anything else.** Two bugs are cheap and general. The finish=length empty turns waste up to 2.5 h on 9 of 12 tasks. The data hall has no connectivity check. The files/format gate stays, because it took frame from 0 to .35.
- **G is the real lever.** 60% of the score sits behind a gate you almost never pass. One task reaching G=1 outweighs any gain in p.
- **The mean score cannot judge a change.** With noise this large (.807 vs .280 on the same task), judge each change by what it does: zeros removed, empty turns left, trials reaching G=1, zip written.
- **Dec 20 holds only proven changes.**
- **Credits are the bottleneck, not code.** No advisor disputes the Outsider and Contrarian on this.

## Where the Council Clashes
**Contrarian vs Expansionist.** The Expansionist's typed constraint compiler has real upside. A cheap model that reaches G=1 more often wins on cost, and the forensics are prize-grade writeup material. But all five reviews flagged the same flaw: the compiler checks only rows in the register, and about 117 hard requirements never get there. The Contrarian's objection also holds. A checker in the same context shares the builder's misreading, which is how 2,985 vs 15,453 kgal happened. **Ruling:** keep the Expansionist's deterministic pieces: text contains/forbids (113 failures, the cheapest win), catalogue membership and connectivity. Drop the compiler as a single engine. Credits come first, not on day 4.

**First Principles vs Executor.** First Principles says to skip the paired test, take plain as the base and spend the effort on a checker. That checker reads only the spec and the deliverable files, never the builder's reasoning. The Executor says to settle base vs. thin with an equal-budget test overnight. **Ruling:** both are partly right. An equal 3 h test removes the confound and costs one overnight, so run it. It will not separate the means, so read it by mechanism and pick the simpler loop on a tie, as the Outsider says. First Principles has the best architectural idea. The spec-only checker answers the Contrarian. The Executor has the only schedule that fits one VM.

## Blind Spots the Council Caught
- **Cost was missing everywhere.** Thin costs about $8/task on 3.8 Flash and $16 on Neon. Plain uses about 2.5x the input tokens. Stage 2 runs 168 tasks and ranks on score vs cost, so "plain wins on p" may lose on cost. Measure tokens in every run.
- **No smoke test on a sponsored API.** Tool-call format, reasoning effort and output limits can differ there. A crash scores zero on every task.
- **The $300 Google trial covers Vertex Gemini, not Claude.** Without organizer credits you cannot test Opus, so you should not declare it.
- **Runs wait on the API, not the CPU.** You can probably run 2-3 tasks at once on the VM.
- **6 h per task allows 2-3 attempts.** An independent checker can pick the best one.
- **39 recompute mismatches** point to units and definitions. Make deliverables state them explicitly.
- **Open questions.** Does Stage 1 filter who reaches Stage 2? The writeup's jargon will not reach judges. Hold out some dev tasks against overfitting.

## The Recommendation
**Wed Dec 10.** Morning: apply for the Google trial and email organizers for credits. Put the six steps behind flags, all off. Fix finish=length: keep the reasoning tail, lower effort, demand a tool call, fire the gate early. Add the deterministic required/forbidden text check and the connectivity check. Test 2-3 tasks running at once. Evening: run plain vs minimal thin at 3 h on the same 12 tasks, overnight, logging tokens.

**Thu Dec 11.** Choose the base by mechanism, and the simpler loop on a tie. Add explicit units and definitions, the ~3% capacity margin and explicit determinations. If the trial is live, smoke-test 3 tasks on 3.8 Flash and Neon. Overnight: a 6 h run on lv, frame, data-hall, data-center and 2 controls.

**Fri Dec 12.** Build the spec-only, fresh-context checker. It extracts HARD requirements from the spec and recomputes from the files. Run it with and without on the near-G tasks. Draft the writeup story in plain words.

**Sat Dec 13.** Run a sponsored 12-task round if credits exist (~$100 on Flash). Otherwise run a GLM ablation round. Freeze the Dec 20 candidate.

**Dec 20 submission.** The chosen base, files/format gate, finish=length fix, connectivity check and text checks, plus any other change that showed a gain by mechanism. The spec-only checker and best-of-N attempts go in only if they proved themselves by Dec 13. Otherwise they target the Dec 27 freeze.

**Declared model.**
- **With credits or the trial:** run the same 3-4 tasks on 3.8 Flash and Neon. Pick by score per dollar, not raw score. Consider Opus only if organizer credits let you test it.
- **With nothing:** declare 3.8 Flash. It is cheapest on the axis Stage 2 ranks, and an untested frontier model gives you only risk. Say so honestly in the writeup.

**Writeup experiments:**
1. Failure taxonomy from the Dec 9 forensics, including "self-check passed but wrong".
2. Equal-budget plain vs thin.
3. Ablation for each fix, measured by mechanism.
4. 3 h vs 6 h scaling.
5. Tokens and cost per task.
6. Spec-only checker vs. in-context self-check.
7. GLM vs at least one sponsored model, for the cross-model points.

## The One Thing to Do First
Today, activate the Google Cloud trial and email the organizers for credits. Every other choice depends on a run with the model you will be judged on: which model to declare, the cross-model section, and whether thin helps at all. Credits take the longest to arrive.
