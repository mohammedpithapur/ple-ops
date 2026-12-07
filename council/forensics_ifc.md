# Forensics: 3D/IFC/BIM tasks in s29a (strong, c5a1e97)

Evidence: 0235-autopsy, results 0226-0231, STATE.md, `c5a1e97:harness.py`/`serve.py` (`run_lean`). The autopsy files hold s29a only. Contrast from STATE: data-hall-mep-routing scored 0 in every arm because the model was written 1000x too small (fixed in c946b8f/b47d22e).

## 1. data-center-site-model: 0 (EXTRACTION_FAILED, `file:no_buildings`)

Timeline: understand 44 min → **0 chars** (understand+1: 9,891 chars in 4 min); `skeleton: []`; deliver 103 min → 102 chars, deliver+1 → 102 chars, with the gap naming only `/tmp/ple_work/build_model.py`; rubric-review 12 min; gate `[FORMAT] model.ifc ... missing IFCBUILDING, IFCBUILDINGSTOREY`; gate-fix 12 min of re-reading ("ran out of time before emitting the code artifacts"). Submitted: the task's own 1,098-byte starter (job 0230).

Root-cause chain:
1. **Harness bug: the harness does not see a starter file.** `model.ifc` already existed as the task's stub, so `SKELETON` skipped it (`if os.path.exists(p) and getsize(p) > 0: continue`) and never recorded its hash. `untouched()` only knows hashes in skeleton.json, so `missing()` and `files_complete()` counted the stub as delivered. The deliver milestone note ("a complete first version... should exist by now") and the incomplete-resume note both pointed at a scratch script, not the model.
2. **Harness bug: there is no watchdog in lean deliver.** `WRITING_PHASES = ("package","build","fix","write","scribe","gate-fix")` and `attempt()` arms the watchdog only if `name.startswith(WRITING_PHASES)`. "deliver" is not in the list, so in strong mode the main 103-min phase never got a nudge or a read lock. The fault is still on `strong` HEAD (line 1301). Also, `serve.Agent.watchdog()` resets `idle` on **any** `write_file`, including notes.md and scratch files, so a model that keeps writing notes never trips it.
3. **Harness gap: lean mode has no write-now or scribe step.** `run()` has `scribe_missing` and a `write-now` phase, but `run_lean` goes straight from deliver to rubric-review and gate.
4. **Phase order:** rubric-review (12 min) ran while the primary deliverable was a stub. The gate ran only after it.
5. **Model capability and time budget:** GLM spent about 150 of 180 min reading and "locking design arithmetic" (17 HARD rows) without one write of the model. This is the old reading paralysis.

Classification: mainly a **harness bug** (points 1-4), plus model capability.

## 2. data-hall-mep-routing-offset: 0 (ERR_EXEC)

Timeline: understand 44 min; skeleton `reconciliation.json` = `{}`; deliver 112 min → 583-line `output/solution.py`, no `model.ifc`. The grader runs the script, which crashes at `f.createIfcBuildingStorey(guid, oh, "Level 0 - Hall FF", None, None, ...)` (11 positional arguments; IFC4 takes 10). The gate listed `[MISSING] model.ifc` and `[MISSING] reconciliation.json` first, the crash further down. In gate-fix (25 min) the transcript shows two `sed` reads, `13:32:32 (empty turn)`, end 13:43:22: two turns of about 11 min each with no visible output. The final message names the one-line fix, "not applied before time expired".

Root-cause chain:
1. **Model capability:** a positional-argument IFC constructor bug, and the script was written late and not run to completion inside deliver.
2. **Harness gap: no graded-script dry run during deliver.** `dry_runs()` runs only in `gate()`. Inside deliver, `files_complete()` said "model.ifc missing" but never ran the script, so the model never saw the traceback during its 112 min.
3. **Harness gap: defect ordering.** The symptom (`[MISSING] model.ifc`) came before the cause (the crash). Lean gate-fix passes every defect without `hard_first`, and nothing links "X missing" to "the script that writes X crashes".
4. **Possible harness gap (to verify): empty turns.** If those turns were reasoning-only answers cut at `MAX_OUTPUT_TOKENS` (`finish == "length"` with no visible text), `loop()` treats them as plain empty turns: it sends the generic "Continue the task" note, and two of them end the phase. That cost about 22 min here.
5. The IFCATTRS hint (73ba220/a728f58) is committed but was not in s29a.

Classification: **model capability**, made fatal by two **harness gaps** (2, 3), with **time budget** pressure on top. Grader issue: forum 764097 reports the offset task's connectivity gate checks the service entry at (200, 4910), while the drawings show (0, 12470). Even a valid model may lose connectivity credit, so the ceiling is uncertain. Do not special-case it.

## 3. data-hall-device-takeoff: 0.122 (grader 0.037)

This is a PNG-drawing takeoff, not IFC. The paper rule gives p = 7/23 and h = 5/14, so G = 0: 9 of 14 hard items failed. The agent's own checks said "23 PASS / 0 FAIL". The final takeoff was 83 devices, with 7 non-legend symbols left unresolved and carried at zero.

1. **Model capability:** counting symbols on drawings. The vision A/B queued in STATE (6 drawing tasks) never ran because the disk was full.
2. **Harness bug: a false alarm.** The skeleton copied the project's own `task.md` to `output/task.md` ("(template)"), and the deliverable must be byte-identical to that file. `untouched()` therefore reports it forever as "[MISSING] still the empty starting file". That triggered deliver+1 (4 min) and led the gate-fix list (24 min).
3. **Verification blind spot:** the agent's checks.py tests format and register, not the counts, so they gave a false sense of passing. This is capability, not something the harness can fix.
4. **Convention:** the grader's own score is 0.037, below our 0.122 rebuild. Check which rule the scorer applies before using 0.122 in comparisons.

## Ranked general harness changes

**1. Treat starters as stubs, and copies as done.** At the first `write_skeleton`, record the sha256 of every deliverable that already exists ("starter"); `untouched()` flags an unchanged starter. Do not flag an exact-name copy made by `templates()`: record only generated stubs and `*_TEMPLATE` copies.
- Addresses: site-model (milestone, resume and gate would all have named model.ifc from minute 1); device-takeoff false alarm.
- Gain: site-model 0 → partial; about 30 min a run saved on stub or copy tasks.
- Cost/risk: about 15 lines plus 2 tests; low.
- A/B: offline. Replay `missing()` on the 29 tasks' t=0 workdirs and the s29a artifacts; count stubs caught and false alarms removed.

**2. Watchdog in deliver, driven by real deliverable changes.** Add "deliver" to `WRITING_PHASES`. In `watchdog()`, reset `idle` only on a write to a watched path or a change in `deliverable_state()`, not on notes or scratch writes. Add a time trigger: read lock at 35% of the phase if no deliverable has changed. Use lower thresholds in fix phases (10/20 calls).
- Addresses: site-model, mep-offset, reading paralysis in general.
- Gain: high on no-file zeros (the paper attributes 25% of zero runs to "no gradable deliverable").
- Cost/risk: moderate (an early forced write on memo tasks; scripts stay allowed).
- A/B: offline, from s29a/3strong transcripts: minute of the first deliverable write vs score. Then rerun site-model and mep-offset ×2.

**3. Run graded scripts early; lead with the cause.** In `files_complete()` (so also at the milestone), when a missing deliverable has a grader command or a .py producer, run `dry_runs()` and put the traceback tail plus IFCATTRS in the gap. In `gate()`, merge "[MISSING] X" with the crash of the script that writes X, traceback first; use `hard_first` in lean gate-fix too.
- Addresses: mep-offset and any graded-script task.
- Cost/risk: up to CHECKS_SEC per check (MAX_CHECKS = 4); low.
- A/B: fix-only replay. Restore the s29a mep-offset workdir, run gate-fix alone 3 times; measure "IFC produced" (about 25 min per run).

**4. Port write-now and scribe to `run_lean`; gate before review.** After deliver, if `missing()` is not empty, run a write-only phase ("smallest valid version first"). Run the MISSING/FORMAT gate before rubric-review, and skip rubric-review while those defects exist.
- Addresses: site-model (12 min of review on a stub). Works only together with #1.
- Cost/risk: low.
- A/B: rerun site-model; read the phase timeline.

**5. plekit IFC helper.** `ifc_new(schema, length_unit)` builds Project > Site > Building > Storey (keyword arguments or `ifcopenshell.api`). `add_box`/`add_cylinder`/`add_extrusion` take coordinates with an explicit unit. `save_checked()` runs validate, scale, clash and spatial-tree checks. KIT_NOTE points to it for every IFC deliverable.
- Addresses: the arity crash, the missing IfcBuilding and the 1000x scale bug as one class (about 41 co-authored tasks are CAD/BIM).
- Cost/risk: about 150 lines; a helper bug would repeat everywhere, so test against ifcopenshell 0.8.5 in the 3 data-hall/site images.
- A/B: rerun the three IFC tasks once.

**6. Empty-turn handling (verify first).** When a turn has no visible text and `finish == "length"`, send "smallest edit now"; after two, retry with lower effort instead of ending the phase.
- Verify: grep s29a transcripts for "(empty turn)" timing and log `reply.finish`.
- Risk: the Stage-2 proxy may pin effort.

**7. Shorter understand for script/model tasks** (`at(0.25)` → 0.15; site-model spent 44 min for 0 chars).
- Risk: weaker registers.
- A/B: only in a many-task run (3-task arms are noise).

**8. Vision A/B on drawing takeoffs** (never ran). Needs a Stage-2 model that accepts images (forum 764206).

Order: #1-#4 first (small, general, testable offline or by replay), then #5, then #6 after the transcript check.
