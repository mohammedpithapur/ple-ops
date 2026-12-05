# timeout: 1800
# Apples to apples: full1's judged deliverables graded the server way (--artifacts), 2x.
cd ~/ple && source ~/.local/bin/env
R=/home/ple/ple/runs/verify-gated-engineer-20261205-041408
E=/home/ple/jv-entry-f1; rm -rf $E; cp -r ~/ple-dev-full $E; rm -rf $E/artifacts; mkdir -p $E/artifacts
for t in fire-test-validation-memo emergency-spillway-check; do cp -r $R/artifacts/$t $E/artifacts/ 2>/dev/null || echo "no artifacts for $t"; done
cp $R/artifacts/manifest.json $E/artifacts/ 2>/dev/null; ls $E/artifacts
for i in 1 2; do
  O=/home/ple/ple/runs/jvf1-$i; rm -rf $O
  timeout 800 uv run python eval/run.py --artifacts $E --tasks fire-test-validation-memo,emergency-spillway-check --env-file ~/secrets/local.env --out $O > /tmp/jvf1-$i.log 2>&1
  python3 ~/ple-harness/dev/report.py $O 2>&1 | grep -E "fire-test|spillway" | cut -c1-80 | sed "s/^/$i /"
done
