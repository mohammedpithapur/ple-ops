# timeout: 300
# kimi1: all 9 tasks on our harness with moonshotai/kimi-k3.1-pro (NVIDIA), same code/settings as full2, after full2.
# First a one-call smoke test now (no secrets printed) so a missing model is found today, not tonight.
set -a; source ~/secrets/local.env; set +a
K=${MODEL_API_KEY%%,*}
curl -s -m 60 https://integrate.api.nvidia.com/v1/chat/completions -H "Authorization: Bearer $K" -H 'Content-Type: application/json' \
  -d '{"model":"moonshotai/kimi-k3.1-pro","messages":[{"role":"user","content":"Reply with the word OK."}],"max_tokens":200}' \
  | python3 -c 'import json,sys; d=json.load(sys.stdin); print("SMOKE", d.get("choices",[{}])[0].get("message",{}).get("content") or d)' 2>&1 | cut -c1-300
cat > ~/chain_kimi.sh <<'SH'
#!/usr/bin/env bash
set -u
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
while tmux has-session -t chain2 2>/dev/null; do sleep 60; done
cd ~/ple && source ~/.local/bin/env
git -C ~/ple-harness pull -q; log "kimi1 code $(git -C ~/ple-harness log --oneline -1 | cut -c1-60)"
MIN_INTERVAL=6 bash ~/ple-harness/dev/make_dev_entry.sh ~/ple-dev-kimi moonshotai/kimi-k3.1-pro pipeline 10800 >> ~/plan.log 2>&1
F=/home/ple/ple/runs/kimi1; rm -rf $F; docker network prune -f >/dev/null 2>&1; log "kimi1 start"
uv run python eval/run.py ~/ple-dev-kimi --env-file ~/secrets/local.env --trials 6 --out $F \
  --tasks data-hall-mep-routing,wind-diaphragm-shear,mv-conveyance-study,heat-rejection-life-cycle-cost,frame-extension-method,lv-cable-sizing,foundation-strategy,fire-test-validation-memo,emergency-spillway-check > ~/kimi1.log 2>&1
python3 ~/ple-harness/dev/report.py $F > ~/kimi1_report.txt 2>&1
for T in $F/attempt1/jobs/*/*__*/; do [ -f $T/verifier/metrics.json ] && { echo "== $(basename $T)"; grep -o '"register_[a-z_]*": [0-9.]*\|"hard_pass_rate": [0-9.]*\|"mean_p": [0-9.]*\|"combined_score": [0-9.]*\|"valid": [0-9.]*' $T/verifier/metrics.json | tr '\n' ' '; echo; }; done >> ~/kimi1_report.txt
log "kimi1 graded"
SH
chmod +x ~/chain_kimi.sh
tmux kill-session -t chain3 2>/dev/null
tmux new-session -d -s chain3 "bash ~/chain_kimi.sh"; sleep 2; tmux ls
