# timeout: 120
d=$(ls -d /home/ple/ple/runs/r13ta/attempt1/jobs/dev/lv-cable*/ | head -1); f=$d/agent/verify-gated-engineer.txt
sed -n '800,927p' $f | grep -avE "printf '%s" | cut -c1-230 | head -45
