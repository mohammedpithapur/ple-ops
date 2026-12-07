# Kaggle discussion review (Dec 7, 67 topics, sorted by published)
Deadline shown on Kaggle: Jan 6 2027 05:29 IST (= Jan 5 23:59 UTC).

## 761530 Model Pricing Clarification (staff, pinned) - FIXED price table for Pareto (won't change):
Gemini 4 Carbon $4/$20 (cached $0.20); Gemini 4 Neon $3/$15; Gemini 4 Hydrogen $1.50/$7.50; Gemini 4 Argon $4/$20; Gemini 3.8 Flash $1.50/$7.50 ($0.15 cached); Gemini 3.1 Pro preview $2/$12; Gemma 4 26B A4B $0.15/$0.60; Claude Opus 5.5 $4/$20 ($0.20 cached); gpt-oss-120b $0.09/$0.36; GLM 5.2 $1.40/$4.40 ($0.14 cached); Llama 4 Maverick $0.35/$1.15. (per 1M tokens in/out)
-> GLM 5.2 is a LISTED model. gpt-oss-120b is by far the cheapest listed model.

## 756603 Getting started: Discord exists (not monitored by staff); 4xL4 notebooks not available.

## 757453 Welcome (host Rujun Han) - key host answers in comments:
- Dataset term "won't expose to any model while evaluated" = turn OFF training/data-sharing toggles for the model APIs you use (host Arijit Ray). -> AI Studio free tier (trains on inputs, no opt-out) is NOT ok for task data.
- Harness tools/models must fit 2 CPU / 4 GB RAM. Input file types: paper p.10; dev set is representative.
- Arijit (17d ago): final submission AND artifact generation must use a LISTED model, but during dev it may be served by any provider/self-hosted; Google re-runs the same listed model via Google Cloud. Writeup may compare any models (encouraged).
- Arijit: Stage 2 dev re-run averages 3 runs with sanity checks.
- No free credits (volume). Use open models for dev.

## 757726 Sponsored credits? (host+staff)
- Staff Addison (25d ago): no GCP billing needed; artifacts may be generated with ANY local open-weight or API model, then set submission.yaml to one of the google-cloud models; manifest.json warning won't disqualify; note artifact model in writeup; make sure code supports the target model's API format.
- Local judge allowed (JUDGE_BASE_URL/JUDGE_MODEL); Google RE-SCORES committed artifacts with the official judge.
- Criterion 3 (cross-model) satisfied by comparing ANY two models on dev, incl. open/local.
- CONFLICT: Arijit (later, 17d) says artifacts must come from a listed model. Safest: generate final artifacts with a LISTED model served by any provider (GLM 5.2 or gpt-oss-120b via NVIDIA), declare the same in submission.yaml.

## 757883 teammate wanted (no info).
## 758084 AIODAM + DeepSeek V4.1 Flash on all 29: self-reported programmatic scores 0.7-1.0 BUT the agent could see verifier code and reference data (oracle leakage). hengck23 judged the artifacts with Opus 5.5: 25/29 measured, mean 0.81. Charles: official DeepSeek V4.1 Flash on PLE ~17/100; DeepSeek "writes its own code instead of using tools". -> Lesson: grader access inflates scores; our harness never reads truth/graders at run time (keep it that way, say so in the writeup). Repo: github.com/oxunjonuz/aiodam-ple-29-task-study (shows deliverable formats that score 1.0 on data-hall routing etc.: possible convention reference, but reading their solutions = reading oracle-derived answers; don't copy).
## 758388 Questions on free-tier APIs/Kaggle notebooks/judge: no answers.
## 759012 partial artifacts on 16 GB machine? no answer. (README: largest task + serve stack ~6 CPU / 16.25 GB.)
## 759101 organizers ship a template submission (Pi harness / Claude Opus 5.5) WITH 29-task dev artifacts; a writeup can be unsubmitted/edited/resubmitted before the deadline. No answers on freeze point.
## 759201 request for a pre-submission dry-run server (11 upvotes): no host answer. Mowriss: without billing, kit check stops at the model step and never prints "ready to submit" -> our dev/proxy.py (NVIDIA stand-in) solves exactly this; mention in writeup.
## 759266 Stage 2 cost questions (cache pricing, gateway metering, mean over 168 runs = 56 tasks x 3, frontier tolerance): no answer here (price table later fixed in 761530).
## 759277 hiding a submitted writeup: no answer (writeups may be publicly visible once submitted!).
## 759332 kit check without paid API (own-model labelled not ready); no host answer. No-logging requirement exists: harness must not log/retain task content (question whether evaluator trajectory files are ok).
## 759414 using per-constraint dev grader output offline to measure our verifier (harness never reads graders at run time): no host answer. (= what we do; disclose in writeup.)
## 759420 !!! COMPLIANCE RISK FOR US: running dev tasks on NVIDIA's free API catalog (build.nvidia.com), whose trial terms (s3.3) let NVIDIA collect prompts/outputs "to improve NVIDIA products and services, including AI models". Asker paused runs; NO host answer. Host's general rule (757453): turn off training/data-sharing toggles. Rule B.4(b): don't make Competition Data available to non-participants. -> We need an opt-out on NVIDIA or a host ruling; decision for the user.
## 759440 Overview vs kit docs/rules.md conflict on artifacts from a different model (rules.md Fair play: artifacts must come from the declared model_api; Overview: switching is OK if documented). manifest.json records the producing model. Stage 2 re-runs a sample of dev tasks live. No host ruling in thread (but see Arijit in 757453: listed model, any provider).
## 759620 !!! artifacts/<task>/trajectory.json holds the full task instruction + up to 20k chars per tool result (task file excerpts) -> publishing the repo with them may redistribute Competition Data. rules.md forbids hand-editing artifacts/. No host answer. -> before our repo is public/linked, decide: export without trajectories if the kit allows (check kit artifacts flags), else ask hosts.
## 760076 team-building (structural engineer). 760318 free credits for students? no answer.
## 760391 notebook "plain-English audit" (beginner EDA; nothing for us).
## 760403 developing on extra tasks (EngDesign, self-written tasks, dev-task variants with hand-adapted graders): no answer. AGENTS.md s11 in template: don't bypass network restrictions, inspect grading scripts, tamper with container; don't retain/share task contents.
## 760408 open questions (no answers): multiple models per harness? wrapping agent CLIs (Claude Agent SDK) at build time? trajectory.json in public repo? and an "HTTP 400 penalty" -> the rules count INVALID REQUESTS against the score: CHECK rules (our harness must not send malformed requests through the gateway). Price changes on 1 Dec / 1 Jan (later fixed by 761530).
## 760422 AI coding assistant reading dev files with training off: no answer (that is us; Anthropic API/claude.ai: check our data-use setting).
## 760588 / 760757 team-forming posts. 760757 says "Stage 1 writeup is a gate (top 100 advance)" (participant claim; verify on Overview).
## 760764 Gemini 4 Neon, Carbon, Hydrogen added to the sponsored list (staff). Late-added model artifacts question unanswered.
## 760841 Argon price doubled Dec 1 -> superseded by the fixed table (761530): Argon $4/$20.
## 760917 team "Call Me Cipher" posted repo github.com/givemehat/ple-harness (root-cause loop, deterministic replay); no results. 760946 compute question (no info). 761000 artifacts-model conflict again: no answer. 761007 off-topic spam (lasagna PR).
## 761017 "best practices?" no replies. 761085 Apple-silicon kit bug (verifier_image="task" tasks: data-hall routing x2, data-center-site-model; amd64/arm64 mismatch) - not relevant on our x86 VM; note --regrade only replays failed judge gradings. 761149 artifacts outside eval/run.py (no manifest.json -> warning): no answer; we use eval/run.py. 761193 "no evaluation system": submission is a Writeup, not a notebook.
## 761230 / 761482 free credentials? no answer (= none).
## 761330 Neon/Hydrogen/Carbon added (staff). !!! RESOLVES the artifacts question (staff Addison, 13d ago, the latest official word): artifacts may be generated with a cheaper or LOCAL model and model_api switched before committing; manifest.json warning won't disqualify. Must: (1) document in the writeup which model + judge generated artifacts vs the declared Stage 2 model_api; (2) verify the harness supports the target model's API format. No individual troubleshooting between Stage 1 and 2.
  -> Our GLM 5.3 Flash artifacts are OK if documented. The Stage-2 model path (google-cloud gateway, chosen model) must be tested by us.
## 761442 same question (answered by 761330).
## 761734 team building. 761786 credits? no answer.
## 762002 public ple-bench.com leaderboard lists REFERENCE harnesses (hermes, claude-code, agy, pi on Gemini 4 Neon); unknown whether they count in the Pareto frontier; cost axis = mean USD/task over 3 runs on 56 hidden tasks? no answer. -> check ple-bench.com for reference numbers per model (calibration for us).
## 762045 Amit_kumar: Gemini 3.8 Flash ~$2/task in his runs; uses Gemma 4 26B gguf locally. henry_loh: Gemini bans subscription proxies.
## 762225 scope of "don't expose data to a model while it's being evaluated": unanswered (host's answer elsewhere: turn off training toggles).
## 762866 !!! Kaggle accounts have an AI quota for Kaggle Benchmarks; Model Proxy credentials fetchable locally with `kaggle b auth` (since mid-2026). Asked whether PLE dev runs/judge may use it: UNANSWERED. Potential free route to sponsored models for calibration - only if hosts allow.
## 762910 harness pitfalls: 15/29 tasks set final_message: false (final message ignored; files at exact paths matter). 4 tasks (eor-review-corrections, foundation-strategy, frame-extension-method, lv-cable-sizing) list mirrored /filesystem/... AND /filesystem/filesystem/... deliverable paths -> CHECK our contract compiler writes/syncs both. Notebook: kaggle.com/code/monya1/pele-dev-set-audit-and-deterministic-verifiers.
## 762996 artifacts-model question again (answered by staff in 761330).
## 763461 AI Studio free tier (no opt-out) vs GCP trial (Vertex doesn't train): UNANSWERED -> keep the free-tier Gemini key unused for task data.
## 763782 same artifacts question; asks what the Stage 2 reproducibility re-run compares when artifacts came from another model: UNANSWERED.
## 763920 reference leaderboard ran Gemini 4 Neon/Hydrogen at thinking XHIGH (others HIGH); kit/model_proxy/effort_default.py maps xhigh/max -> high for Gemini 4 on chat-completions. Relevant if we pick a Gemini 4 model: send reasoning_effort explicitly; check gateway behaviour.
## 764058 a private entry repo must become PUBLIC at competition close (so the repo can stay private until then). trajectory.json + removing it = hand edit? unanswered. AI coding assistants reading dev files with training off: unanswered.
## 764097 data-hall-mep-routing grader inconsistencies (3 teams confirm): connectivity gate checks service entry at (200, 3359.8) mm while E-101/M-101 draw it at (0, 9900) from the SW corner (offset task: grader (200, 4910) vs drawn (0, 12470)); 16 in-aisle sprinkler heads drawn at +1890 are counted as clear_height violations (so drawing them as specified always costs). No host answer. -> Do NOT hack for it (no task-specific rules); note in writeup as a benchmark issue. Our data-hall zero was the 1000x scale bug anyway.
## 764151 11 sponsored models listed (Overview still says 8); same artifacts/reproducibility question: unanswered.
## 764206 multimodal inputs through model_api (image_url base64 / PDFs)? and bringing pure-Python wheels into the no-network task container (pip --no-index)? UNANSWERED. Relevant: our drawkit reads PNGs in code; the harness must not assume the Stage 2 model accepts images.
## 764567 bundling public external resources (local data, precomputed artifacts) into the harness: unanswered.
## 764713 "joke competition?" Charles: it's a hackathon; staff check the harness for reasonable architecture and generality before testing on the official bench. Rule C.8.d: disqualification for undermining legitimate operation (scoring exploits). -> keep the harness general; no task-specific hacks (our rule already).
## 764863 self-hosting the declared open-weight model (Gemma 4 26B QAT gguf via llama.cpp) for dev artifacts: unanswered (staff 761330 implies fine).
## 765062 self-hosting a listed open-weight model on a Kaggle Notebook GPU via encrypted tunnel; claims "an entry needs at least one dev task's artifacts produced with a google-cloud/<id> model" (CHECK this in the Overview/kit: if true, we need >=1 task run through a google-cloud model id, e.g. gpt-oss-120b or glm-5.2 served by NVIDIA under that name?). Unanswered.
## 765134 complaint: no starter notebook / domain utilities. 765148 task-image builds stall on some networks (OpenSSL 3.5 post-quantum ClientHello); fix: clamp TCP MSS 1200 via iptables in the Docker VM (not seen on our VM).
## 765149 local LiteLLM proxy HTTP 500 on every call (litellm 1.90 + FastAPI 0.165): pin fastapi<0.140; send one test request through the proxy before long runs (our smoke tests do this).
## 765184 Codespaces disk tips (containerd store). Not relevant.
## 765190 dsh-ple (DeepSeek Harness based) team seeks quota; rn8205: SINCE NOV 16 the GCP $300 trial can't be used for the Gemini platform / listed models -> the GCP trial would not have helped us anyway.
