# timeout: 500
# Rebuild r7a's delivered IFC from its solution.py and show how the grader's classifier sees each element (kinds only).
set +e
D=/home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks/data-hall-mep-routing
T=$(ls -d /home/ple/ple/runs/r7a/attempt1/jobs/*/data-hall-mep-routing__* | head -1)
SOL=$(find $T/deliverables $T/artifacts -name solution.py | head -1); echo "sol: $SOL"
W=$(mktemp -d); cp "$SOL" $W/solution.py
for py in /home/ple/ple/.venv/bin/python3 python3; do $py -c "import ifcopenshell, numpy" 2>/dev/null && PY=$py && break; done; echo "py=$PY"
(cd $W && timeout 300 $PY solution.py $W/model.ifc 2>&1 | tail -3); ls -la $W
export PYTHONPATH=$D/tests/evaluator/frontier_eval/dc_model
timeout 300 $PY - $W/model.ifc <<'PY'
import sys, collections, ifcopenshell
f = ifcopenshell.open(sys.argv[1])
from dcgrade import rules, score
sc = score.build_scene(f)
c = collections.Counter((e.kind, e.ifc_class, e.predefined_type, e.object_type) for e in sc.elements)
for k, v in sorted(c.items(), key=lambda kv: (kv[0][0], -kv[1])): print(v, k)
for svc in score.REQUIRED_SERVICES:
    runs = sc.of_kind(svc); parts = score.networks(runs)
    print(svc, "segments", len(runs), "components", len(parts), "sizes", sorted(len(p) for p in parts))
    for e in runs[:14]:
        print("   ", e.name, e.ifc_class, e.object_type, [round(x) for x in e.min_mm], [round(x) for x in e.max_mm])
# elements the model meant as CHW but the grader did not count as chw_pipe
for e in sc.elements:
    n = (e.name + " " + str(e.object_type)).upper()
    if ("CHW" in n or "PIPE" in n or "CHILL" in n) and e.kind != "chw_pipe":
        print("NOT-CHW:", e.kind, e.ifc_class, e.predefined_type, e.object_type, e.name)
PY
rm -rf $W
