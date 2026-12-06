# timeout: 200
cd ~/ple-flood && source ~/.local/bin/env; set -a; . ~/secrets/local.env; set +a
timeout 150 uv run --no-project --with openai python dev/smoke_model.py nvidia/nemotron-3-ultra-550b-a55b 2>&1 | grep -v -i "key\|token" | tail -15
