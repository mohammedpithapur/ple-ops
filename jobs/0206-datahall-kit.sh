# timeout: 300
for a in 3pipe 3strong; do d=$(ls -d /home/ple/ple/runs/$a/attempt*/jobs/*/data-hall-mep-routing__*/ | head -1); echo "== $a"
  python3 - $d <<'PY'
import json,sys,os,re
d=sys.argv[1]
for f in ("grade.json","metrics.json"):
    p=os.path.join(d,"verifier",f)
    if os.path.exists(p):
        m=json.load(open(p)); s=json.dumps(m)
        print({k:v for k,v in m.items() if not isinstance(v,(dict,list))})
        for key in ("errors","violations","invalid","notes","gate","reason","fail"):
            for mm in re.finditer(r'"([^"]*%s[^"]*)": (\[[^\]]{0,300}|"[^"]{0,200}")'%key, s, re.I):
                print("  ",mm.group(1),"=",mm.group(2)[:300]); break
PY
  tail -c 800 $d/verifier/test-stdout.txt | tail -6 | cut -c1-200; done
cd ~/ple && source ~/.local/bin/env; git -C ~/ple-3m log --oneline -1 | cut -c1-40
uv run python -m kit check ~/ple-3m 2>&1 | tail -8 | cut -c1-200
