# timeout: 180
# Dec 11: smoke for PLE_SPECLIST (2 tasks, 45 min), then r13 paired: A = plain start + end gate, B = A + PLE_SPECLIST
src=$(ls ~/queue/0130-r12-checkers-paired.sh ~/queue/done/0130-r12-checkers-paired.sh ~/queue/*/0130-r12-checkers-paired.sh 2>/dev/null | head -1); echo "src=$src"
cat > ~/queue/0135-speclist-smoke.sh <<'SH'
#!/usr/bin/env bash
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
rm -rf ~/ple-spec; git clone -q -b main https://github.com/mohammedpithapur/ple-harness ~/ple-spec
EXTRA_ENV="PLE_THIN=1 PLE_PLAINSTART=1 PLE_REGFLOOD=0 PLE_SPECLIST=1" MIN_INTERVAL=6 bash ~/ple-spec/dev/make_dev_entry.sh ~/ple-dev-spec z-ai/glm-5.3-flash pipeline 2700 >> ~/plan.log 2>&1
log "speclist smoke start code $(git -C ~/ple-spec log --oneline -1 | cut -c1-12)"
F=/home/ple/ple/runs/specsmoke; rm -rf $F
uv run python eval/run.py ~/ple-dev-spec --env-file ~/secrets/local.env --trials 2 --out $F --tasks cooling-water-flush-plan,lv-cable-sizing > ~/specsmoke.log 2>&1
log "speclist smoke graded"
bash ~/evidence_pack.sh specsmoke
cd ~/ple-ops && git add results/runs/specsmoke && git commit -q -m "evidence specsmoke" && timeout 120 git push -q origin HEAD:main || true
SH
sed -e 's/r12/r13/g' \
 -e 's|PLE_CHECKERS=requirements,recompute,statements|PLE_SPECLIST=1|' \
 -e 's/^# r13: .*/# r13: paired, 3 h, same 12 tasks: A = plain start + end gate, B = A + PLE_SPECLIST (spec reader + code-checked closure)/' "$src" > ~/queue/0140-r13-speclist-paired.sh
bash -n ~/queue/0135-speclist-smoke.sh && bash -n ~/queue/0140-r13-speclist-paired.sh && grep -n "EXTRA_ENV\|^# r13\|clone\|evidence\|git " ~/queue/0140-r13-speclist-paired.sh | head -20
ls ~/queue | grep sh
