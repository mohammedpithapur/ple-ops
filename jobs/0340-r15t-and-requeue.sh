# timeout: 180
# Smoke 2 (45 min budget) gave the reader only 8 min: it was still reading documents correctly, no list yet. Not a bug;
# my smoke budget was too short. At 3 h it gets 30 min, at 6 h 30 min (cap). So: run r15's B arm now, beside r15 A.
cat > ~/r15t.sh <<'SH'
#!/usr/bin/env bash
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
W1=heat-rejection-life-cycle-cost,mv-conveyance-study,lv-cable-sizing,foundation-strategy,frame-extension-method,cooling-water-flush-plan
OUT=r15ta; rm -rf /home/ple/ple/runs/$OUT; log "r15ta start (late B arm, PLE_SPECLIST, 6 h)"
uv run python eval/run.py ~/ple-dev-r15t --env-file ~/secrets/local.env --trials 6 --out /home/ple/ple/runs/$OUT --tasks $W1 > ~/$OUT.log 2>&1
log "$OUT graded"; bash ~/evidence_pack.sh $OUT >> ~/plan.log 2>&1
cd ~/ple-ops && git add results/runs/$OUT && git commit -q -m "evidence $OUT" && timeout 120 git pull -q --rebase && timeout 120 git push -q origin HEAD:main || true
SH
chmod +x ~/r15t.sh
grep -q PLE_SPECLIST=1 ~/ple-dev-r15t/* -r 2>/dev/null && echo "r15t entry has speclist" || grep -rl SPECLIST ~/ple-dev-r15t | head -2
sudo systemd-run --uid=ple --unit=ple-r15t --property=WorkingDirectory=/home/ple bash /home/ple/r15t.sh && sleep 5 && systemctl is-active ple-r15t
# re-queue r13 and r14 without the smoke guard; wait for the late arm so at most 12 containers run
for n in 0140-r13-speclist-paired 0150-r14-speclist-replicate; do
  src=$(ls ~/queue/$n.sh ~/queue/*/$n.sh 2>/dev/null | head -1); echo "src $src"
  new=~/queue/$(echo $n | sed 's/^0140/0170/;s/^0150/0180/').sh
  sed -e '/^# SPECGUARD/,+1d' "$src" > $new
  sed -i '2a\
while systemctl is-active -q ple-r15t; do sleep 120; done' $new
  bash -n $new && sed -n 1,5p $new
done
ls ~/queue | grep sh
