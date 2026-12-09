# Forensics: the two IFC zeros (data-hall-mep-routing, data-center-site-model), Dec 9

Evidence: results/runs/r2a..r7b, s29a, sub10a; VM jobs 0300-0305 (results/030*.log). Grader code was read only for conventions. No truth or expected files were opened.

## 1. data-hall-mep-routing: our gate never checks connectivity

**What the grader checks.** File: `tests/evaluator/frontier_eval/dc_model/dcgrade/score.py`. Everything is measured on the delivered IFC's world geometry (`build_scene` 290-330: world AABBs via ifcopenshell.geom; each element gets a kind from `rules.classify_product`).
- Kind: (class, PredefinedType, ObjectType). If that does not match, the grader falls back to name tokens (rules.py `_FALLBACK_TOKENS`: TRAY/BUSWAY/CHW/PIPE...) and then to the class family (IfcPipeSegment -> chw_pipe, IfcCableCarrierSegment -> cable_tray).
- Gate 2, `connectivity()` 952-1018, has three parts:
  - (a) One network per service. `networks()` 917-934 builds components where two segments are joined if the worst-axis AABB gap is < 250 mm (`JOINT_TOLERANCE_MM`, 898). The network must also have a segment within 2500 mm of the service entry (937-949, 989-995).
  - (b) Row coverage. For every rack row (`Pset_DCM_Rack.RowId`), runs within 2500 mm across the row must cover at least 80% of the row's length (`_covered_fraction` 869-890).
  - (c) CRAH reach. Every CRAH needs a CHW run within 2500 mm in plan (`_unreached_consumers` 1032-1044).
- The task's instruction.md states these rules at lines 25 and 31.

**What our gate checks.** harness.py has no connectivity check at all: `grep -i connectiv harness.py` finds nothing.
- GATE (harness.py 430-578) checks only that the file opens, that ifcopenshell.validate passes, and that the spatial structure exists (524-547).
- CLASH (1190-1314) counts overlaps, wired in at 2279-2294 and 2323-2350.
- So "0 defects" in thin gate 3 (r7a 12:02:18) meant "valid IFC, no clashes". It never meant "connected".
- The "Connectivity ✓" came from the model's own check (r7a 11:54). That check ran on solution.py's in-memory segment list, not on the IFC.

**What actually went wrong in r7a.** Job 0305 rebuilt the IFC from r7a's solution.py and ran the grader's classifier on it:
- tray: 5 segments, 1 network. busway: 5 segments, 1 network. Both are fine.
- chw_pipe: 6 segments in 6 networks. The world boxes are wrong. CHW 03..06 sit at x 13782..39148 (the hall ends at about 26600) and z -9267..-8998 (below the slab). CHW 02 sits at z -6010.
- So the pipe placement or rotation is broken in the IFC, while the script's intended coordinates are fine.
- The clash count went from 117855 to 0 in the last gate round partly because the pipes were moved out of the room, where they hit nothing. A clash-only gate rewards this.
- r5a failed in the same way: busway was 8 networks, and tray and CHW were "not fed".

**General fix: extend CLASH with an IFC network and placement report.** It reuses the world boxes CLASH already computes and needs no task data. Sketch:

```python
# in CLASH: keep raw (unshrunk) world boxes too: raw[g.guid] = (lo, hi)  (mm)
def gap(a, b):                      # worst-axis gap, < 0 = overlap (same as any AABB joint test)
    return max(max(a[0][k], b[0][k]) - min(a[1][k], b[1][k]) for k in range(3))
def nets(ids, raw, tol=250.0):      # union-find over segments of one system
    parent = {i: i for i in ids}
    def root(i):
        while parent[i] != i: parent[i] = parent[parent[i]]; i = parent[i]
        return i
    for i, a in enumerate(ids):
        for b in ids[i+1:]:
            if gap(raw[a], raw[b]) < tol: parent[root(a)] = root(b)
    groups = {}
    for i in ids: groups.setdefault(root(i), []).append(i)
    return sorted(groups.values(), key=len, reverse=True)
def room(model, raw):               # IfcSpace boxes, else walls+slabs bbox
    ids = [e.GlobalId for e in model.by_type("IfcSpace")] or \
          [e.GlobalId for e in model.by_type("IfcWall") + model.by_type("IfcSlab")]
    bs = [raw[i] for i in ids if i in raw]
    return (np.min([b[0] for b in bs], 0), np.max([b[1] for b in bs], 0)) if bs else None
systems = {}
for e in model.by_type("IfcFlowSegment"):        # pipes, ducts, cable carriers, cables (IFC4)
    systems.setdefault((e.is_a(), str(getattr(e, "PredefinedType", "")), e.ObjectType or ""), []).append(e.GlobalId)
env = room(model, raw)
for (cls, pt, ot), ids in systems.items():
    ids = [i for i in ids if i in raw]
    parts = nets(ids, raw)
    if len(parts) > 1:
        print(f"IFCNET {rel}: {cls}/{ot or pt}: {len(ids)} segments form {len(parts)} separate networks"
              f" (segments more than 250 mm apart are not joined); e.g. {name(parts[1][0])} at {box(parts[1][0])}")
    if env is not None:
        out = [i for i in ids if any(raw[i][0][k] < env[0][k] - 100 or raw[i][1][k] > env[1][k] + 100 for k in range(3))]
        if out:
            print(f"IFCPLACE {rel}: {len(out)} {cls}/{ot or pt} segment(s) lie outside the room"
                  f" {fmt(env)}: {name(out[0])} is at {box(out[0])} in the written IFC")
    lo = np.min([raw[i][0] for i in ids], 0); hi = np.max([raw[i][1] for i in ids], 0)
    print(f"IFCNETINFO {rel}: {cls}/{ot or pt}: extent {fmt((lo, hi))}")   # model compares with the drawing's service entry
```
- Wiring: map `IFCNET` and `IFCPLACE` to `[HARD]` next to `IFCCLASH` (2292-2294, 2348-2350). Pass `IFCNETINFO` through as information.
- Message text: "measured from the IFC file's world geometry (ifcopenshell.geom, use-world-coords), as an IFC grader does; checks on your script's own coordinate lists do not count".
- Optional info-only line: for each IfcUnitaryEquipment / IfcFlowTerminal / IfcEnergyConversionDevice, the plan distance to the nearest segment of each system.
- Expected effect: r7a would have got IFCPLACE (CHW at z -9267) and IFCNET (CHW in 6 networks) at gate 1 or 2. r5a would have got IFCNET (busway in 8 networks). Entry and row coverage are left to the model, using the extents.

## 2. data-center-site-model: it never writes an IFC at all

- In all 8 runs the graded file is the unchanged 1098-byte starter stub (IfcProject + empty IfcSite). The model never wrote any model, so the "no IfcBuilding" result is just the stub being graded (ifc_extract.py 349-413: every IfcBuilding needs a Body solid; none gives `no_buildings`).
- Thin runs r2b-r7b:
  - `work` (148 min) ended with 0, 49 or 68 chars. The 68 chars are the first-turn text, "I'll start by exploring the workspace..." (r6b final message), repeated as final_message.
  - The gate's IfcBuilding message (with the ifcopenshell.api recipe, change #10) arrived only at thin gate 1, about 152 min in, with 22 min left. The replies were the same 0/49/68 chars: no new output at all.
  - EARLYGATE never fires here. `thin_check` (harness.py 2015-2027) returns the files gap first ("deliverable is still the starter"), so `gate()` is never reached while the stub is unchanged.
- Strong runs s29a and sub10a: deliver wrote a 15 KB build_model.py (s29a) or nothing (sub10a), and no IFC.
- The final messages contradict each other. r3b says "fully placed ... FEASIBLE". r4b and r7b say "not delivered". These are claims, not work.
- Most likely fix (general): treat "reasoning used the whole output and made no call" as a stall (see 3).
  - (a) Keep the reasoning instead of discarding it, and step effort down (max -> high -> medium).
  - (b) Send a concrete "make a tool call now: write the simplest valid deliverable with a script, then improve it" message.
  - (c) On the first stall, run `gate()` even when the deliverable is still the starter, so the IFC recipe arrives at about minute 10, not minute 150. In thin_check: if `gap` comes from an unchanged starter and stalls > 0, append the gate's `[FORMAT]` lines to the gap.
- A read_file cap would not help this task (see 3).

## 3. Empty turns: the model hits the output limit while thinking; context size is not the cause

- **What it read.** r5b and r7b read only agent_view.json (11.5 KB), ifc_contract.md (4.5 KB), oracle_client.py (2 KB), example.ifc (4.0 KB), the stub model.ifc (1.1 KB) and Task.md (3 KB). read_file is already clipped at 30k chars (serve.py 70, 346, 2040). So the idea that "large IFC files were read whole" (changes.md r5 row, #19) is wrong.
- **Context size.** Input over the whole trial was 282k tokens (r5b) and 215k (r7b), across about 20 calls. That is about 12k tokens per prompt, far below COMPACT_AT 150k, so compaction (#19) has nothing to cut. No "context compacted" line appears in r7b.
- **Output.** Output was 555k tokens (r5b) and 516k (r7b), about 17 and 16 turns × 32,000 (MAX_OUTPUT_TOKENS, serve.py 1149).
  - The VM log says `empty turn N (finish length)` on every empty turn in r7b, roughly every 8-11 min (09:30, 09:41, ... 12:09).
  - r5b has 17 empty turns, 02:48-05:28, starting 10 min after the last read.
- **The mechanism.**
  1. With REASONING_EFFORT=max for GLM (serve.py 52-58), the model reasons about the site layout until it hits 32k tokens. It produces no text and no tool call.
  2. serve.py 1222-1226 drops a turn that has neither, so the reasoning (collected at 1832) is thrown away.
  3. The nudge "Continue the task" (1276-1281) then starts the same think from scratch. Each cycle costs about 10 min.
  4. After 2 empty turns, `check` gives the files gap, which resets `nudges` (1250-1262). This repeats up to MAX_CHECKS=4, which uses up the whole work phase.
- **Code sketch (serve.py loop, before the generic empty-turn nudge):**
```python
if not reply.calls and not visible(reply.text) and reply.finish == "length":
    self.stalls += 1
    await self.session.log(f"reasoning stall {self.stalls}: {len(reply.reasoning)} chars of reasoning, no call")
    if reply.reasoning:   # keep the work instead of re-deriving it
        self.messages.append({"role": "assistant",
            "content": "(my reasoning so far, cut off at the output limit)\n" + reply.reasoning[-8000:]})
    nxt = {"max": "high", "high": "medium"}.get(self.effort.get("reasoning_effort"))
    if nxt: self.effort["reasoning_effort"] = nxt
    self.messages.append({"role": "user", "content": (
        f"Your last turn spent its whole {self.max_output}-token output on reasoning and made no tool call, so"
        " none of it was saved. Do not work out the whole design in one think. Within your next few thousand"
        " tokens, call a tool: write a script that writes the deliverable in its simplest valid form, run it,"
        " then improve it step by step.")})
    if self.on_stall: await self.on_stall()     # harness: run gate() now, even on a starter file
    continue
```
- Restore the effort after the next turn that makes a tool call.
- Also check the `finish` field of the empty turns on the other 8 of the 9 r7 tasks that had them. If they are also `length`, the same fix applies broadly.
