# timeout: 500
# Data-hall connectivity conventions (grader code, no truth) + how r7a's IFC elements classify.
set +e
D=/home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks/data-hall-mep-routing
S=$D/tests/evaluator/frontier_eval/dc_model/dcgrade
echo "### score.py 279-330, 385-410, 832-1080"
sed -n 279,330p $S/score.py; sed -n 385,410p $S/score.py; sed -n 832,1080p $S/score.py
echo "### rules.classify"
R=$(grep -rl "def classify" $D/tests 2>/dev/null | head -2); echo "$R"
for f in $R; do n=$(grep -n "def classify" $f | head -1 | cut -d: -f1); sed -n "$((n-40)),$((n+50))p" $f; done
echo "### specs reach/coverage"
grep -rn -E "SERVICE_REACH|SERVICE_COVERAGE_FRACTION" $D/tests --include=*.py | grep -E "= " | head
echo "### instruction / docs mentions"
grep -n -i -E "connect|reach|coverage|entry|network|joined|westernmost|classif|PredefinedType|ObjectType" $D/instruction.md | head -40
ls $D/environment/filesystem/dc_model__hall_seed000_d000__mep_routing/ $D/environment/filesystem/dc_model__hall_seed000_d000__mep_routing/* 2>/dev/null | head -40
echo "### r7a trial: delivered IFC classification"
T=$(ls -d /home/ple/ple/runs/r7a/attempt1/jobs/*/data-hall-mep-routing__* | head -1); echo $T; find $T -maxdepth 4 | grep -v -E '\.png$' | head -40
M=$(find $T -name "model.ifc" | head -1); echo "model: $M"
if [ -n "$M" ]; then
export PYTHONPATH=$D/tests/evaluator/frontier_eval/dc_model
for py in python3 /home/ple/ple/.venv/bin/python3; do $py -c "import ifcopenshell" 2>/dev/null && PY=$py && break; done; echo "py=$PY"
$PY - "$M" <<'PY'
import sys, collections, ifcopenshell
f = ifcopenshell.open(sys.argv[1])
try:
    from dcgrade import rules
    cl = lambda p: rules.classify(p.is_a(), getattr(p,"PredefinedType",None), getattr(p,"ObjectType",None))
except Exception as e:
    print("no rules import:", e); cl = lambda p: None
c = collections.Counter()
for p in f.by_type("IfcProduct"):
    if p.is_a("IfcSpatialStructureElement"): continue
    c[(p.is_a(), getattr(p,"PredefinedType",None), getattr(p,"ObjectType",None), str(cl(p)))] += 1
for k,v in sorted(c.items(), key=lambda kv:-kv[1])[:40]: print(v, k)
PY
fi
