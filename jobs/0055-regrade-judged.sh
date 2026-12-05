# timeout: 3000
# Server-style regrade of full1's judged tasks (in-run judge is noisy).
R=/home/ple/ple/runs/verify-gated-engineer-20261205-041408
A=$(ls -d $R/artifacts 2>/dev/null || ls -d ~/ple-dev-full/artifacts 2>/dev/null); echo "artifacts: $A"
cd ~/ple && source ~/.local/bin/env
G=/home/ple/ple/runs/full1-judged-regrade; rm -rf $G
timeout 2900 uv run python eval/run.py --artifacts ~/ple-dev-full --tasks fire-test-validation-memo,emergency-spillway-check --env-file ~/secrets/local.env --out $G > ~/full1-regrade.log 2>&1
python3 ~/ple-harness/dev/report.py $G 2>&1 | grep -E "score=|mean="
tail -3 ~/full1-regrade.log | cut -c1-200
