# timeout: 300
# conventions only: why did the grader fail to extract data-center-site-model's model.ifc? never read truth.json
d=$(ls -d /home/ple/ple/runs/s29a/attempt1/jobs/*/data-center-site-model__*/ | head -1)
f=$(find $d/artifacts -name model.ifc | head -1); ls -la $f; head -c 300 $f; echo; tail -c 200 $f; echo
/home/ple/clashenv/bin/python - $f <<'PY'
import sys, ifcopenshell
try:
    m = ifcopenshell.open(sys.argv[1]); print("opens: schema", m.schema, "entities", len(list(m)), "products", len(m.by_type("IfcProduct")))
    print("units", [(u.UnitType, getattr(u, 'Prefix', None), u.Name) for u in m.by_type("IfcSIUnit")][:4])
except Exception as e:
    print("OPEN FAILED", type(e).__name__, str(e)[:300])
PY
ls $d/verifier; for x in test-stdout.txt grade.log; do [ -f $d/verifier/$x ] && { echo "== $x"; grep -i -E "extract|error|fail|ifc|not found|missing" $d/verifier/$x | grep -v -i truth | head -12 | cut -c1-250; }; done
T=/home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks/data-center-site-model/tests
grep -rn "EXTRACTION_FAILED" $T --include=*.py | grep -v -i truth | head -5 | cut -c1-200
