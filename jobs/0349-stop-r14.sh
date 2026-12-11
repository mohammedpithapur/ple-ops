# timeout: 240
# Every NVIDIA key returns 429 on a single request since ~06:38Z: r13 got no model calls at all; r14 is burning VM time for nothing.
mv ~/queue/0180-r14-speclist-replicate.sh ~/queue-held-0180.sh 2>/dev/null
sudo systemctl stop ple-batchq; sleep 3
docker ps -q --filter name=env | xargs -r docker stop -t 20 >/dev/null; docker ps --format '{{.Names}}' | wc -l
echo "$(date -u +%FT%TZ) r14 stopped by hand: all NVIDIA keys 429 since 06:38Z" >> ~/plan.log
set -a; . ~/secrets/local.env; set +a
for m in z-ai/glm-5.3-flash meta/llama-3.3-70b-instruct qwen/qwen3-next-80b-a3b-instruct; do
 code=$(curl -s -o /tmp/r.json -w '%{http_code}' https://integrate.api.nvidia.com/v1/chat/completions -H "Authorization: Bearer $NVIDIA_API_KEY" -H 'Content-Type: application/json' -d "{\"model\":\"$m\",\"messages\":[{\"role\":\"user\",\"content\":\"say ok\"}],\"max_tokens\":10}")
 echo "$m http=$code $(head -c 120 /tmp/r.json)"; done
curl -s -D - -o /dev/null https://integrate.api.nvidia.com/v1/chat/completions -H "Authorization: Bearer $NVIDIA_API_KEY" -H 'Content-Type: application/json' -d '{"model":"z-ai/glm-5.3-flash","messages":[{"role":"user","content":"ok"}],"max_tokens":5}' | grep -iE "retry|ratelimit|x-" | head -8
