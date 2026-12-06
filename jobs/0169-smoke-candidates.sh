# timeout: 400
cd ~/ple-flood && source ~/.local/bin/env; set -a; . ~/secrets/local.env; set +a
for m in mistralai/mistral-large-4-1t-a52b stepfun-ai/step-5-preview z-ai/glm-5.3-flash minimaxai/minimax-m3.1-flash; do
  timeout 90 uv run --no-project --with openai python dev/smoke_model.py $m 2>&1 | grep -v -i "key\|token\|Download\|Installed" | tail -1 | cut -c1-200
done
