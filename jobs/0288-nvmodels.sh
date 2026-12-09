# timeout: 120
set -a; . ~/secrets/local.env 2>/dev/null; set +a
K=$(echo "${NVIDIA_API_KEY:-$MODEL_API_KEY}" | cut -d, -f1)
curl -s https://integrate.api.nvidia.com/v1/models -H "Authorization: Bearer $K" | python3 -c "
import json,sys
d=json.load(sys.stdin)['data']
for m in sorted(x['id'] for x in d):
  if any(k in m.lower() for k in ['gpt-oss','maverick','gemma','glm','llama-4','qwen3','kimi','deepseek']): print(m)
"
for m in openai/gpt-oss-120b meta/llama-4-maverick-17b-128e-instruct; do
 echo "== $m"; curl -s -m 60 https://integrate.api.nvidia.com/v1/chat/completions -H "Authorization: Bearer $K" -H "Content-Type: application/json" -d "{\"model\":\"$m\",\"messages\":[{\"role\":\"user\",\"content\":\"Reply with OK\"}],\"max_tokens\":20}" | head -c 300; echo; done
