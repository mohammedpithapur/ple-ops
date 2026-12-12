# timeout: 120
# runs whenever the VM is next up: is the free NVIDIA GLM endpoint answering again?
date -u; ls ~/queue | grep sh
set -a; . ~/secrets/local.env; set +a
for k in NVIDIA_API_KEY NVIDIA_API_KEY_2 NVIDIA_API_KEY_3; do v="${!k}"; [ -z "$v" ] && continue
 code=$(curl -s -o /tmp/r.json -w '%{http_code}' https://integrate.api.nvidia.com/v1/chat/completions -H "Authorization: Bearer $v" -H 'Content-Type: application/json' -d '{"model":"z-ai/glm-5.3-flash","messages":[{"role":"user","content":"say ok"}],"max_tokens":20}')
 echo "$k http=$code $(head -c 160 /tmp/r.json)"; done
