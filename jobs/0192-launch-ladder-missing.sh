# timeout: 300
echo "$(date -u +%FT%TZ) VM resized to 512 GB (495 G /), docker pools 10.200.0.0/16 /24" >> ~/plan.log
tmux new-session -d -s ladder "bash ~/chain_ladder.sh"
# tasks of the 29-task set that never got a measurement
python3 - <<'PY' > ~/missing_tasks.txt
import json,glob,os
graded=set()
for f in glob.glob('/home/ple/ple/runs/all29/attempt*/jobs/*/*/verifier/reward.*'):
    graded.add(f.split('/')[-3].split('__')[0])
allt=sorted({os.path.basename(p) for p in glob.glob('/home/ple/.cache/plebench/tasks/*/tasks/*') if os.path.isdir(p)})
cfg=json.load(open(glob.glob('/home/ple/ple/runs/all29/attempt1/jobs/*/config.json')[0])) if glob.glob('/home/ple/ple/runs/all29/attempt1/jobs/*/config.json') else {}
print(",".join(t for t in allt if t not in graded))
PY
echo "missing: $(cat ~/missing_tasks.txt)"; echo "count: $(tr ',' '\n' < ~/missing_tasks.txt | grep -c .)"
cat > ~/chain_missing2.sh <<'SH'
#!/usr/bin/env bash
set -u; log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
sleep 1200
cd ~/ple && source ~/.local/bin/env
rm -rf ~/ple-mis && git clone -q https://github.com/mohammedpithapur/ple-harness ~/ple-mis; log "missing code $(git -C ~/ple-mis log --oneline -1 | cut -c1-60)"
MIN_INTERVAL=6 bash ~/ple-mis/dev/make_dev_entry.sh ~/ple-dev-missing nvidia/nemotron-3.5-super-vl-120b-a12b pipeline 10800 >> ~/plan.log 2>&1
F=/home/ple/ple/runs/missing; rm -rf $F; log "missing start ($(cat ~/missing_tasks.txt))"
uv run python eval/run.py ~/ple-dev-missing --env-file ~/secrets/local.env --trials 4 --out $F --tasks $(cat ~/missing_tasks.txt) > ~/missing.log 2>&1
log "missing graded"
SH
chmod +x ~/chain_missing2.sh; tmux new-session -d -s missing "bash ~/chain_missing2.sh"; sleep 30; tmux ls | cut -c1-25; tail -3 ~/plan.log | cut -c1-120
