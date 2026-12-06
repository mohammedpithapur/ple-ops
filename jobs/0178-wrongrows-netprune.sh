# timeout: 200
docker network prune -f 2>&1 | tail -1; docker network ls | wc -l
python3 - <<'PY'
import json,glob
for t,f in (("wind","metrics.json"),("foundation","grade.json")):
    p=glob.glob(f'/home/ple/ple/runs/mainflood/attempt*/jobs/*/{t}*/verifier/{f}')[0]; d=json.load(open(p))
    def walk(x,path=""):
        if isinstance(x,dict):
            for k,v in x.items():
                if 'wrong' in k.lower() and isinstance(v,list):
                    print(t, path+k, len(v)); [print("   ", json.dumps(i)[:260]) for i in v[:8]]
                if isinstance(v,(dict,list)): walk(v,path+k+".")
        elif isinstance(x,list):
            for i in x[:1]: walk(i,path)
    walk(d)
PY
cat > ~/chain_ultra2.sh <<'SH'
#!/usr/bin/env bash
set -u; log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
until [ $(docker ps --format '{{.Names}}' | grep -c env-main) -le 6 ]; do sleep 120; done
cd ~/ple && source ~/.local/bin/env; docker network prune -f >/dev/null 2>&1
F=/home/ple/ple/runs/ultra; rm -rf $F; log "ultra (rerun after network exhaustion) start, code $(git -C ~/ple-ult log --oneline -1 | cut -c1-40)"
uv run python eval/run.py ~/ple-dev-ultra --env-file ~/secrets/local.env --trials 3 --out $F \
  --tasks frame-extension-method,foundation-strategy,wind-diaphragm-shear > ~/ultra.log 2>&1
log "ultra graded (rerun)"
SH
chmod +x ~/chain_ultra2.sh; tmux new-session -d -s ultra2 "bash ~/chain_ultra2.sh"; tmux ls | cut -c1-25
