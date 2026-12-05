# timeout: 200
R=/home/ple/ple/runs/verify-gated-engineer-20261204-200452
T=$(ls -d $R/attempt1/jobs/*/mv-conveyance-study__*/ | head -1)
find $T -maxdepth 6 \( -name "*.zip" -o -name "*.xlsx" -o -name "*.csv" -o -name "*.json" \) | sed "s#$T##" | head -30
ls $R; ls $R/attempt1 | head; ls $R/artifacts 2>/dev/null | head
cd ~/ple && source ~/.local/bin/env && uv run python eval/run.py --help 2>&1 | head -40
