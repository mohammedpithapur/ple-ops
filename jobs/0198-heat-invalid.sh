# timeout: 120
d=$(ls -d /home/ple/ple/runs/lad-glm53/attempt*/jobs/*/heat*/ | head -1)
ls $d/verifier/; grep -v "^\s*$" $d/verifier/test-stdout.txt 2>/dev/null | grep -i -E "invalid|missing|valid|error|not found|expected|require" | head -12 | cut -c1-240
python3 -c "import json,sys; d=json.load(open(sys.argv[1])); print({k:v for k,v in d.items() if not isinstance(v,(dict,list))}); print([k for k in d])" $d/verifier/metrics.json 2>/dev/null | cut -c1-900
f=$(ls -d /home/ple/ple/runs/full2/attempt*/jobs/*/heat*/ | head -1); echo "== full2 heat valid:"; python3 -c "import json,sys; d=json.load(open(sys.argv[1])); print({k:v for k,v in d.items() if not isinstance(v,(dict,list))})" $f/verifier/metrics.json | cut -c1-500
echo "== deliverables glm vs full2"; ls -R $d/artifacts 2>/dev/null | head -20; find /home/ple/ple-dev-lad-glm53/artifacts/heat* -maxdepth 6 -type f 2>/dev/null | sed 's#.*/files/##' | head -15
