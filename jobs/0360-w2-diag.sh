# timeout: 150
tail -8 ~/plan.log | cut -c1-200
d=$(ls -d /home/ple/ple/runs/r13pb/attempt1/jobs/dev/seismic*/ | head -1); f=$d/agent/verify-gated-engineer.txt; wc -l $f
grep -aE "work: done|thin gate|429|Error code|model call|failed" $f | sort | uniq -c | sort -rn | head -8 | cut -c1-220
tail -5 $f | cut -c1-250
set -a; . ~/secrets/local.env; set +a
for k in NVIDIA_API_KEY NVIDIA_API_KEY_2 NVIDIA_API_KEY_3; do v="${!k}"; echo "$k $(curl -s -o /dev/null -w '%{http_code}' https://integrate.api.nvidia.com/v1/chat/completions -H "Authorization: Bearer $v" -H 'Content-Type: application/json' -d '{"model":"z-ai/glm-5.3-flash","messages":[{"role":"user","content":"ok"}],"max_tokens":5}')"; done
