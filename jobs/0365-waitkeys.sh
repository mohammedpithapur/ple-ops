# timeout: 60
cat > ~/queue/0205-wait-keys.sh <<'SH'
#!/usr/bin/env bash
# wait (up to 5 h) for the free NVIDIA quota to reset, then queue r14 wave 1
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
set -a; . ~/secrets/local.env; set +a
for i in $(seq 1 30); do
  c=$(curl -s -o /dev/null -w '%{http_code}' https://integrate.api.nvidia.com/v1/chat/completions -H "Authorization: Bearer $NVIDIA_API_KEY" -H 'Content-Type: application/json' -d '{"model":"z-ai/glm-5.3-flash","messages":[{"role":"user","content":"ok"}],"max_tokens":5}')
  if [ "$c" = 200 ]; then log "keys back (check $i)"; cp ~/queue/done/0200-r14-binder-w1.sh ~/queue/0210-r14-binder-w1.sh; exit 0; fi
  sleep 600
done
log "keys still refused after 5 h; r14 not run"
SH
bash -n ~/queue/0205-wait-keys.sh && ls ~/queue | grep sh
