# timeout: 120
# gpt-oss-120b is end-of-life on NVIDIA (410): stop chain3 before it runs a doomed job; list what NVIDIA still serves.
tmux kill-session -t chain3 2>/dev/null; tmux ls
set -a; source ~/secrets/local.env; set +a
K=${MODEL_API_KEY%%,*}
curl -s -m 60 https://integrate.api.nvidia.com/v1/models -H "Authorization: Bearer $K" | python3 -c 'import json,sys; ids=[m["id"] for m in json.load(sys.stdin)["data"]]; print(len(ids)); print([i for i in ids if any(k in i.lower() for k in ("gpt-oss","oss","openai","gemini","gemma","qwen3","deepseek","llama-4","kimi","glm","nemotron"))])'
