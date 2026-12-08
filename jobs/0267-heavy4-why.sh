# timeout: 180
d=/home/ple/ple/runs/heavy4a
for t in $(ls -d $d/attempt*/jobs/*/*__*); do echo "=== $t"; ls $t; cat $t/exception.txt 2>/dev/null | tail -8; python3 -c "import json,sys;r=json.load(open('$t/result.json'));print({k:r.get(k) for k in ['exception_info','verifier_result','started_at','finished_at']})" 2>/dev/null | cut -c1-600; ls $t/agent 2>/dev/null | head; tail -3 $t/agent/*.txt 2>/dev/null | cut -c1-300; done
tail -30 ~/queue/0027-heavy4.log | cut -c1-300
