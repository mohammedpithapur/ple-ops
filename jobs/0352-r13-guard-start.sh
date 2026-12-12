# timeout: 120
systemctl is-active ple-batchq; tail -3 ~/plan.log; docker ps --format '{{.Names}}' | grep -c main
f=~/queue/0170-r13-speclist-paired.sh
grep -q KEYGUARD $f || sed -i '2a\
# KEYGUARD: abort the round if the model endpoint refuses a single request\
( set -a; . ~/secrets/local.env; set +a; c=$(curl -s -o /dev/null -w "%{http_code}" https://integrate.api.nvidia.com/v1/chat/completions -H "Authorization: Bearer $NVIDIA_API_KEY" -H "Content-Type: application/json" -d "{\\"model\\":\\"z-ai/glm-5.3-flash\\",\\"messages\\":[{\\"role\\":\\"user\\",\\"content\\":\\"ok\\"}],\\"max_tokens\\":5}"); [ "$c" = 200 ] ) || { echo "$(date -u +%FT%TZ) r13 aborted: model endpoint refused the key check" >> ~/plan.log; exit 0; }' $f
bash -n $f && sed -n 1,6p $f | cut -c1-150; grep -c "MIN_INTERVAL=9" $f
