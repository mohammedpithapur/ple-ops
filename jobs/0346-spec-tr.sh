# timeout: 120
c=$(docker ps --format '{{.Names}}' | grep main | grep lv-cable-sizing__txfednv | head -1)
docker exec $c sh -c 'grep -a "\[spec\]" /tmp/ple_work/transcript.log | tail -8 | cut -c1-400; echo; ls -la /tmp/ple_work/spec/ | head; grep -ac "\[spec\]" /tmp/ple_work/transcript.log'
d=$(ls -d /home/ple/ple/runs/r13t*/attempt1/jobs/dev/lv-cable-sizing*/ | head -1); f=$d/agent/verify-gated-engineer.txt
grep -an "spec\]" $f | grep -v "printf" | tail -5 | cut -c1-300
grep -aE "model call failed|rate limited|finish=length|stall" $f | sort | uniq -c | sort -rn | head -8 | cut -c1-200
