# timeout: 3000
# Judge variance: regrade COPIES of finished runs 3 times; only fire-test and spillway matter here.
cd ~/ple && source ~/.local/bin/env
uv run python eval/run.py --help 2>&1 | grep -i -A2 regrade | head -8
for R in verify-gated-engineer-20261204-200452 verify-gated-engineer-20261204-235032; do
  for i in 1 2 3; do
    C=/home/ple/ple/runs/jv-$R-$i; rm -rf $C; cp -r /home/ple/ple/runs/$R $C
    timeout 900 uv run python eval/run.py --regrade $C --env-file ~/secrets/local.env > /tmp/jv.log 2>&1
    python3 ~/ple-harness/dev/report.py $C 2>&1 | grep -E "fire-test|spillway" | cut -c1-80 | sed "s/^/$i /"
  done
done
