# timeout: 120
set -a; . ~/secrets/local.env; set +a
K=$(env | grep -E '^NVIDIA_API_KEY[0-9_]*=' | head -1 | cut -d= -f2-)
curl -s -H "Authorization: Bearer $K" https://integrate.api.nvidia.com/v1/models | python3 -c "
import json,sys; d=json.load(sys.stdin)['data']; ids=sorted(m['id'] for m in d); print(len(ids),'models')
import re
keep=[i for i in ids if re.search(r'deepseek|qwen|glm|kimi|moonshot|minimax|gpt-oss|nemotron|llama-4|mistral-large|grok|gemma|ultra|coder|devstral|magistral|step|seed|ernie|hunyuan',i,re.I)]
print('\n'.join(keep))"
