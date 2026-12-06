# timeout: 120
R=/home/ple/ple/runs/all29/attempt1/jobs
for t in frame-extension-method foundation-strategy fire-test-validation-memo data-hall-mep-routing; do T=$(ls -d $R/*/${t}__*/ | head -1)
 echo "== $t: $(ls $T | tr '\n' ' ') | verifier: $(ls $T/verifier 2>/dev/null | tr '\n' ' ')"
 python3 -c "import json,sys;d=json.load(open(sys.argv[1]));print({k:(str(v)[:150]) for k,v in d.items() if k in ('verifier_result','exception_info','agent_result','started_at','finished_at')})" $T/result.json 2>/dev/null
 tail -3 $T/agent/*.log 2>/dev/null | cut -c1-160
done
