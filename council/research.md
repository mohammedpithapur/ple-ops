# Research brief: harness, variance, model choice (Dec 8 2026)

Public sources only. No PLE task content was sent anywhere.

## 1. Findings

**Reference numbers (hidden 56 tasks, 3 runs, highest effort).** The [ple-bench.com](https://ple-bench.com) native-harness scores are: Neon 0.507, Opus 5.5 0.483, Carbon 0.468, Hydrogen 0.401 (agy), and Gemini 3.8 Flash 0.275. SDs are 0.003-0.020. The per-harness mirror at [BenchLM](https://benchlm.ai/benchmarks/ple-bench) gives score and $/task for each pair:
- Opus 5.5: 46.4-48.6. OpenHands 48.6 at $14.87, Pi 47.2 at $13.35, Codex 46.4 at $37.62.
- Hydrogen: 29.1-43.7. Hermes 43.7 at $7.74, Claude Code 43.0 at **$4.79**, Pi 38.8 at $4.01, Codex/OpenHands about 29 at $18-21. Hydrogen is very sensitive to the harness.
- Gemini 3.8 Flash: 17.4-28.2 at $2.4-3.6.
- GLM-5.2: 21.8-25.0 at $10.8-15.5. Hydrogen beats it on both score and cost.
- gpt-oss-120b: 3.7-4.6 at about $0.14. Gemma 4 26B: 0.7-4.5 at $0.2-0.6. **Both sit far below the 0.138 prize floor in every harness.** [Artificial Analysis](https://artificialanalysis.ai/models/comparisons/gemini-4-hydrogen-vs-gpt-oss-120b) puts gpt-oss-120b at 0% on Terminal-Bench 4.1, against 55-56% for Hydrogen.

**The harness matters much more for weak models.** In the [Hugging Face "agent evals on the Hub"](https://huggingface.co/blog/agent-evals-on-the-hub) study (29 dev tasks, 3 attempts), GLM-5.3-Flash scored 0.273 with Terminus-2 and 0.152 with Codex. Terminus-2 was better on 24 of 29 tasks. Cost was $1.8-2.1/task with a median agent time of 32 min. Under Codex, GLM stopped early (median 4.4 min) and wrote a summary in place of the work. Terminus-2 has a 150-turn cap: capped runs often submitted nothing, and Inkling-Mini hit the cap in 42 of 87 runs. Single attempts on one task ranged from 0.14 to 0.61. Means over 3 attempts were stable to about ±0.015, but a different task set moves them by about ±0.08. For strong models the PLE paper reports a median harness spread of only 3 points. Off PLE, the harness gaps are large:
- On Terminal-Bench 2.0, Opus 4.6 scores 58.0% with Claude Code and 81.8% with ForgeCode ([note](https://qepo17.pages.dev/til/2026-04-02-terminal-bench-harness-gap)).
- On SWE-bench, minimal mini-SWE-agent beats SWE-agent+tools on Opus 4.x (76.8 vs 73.2) but trails OpenHands on Sonnet 4 ([survey](https://arxiv.org/pdf/2606.20683)).
- A source study of 11 harnesses finds that loop sophistication "does not predict benchmark performance" ([2609.00006](https://arxiv.org/pdf/2609.00006)).
- Over 52k trajectories, failures belong to the model-harness pair. Valid completion should be reported separately from score ([2610.32483](https://arxiv.org/pdf/2610.32483)).

**Long-horizon failure modes.**
- [LH-Terminal-Bench 2.0](https://arxiv.org/pdf/2610.14146) (Terminus-2, xhigh effort): 92% of completion claims come from runs that never pass. GLM-5.3 makes its first claim only after about 1.5-2.5 h. Repeated commands go with low reward. Mean reward rises from 0.29 at 30 min to 0.43 at the end, and 42% of solves come after the first hour. Regression below an earlier checkpoint is rare.
- [EngiWorld](https://arxiv.org/pdf/2609.37686): 49% of failures are "declared completion" with broken artifacts, and 45% are turn limits. Failed runs use 1.7-4x more turns.
- [Dependable agents](https://arxiv.org/pdf/2611.13254) asked which controls would have reached the root fault in 95 failed runs. An independent judge would have reached 74%, a fixed task contract 67%, stall rules 40%, tests 21%, and checkpoint/restore **1%**. Faults enter early, at a median of 18% of the run.

**Monitors and verifiers that worked.**
- [LIVEPLAN](https://arxiv.org/pdf/2608.06701) uses a deterministic rule monitor (loops, same-phase stagnation, skipped validation) plus a one-shot LLM advisor. It added +5 to +15 points on SWE-bench (average +9.9), with the larger gains on weaker models, at about $0.08 per instance. Re-planning baselines sometimes did worse than doing nothing.
- [CAD silent failures](https://arxiv.org/pdf/2611.10063) required the agent to see its own measurements before claiming done ("measure-then-claim"). Silent failures fell from 14.1% to 3.2% and success rose from 64% to 78%. A planner-coder-checker split did not raise success.
- [Self-evaluation bias](https://arxiv.org/pdf/2607.25152): in-band LLM judges accepted 44-56% of regressions. An out-of-band gate that accepts only real improvements did not.
- Best-of-N: best-of-4 beat mean-of-4 in all 76 configurations ([2610.32483](https://arxiv.org/pdf/2610.32483)). A trained 4B selector raised Terminal-Bench 2.0 from 81.8% to 90.2% ([Scout](https://arxiv.org/pdf/2609.17930)). Gains flatten after k=8, and selection helps only when the selection signal matches the objective ([2605.14163](https://www.alphaxiv.org/abs/2605.14163.md)).

**Time budget.** Injecting time into the prompt improves adherence to the deadline but not productivity: agents pad the remaining time with repeated actions ([NeurIPS 2026](https://neurips.cc/virtual/2026/170689), [AgentTime](https://arxiv.org/pdf/2610.09944)).

**API grounding.** On rarely used APIs, GPT-4o makes valid calls only 38.6% of the time. Adding the API *specification* (name plus required and optional arguments) lifts validity from 41.8% to 86.8%. Poor retrieval hurts common APIs, so retrieve only when the API name is unknown ([2407.09726](https://arxiv.org/html/2407.09726v1)). Text2BIM wraps the IFC API in 26 pretested tool functions and runs a checker-fix loop capped at 3 tries ([2408.08054](https://arxiv.org/html/2408.08054)). [MCP4IFC](https://arxiv.org/html/2511.05533v1) uses wrappers, retrieval over IfcOpenShell docs, and a sandbox that returns errors to the model.

**gpt-oss-120b quirks.** The model needs Harmony-format serving, and its chain of thought must be passed back between tool calls in a `reasoning` field ([OpenAI](https://developers.openai.com/cookbook/articles/gpt-oss/verifying-implementations)). Responses can come back empty, with no content and no tool_calls, because the call landed in the analysis channel. The fix is to retry or parse it out ([thread](https://forum.langchain.com/t/gpt-oss-120b-tool-calling-issue-empty-content-and-tool-calls-in-response/5067)). Results depend on the harness version ([mini-swe-agent #798](https://github.com/SWE-agent/mini-swe-agent/issues/798)).

**EngDesign** ([2509.16204](https://arxiv.org/html/2509.16204v2)). Domain-knowledge errors and constraint violations cause 55-67% of failures; computation errors cause at most 9%. Simulator feedback over 10 rounds raised o3 to about 60%.

## 2. Ranked interventions (for GLM dev, then the submission model)

| # | Intervention | Expected effect | Cost | Evidence | A/B? |
|---|---|---|---|---|---|
| 1 | **Thin base loop** (Terminus-2-like: one shell tool, no fixed phases). Keep our checks as *tools/gates*, not phases. Turn cap well above 150, or none. | Close the gap from 0.24 to at least 0.273 on GLM; on Opus, protects against the pipeline holding the model back | lower | Strong (HF 24/29; our plain loop won 8/12) | Yes: 29 tasks x 2 runs, strong vs thin+nets |
| 2 | **Early commit / anytime deliverable**: the harness requires a complete, valid draft of every required file by about 25-30 min, then improves it in place. Keep the last *valid* version (with the content-size guard). Never end with the starter stub. | Fewer zeros. Paper: 25.3% of zero runs had no gradable deliverable; this fixes "reading paralysis". Mean +2-4 pts, lower variance | about 0 | Strong (paper zero split; LH-TB dense progress; EngiWorld) | Yes |
| 3 | **Deterministic non-progress monitor + one-line advice**: no deliverable write in N min, the same command or error 3 times, long reading streaks. Reject "done" when files are missing. | +3-10 on weak models (LIVEPLAN), less on Opus | under $0.1/task | Medium-strong (SWE domain) | Yes: count fires vs outcome first (our watchdog fired on 16 of 19 tasks) |
| 4 | **Measure-then-claim external gate**: the agent may finish only after `checks.py` prints a measured value and margin for every [HARD] row. The gate is code, not LLM self-review. | Targets the 41% hard-compliance and near-miss losses | small | Medium (CAD study; mirage study) | Yes |
| 5 | **API grounding pack**: signature cards for ifcopenshell.api / ezdxf / openpyxl / python-docx, a pretested helper wrapper (keyword args, unit setup), an import-time self-test, and a scale/units check (we already have one). | Removes crash-zeros and 1000x scale zeros on IFC/DXF tasks | 1-2k tokens | Strong on API validity | Unit tests plus 6 IFC tasks |
| 6 | **Register coverage**: keep the final scan that floods register candidates, with the precision cap | +0.01 mean (our offline replay) | small | Our data | Done; keep |
| 7 | **Best-of-2 inside the 6 h budget**, selected by deterministic checks | Lower variance, about +2-5 | doubles cost | Medium; the selector must be external | Only if the model is cheap; hurts Pareto for Opus |
| 8 | Time reminders | about 0 | 0 | Negative for productivity | No |
| - | **Drop**: multi-phase pipeline, LLM self-review loops, checkpoint/rollback as a fix for quality (it reaches 1% of faults, and our rollback bug restored a skeleton) | | | | |

## 3. Which model to submit with

- **gpt-oss-120b and Gemma 4 26B** reach 0.7-4.6 in all 7 reference harnesses, which is 3x below the 0.138 prize floor. They are off the table, whatever their price.
- **GLM-5.2** (25%, $11-15) and **3.8 Flash** (27%, $2.5) cannot win. The prizes go to the *top 3 by score* among Pareto entries, and every higher-scoring entry that is not beaten by a cheaper one also sits on the frontier.
- **Opus 5.5** (46-49, $13-17) has a flat harness spread, so it is low-risk for an untested harness, and the proxy pins its highest effort. This is the default pick.
- **Gemini 4 Neon** ($3/$15, listed in thread 760764) is the top reference model (0.507; 45-52.5 across harnesses). Its per-token price is about 25% below Opus. Risk: the gateway maps xhigh to high for Gemini 4 (thread 763920), and the reference ran XHIGH. Treat this pick as a hypothesis.
- **Hydrogen** gives the best score per dollar (43 at $4.8 with Claude Code), but its harness sensitivity (29-44) is large. It is the right pick only if we can test our harness on it.
- **Recommendation:** Opus 5.5 with the thin base loop plus #2-#5. The cost side of the plot then comes from the thin loop. Re-decide if `kaggle b auth` credits (thread 762866) let us run 3-5 dev tasks on Neon or Hydrogen.

## 4. What to measure for the writeup

1. Paired per-task means over at least 2 runs, with SD and the per-task range, plus pass@k and pass^k. A 3-task A/B is noise: single runs vary from 0.14 to 0.61 and our own lv results were 0.796 vs 0.250. Report the number of runs and the minimum detectable effect.
2. Zero-run breakdown, with the score each cause costs: no deliverable, invalid file or crash, scale error, hard fail, register, infra. Show it before and after each intervention (Figure 3).
3. Time to the first valid deliverable, and the share of runs still holding the starter stub at 30, 60 and 120 min.
4. How often each mechanism fires and its outcome: watchdog, gate rejects, API self-test catches. Each fire should be judged against the result it led to.
5. Tokens, wall time, and $/task at the fixed price table for each model, set against HF's external GLM-5.3-Flash baselines (Terminus-2 0.273 at about $2, Codex 0.152) and the ple-bench reference points (Figure 2).
6. Cross-model: GLM-5.3-Flash vs a second model on all 29 tasks with the same harness. State which model and which judge produced the artifacts.
