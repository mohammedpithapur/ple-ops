# timeout: 300
# Chain (own tmux): wait for full1 -> grade full1 -> baseline register probe on mv, lv, foundation -> splice -> grade.
cat > ~/chain_probe.sh <<'SH'
#!/usr/bin/env bash
set -u
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
while tmux has-session -t full1 2>/dev/null; do sleep 60; done
log "full1 done"
F=/home/ple/ple/runs/verify-gated-engineer-20261205-041408
python3 ~/ple-harness/dev/report.py $F > ~/full1_report.txt 2>&1
for T in $F/attempt1/jobs/*/*__*/; do [ -f $T/verifier/metrics.json ] && { echo "== $(basename $T)"; python3 -c "
import json,sys; d=json.load(open(sys.argv[1]))
def f(x,p=''):
  o={}
  if isinstance(x,dict):
    for k,v in x.items(): o.update(f(v,p+k+'.'))
  elif isinstance(x,(int,float,bool)) or x is None: o[p[:-1]]=x
  return o
print(json.dumps(f(d))[:1500])" $T/verifier/metrics.json; }; done >> ~/full1_report.txt
cd ~/ple && source ~/.local/bin/env
git -C ~/ple-harness pull -q
EXTRA_ENV="PLE_STOP_AFTER=register" MIN_INTERVAL=6 bash ~/ple-harness/dev/make_dev_entry.sh ~/ple-dev-probe "" pipeline 10800 >> ~/plan.log 2>&1
docker network prune -f >/dev/null 2>&1
P=/home/ple/ple/runs/probe-base
rm -rf $P; log "probe start"
uv run python eval/run.py ~/ple-dev-probe --env-file ~/secrets/local.env --trials 3 --tasks mv-conveyance-study,lv-cable-sizing,foundation-strategy --out $P > ~/probe.log 2>&1
log "probe done"
O=/home/ple/probe-base-entry; rm -rf $O
python3 ~/ple-harness/dev/splice_register.py $P $F ~/ple-dev-full $O > ~/probe_splice.txt 2>&1
uv run python eval/run.py --artifacts $O --tasks mv-conveyance-study,lv-cable-sizing,foundation-strategy --env-file ~/secrets/local.env --out /home/ple/ple/runs/probe-base-graded > ~/probe_grade.log 2>&1
python3 ~/ple-harness/dev/report.py /home/ple/ple/runs/probe-base-graded > ~/probe_report.txt 2>&1
for T in /home/ple/ple/runs/probe-base-graded/attempt1/jobs/*/*__*/; do [ -f $T/verifier/metrics.json ] && { echo "== $(basename $T)"; grep -o '"register_[a-z_]*": [0-9.]*\|"hard_pass_rate": [0-9.]*\|"mean_p": [0-9.]*\|"combined_score": [0-9.]*' $T/verifier/metrics.json | tr '\n' ' '; echo; }; done >> ~/probe_report.txt
log "probe graded"
SH
chmod +x ~/chain_probe.sh
tmux kill-session -t chain 2>/dev/null; tmux new-session -d -s chain "bash ~/chain_probe.sh"
sleep 2; tmux ls
