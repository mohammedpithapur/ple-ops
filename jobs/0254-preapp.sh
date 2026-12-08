# timeout: 200
d=$(ls -d /home/ple/ple/runs/sub10a/attempt1/jobs/*/pre-application*/ | head -1); ls -la $d | head; ls -la $d/agent | tail -3
l=$(ls $d/agent/*.txt 2>/dev/null | head -1); [ -n "$l" ] && { stat -c '%y' $l; grep -h -o -E 'harness: \[[a-z]+\] [^"]{0,160}' $l | tail -8; }
tail -5 $d/trial.log 2>/dev/null | cut -c1-200
docker ps --format '{{.Names}} {{.Status}}' | head
tail -3 ~/sub10a.log | cut -c1-200
