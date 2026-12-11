# timeout: 180
d=$(ls -d /home/ple/ple/runs/r13pa/attempt1/jobs/dev/heat-rejection*/ | head -1); f=$d/agent/verify-gated-engineer.txt
wc -l $f; a=$(grep -an "work: start" $f | head -1 | cut -d: -f1); sed -n "$a,$((a+25))p" $f | cut -c1-250
grep -aiE "harness: (model|rate|stall|empty|nudge|compact)" $f | sort | uniq -c | sort -rn | head -10 | cut -c1-220
ls $d/agent; tail -5 ~/plan.log
set -a; . ~/secrets/local.env; set +a
for k in NVIDIA_API_KEY NVIDIA_API_KEY_2 NVIDIA_API_KEY_3; do v="${!k}"; [ -z "$v" ] && continue
 code=$(curl -s -o /tmp/r.json -w '%{http_code}' https://integrate.api.nvidia.com/v1/chat/completions -H "Authorization: Bearer $v" -H 'Content-Type: application/json' -d '{"model":"z-ai/glm-5.3-flash","messages":[{"role":"user","content":"say ok"}],"max_tokens":20}')
 echo "$k http=$code $(head -c 200 /tmp/r.json)"; done
