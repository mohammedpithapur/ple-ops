# timeout: 300
# gptoss1: all 9 tasks on our harness with openai/gpt-oss-120b (NVIDIA), same code/settings as full2, after full2.
# First a one-call smoke test now (no secrets printed) so a missing model is found today, not tonight.
set -a; source ~/secrets/local.env; set +a
K=${MODEL_API_KEY%%,*}
curl -s -m 60 https://integrate.api.nvidia.com/v1/chat/completions -H "Authorization: Bearer $K" -H 'Content-Type: application/json' \
  -d '{"model":"openai/gpt-oss-120b","messages":[{"role":"user","content":"Reply with the word OK."}],"max_tokens":200}' \
  | python3 -c 'import json,sys; d=json.load(sys.stdin); print("SMOKE", d.get("choices",[{}])[0].get("message",{}).get("content") or d)' 2>&1 | cut -c1-300
cat > ~/chain_gptoss.sh <<'SH'
#!/usr/bin/env bash
set -u
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
while tmux has-session -t chain2 2>/dev/null; do sleep 60; done
cd ~/ple && source ~/.local/bin/env
git -C ~/ple-harness pull -q; log "gptoss1 code $(git -C ~/ple-harness log --oneline -1 | cut -c1-60)"
MIN_INTERVAL=6 bash ~/ple-harness/dev/make_dev_entry.sh ~/ple-dev-gptoss openai/gpt-oss-120b pipeline 10800 >> ~/plan.log 2>&1
F=/home/ple/ple/runs/gptoss1; rm -rf $F; docker network prune -f >/dev/null 2>&1; log "gptoss1 start"
uv run python eval/run.py ~/ple-dev-gptoss --env-file ~/secrets/local.env --trials 9 --out $F \
  --tasks data-hall-mep-routing,wind-diaphragm-shear,mv-conveyance-study,heat-rejection-life-cycle-cost,frame-extension-method,lv-cable-sizing,foundation-strategy,fire-test-validation-memo,emergency-spillway-check > ~/gptoss1.log 2>&1
python3 ~/ple-harness/dev/report.py $F > ~/gptoss1_report.txt 2>&1
for T in $F/attempt1/jobs/*/*__*/; do [ -f $T/verifier/metrics.json ] && { echo "== $(basename $T)"; grep -o '"register_[a-z_]*": [0-9.]*\|"hard_pass_rate": [0-9.]*\|"mean_p": [0-9.]*\|"combined_score": [0-9.]*\|"valid": [0-9.]*' $T/verifier/metrics.json | tr '\n' ' '; echo; }; done >> ~/gptoss1_report.txt
log "gptoss1 graded"
SH
chmod +x ~/chain_gptoss.sh
tmux kill-session -t chain3 2>/dev/null
tmux new-session -d -s chain3 "bash ~/chain_gptoss.sh"; sleep 2; tmux ls
