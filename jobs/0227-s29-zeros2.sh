# timeout: 200
d=$(ls -d /home/ple/ple/runs/s29a/attempt*/jobs/*/data-hall-mep-routing-offset__*/ | head -1)
python3 -c "import json;print(json.load(open('$d/verifier/metrics.json'))['reason'][-700:])"
l=$(ls $d/agent/*.txt | head -1); echo "-- offset agent tail"; grep -h -E "gate|GATE|dry|ERR|Traceback|left|phase|deliver|time" $l | tail -12 | cut -c1-220
d=$(ls -d /home/ple/ple/runs/s29a/attempt*/jobs/*/data-center-site-model__*/ | head -1)
l=$(ls $d/agent/*.txt | head -1); echo "-- site agent tail"; tail -c 1500 $l | tr '\n' ' ' | cut -c1-1500; echo; ls -la $d/artifacts* $d/deliverables* 2>/dev/null | head; find $d -name "*.ifc" | head
