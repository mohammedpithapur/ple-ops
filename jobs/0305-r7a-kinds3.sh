# timeout: 600
# Same as 0305 but inside the task's docker image (host has no ifcopenshell).
set +e
docker images --format '{{.Repository}}:{{.Tag}} {{.Size}}' 2>&1 | grep -i -E "data-hall|mep" | head -5
IMG=$(docker images --format '{{.Repository}}:{{.Tag}}' 2>/dev/null | grep -i "data-hall-mep-routing" | grep -v offset | grep plebench | head -1); echo "img=$IMG"
D=/home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks/data-hall-mep-routing
T=$(ls -d /home/ple/ple/runs/r7a/attempt1/jobs/*/data-hall-mep-routing__* | head -1)
SOL=$(find $T/deliverables -name solution.py | head -1)
W=$(mktemp -d); chmod 777 $W; cp "$SOL" $W/solution.py
cat > $W/kinds.py <<'PY'
import sys, collections, ifcopenshell
f = ifcopenshell.open(sys.argv[1])
from dc_model.dcgrade import rules, score
sc = score.build_scene(f)
c = collections.Counter((e.kind, e.ifc_class, e.predefined_type, e.object_type) for e in sc.elements)
for k, v in sorted(c.items(), key=lambda kv: (kv[0][0], -kv[1])): print(v, k)
for svc in score.REQUIRED_SERVICES:
    runs = sc.of_kind(svc); parts = score.networks(runs)
    print(svc, "segments", len(runs), "components", len(parts), "sizes", sorted(len(p) for p in parts))
    for e in runs[:16]:
        print("   ", e.name, e.ifc_class, e.object_type, [round(x) for x in e.min_mm], [round(x) for x in e.max_mm])
for e in sc.elements:
    n = (e.name + " " + str(e.object_type)).upper()
    if ("CHW" in n or "PIPE" in n or "CHILL" in n) and e.kind != "chw_pipe":
        print("NOT-CHW:", e.kind, e.ifc_class, e.predefined_type, e.object_type, e.name)
PY
[ -n "$IMG" ] && timeout 500 docker run --rm --network none -v $W:/w -v $D/tests/evaluator/frontier_eval:/fe:ro -e PYTHONPATH=/fe -w /w --entrypoint sh "$IMG" -c "python3 solution.py /w/model.ifc >/dev/null 2>&1; ls -la /w/model.ifc; python3 kinds.py /w/model.ifc" 2>&1 | cut -c1-250 | head -150
rm -rf $W
