# timeout: 90
set -a; . ~/secrets/local.env; set +a
ok=0; for k in NVIDIA_API_KEY NVIDIA_API_KEY_2 NVIDIA_API_KEY_3; do v="${!k}"; c=$(curl -s -o /dev/null -w '%{http_code}' https://integrate.api.nvidia.com/v1/chat/completions -H "Authorization: Bearer $v" -H 'Content-Type: application/json' -d '{"model":"z-ai/glm-5.3-flash","messages":[{"role":"user","content":"ok"}],"max_tokens":5}'); echo "$k $c"; [ "$c" = 200 ] && ok=$((ok+1)); done
if [ $ok = 3 ]; then cp ~/queue/done/0200-r14-binder-w1.sh ~/queue/0210-r14-binder-w1.sh && echo "queued 0210"; else echo "not queued: keys refused"; fi
