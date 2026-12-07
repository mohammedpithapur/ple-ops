# timeout: 1500
# validate the gate's clash count against the grader's on the 3pipe/3strong data-hall outputs
source ~/.local/bin/env
[ -x /home/ple/clashenv/bin/python ] || { uv venv -q /home/ple/clashenv && uv pip install -q -p /home/ple/clashenv/bin/python ifcopenshell numpy; }
/home/ple/clashenv/bin/python -c "import ifcopenshell;print('ifcopenshell',ifcopenshell.version)"
for a in 3pipe 3strong; do d=$(ls -d /home/ple/ple/runs/$a/attempt*/jobs/*/data-hall-mep-routing__*/ | head -1); echo "== $a $d"
  find $d -name "*.ifc" -size +1k | head -5
  f=$(find $d -name "*.ifc" -size +1k | head -1)
  if [ -z "$f" ]; then
    # rebuild: run the delivered script in a scratch copy of the task inputs
    s=$(find $d -name "solution.py" | head -1); echo "script $s"
    W=$(mktemp -d); cp -r /home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks/data-hall-mep-routing/environment/filesystem/* $W/ 2>/dev/null
    mkdir -p $W/output && cp $s $W/output/solution.py && (cd $W && timeout 600 /home/ple/clashenv/bin/python output/solution.py > run.txt 2>&1; echo "exit $?"; tail -3 run.txt)
    f=$(find $W -name "*.ifc" -newer $W/output/solution.py | head -1)
  fi
  echo "ifc $f"; [ -n "$f" ] && { D=$(mktemp -d); cp $f $D/; ( time timeout 900 /home/ple/clashenv/bin/python ~/ple-ops/tools/clash.py $D 600 2>&1 | grep -E "IFCCLASH|CLASHNOTE" | cut -c1-900 ) 2>&1; }
done
