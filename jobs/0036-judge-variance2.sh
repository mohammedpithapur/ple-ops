# timeout: 3300
# Judge variance, properly: grade the same saved deliverables 3x with --artifacts (harness does not run).
cd ~/ple && source ~/.local/bin/env
uv run python eval/run.py --help 2>&1 | sed -n '/--artifacts/,$p' | head -12
E=/home/ple/jv-entry; rm -rf $E; cp -r ~/ple-dev-cf $E; rm -rf $E/artifacts; mkdir -p $E/artifacts
cp -r /home/ple/ple/runs/verify-gated-engineer-20261204-200452/artifacts/fire-test-validation-memo $E/artifacts/
cp -r /home/ple/ple/runs/verify-gated-engineer-20261204-235032/artifacts/emergency-spillway-check $E/artifacts/
cp /home/ple/ple/runs/verify-gated-engineer-20261204-200452/artifacts/manifest.json $E/artifacts/ 2>/dev/null
ls $E/artifacts
for i in 1 2 3; do
  O=/home/ple/ple/runs/jv2-$i; rm -rf $O
  timeout 1000 uv run python eval/run.py $E --artifacts $E --tasks fire-test-validation-memo,emergency-spillway-check --env-file ~/secrets/local.env --out $O > /tmp/jv2-$i.log 2>&1
  echo "run $i exit $?"; grep -av '^ ' /tmp/jv2-$i.log | tail -4 | cut -c1-200
  python3 ~/ple-harness/dev/report.py $O 2>&1 | grep -E "fire-test|spillway" | cut -c1-90
done
