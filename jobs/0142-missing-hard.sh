# timeout: 200
python3 - <<'PY'
import json,glob
g=glob.glob('/home/ple/ple/runs/flood3-graded/attempt*/jobs/*/frame*/verifier/grade.json')[0]
d=json.load(open(g))
def find(x):
    if isinstance(x,dict):
        for k,v in x.items():
            if k=="unregistered_hard": print("frame unregistered_hard:", v); return True
            if isinstance(v,(dict,list)) and find(v): return True
    elif isinstance(x,list):
        for i in x[:1]:
            if find(i): return True
find(d)
m=glob.glob('/home/ple/ple/runs/flood3-graded/attempt*/jobs/*/wind*/verifier/metrics.json')[0]
w=json.load(open(m)); print("wind W02 unregistered:", w.get("scenarios",{}).get("W02",{}).get("unregistered"))
PY
W=$(ls -d /home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks/wind-diaphragm-shear/environment/filesystem/*/)
echo "== wind docs"; find $W -type f | sed "s#$W##" | grep -v output | head -40 | tr '\n' ' '; echo
for k in "parapet" "K_\?zt\b\|Kzt" "\bKe\b\|K_e\b"; do echo "== '$k'"; grep -rn -i -I "$k" $W --include=*.md --include=*.txt --include=*.csv 2>/dev/null | grep -v "/output/" | head -5 | cut -c1-230; done
F=$(ls -d /home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks/frame-extension-method/environment/filesystem/*/)
echo "== frame TWP-09 parameters.csv head"; head -5 $F/rules/TWP-09_parameters.csv | cut -c1-200
