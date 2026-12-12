# timeout: 120
for t in lv-cable-sizing heat-rejection; do d=$(ls -d /home/ple/ple/runs/r13ta/attempt1/jobs/dev/$t*/ | head -1); f=$d/agent/verify-gated-engineer.txt
echo "=== $t"; grep -an "closure_bindings" $f | head -6 | cut -c1-400
a=$(grep -an "work-closure+0" $f | head -1 | cut -d: -f1); [ -n "$a" ] && sed -n "$a,$((a+14))p" $f | cut -c1-260; done
d=$(ls -d /home/ple/ple/runs/r13pa/attempt1/jobs/dev/heat*/ | head -1); grep -aE "exec_status|work: done|thin gate [0-9]:" $d/agent/verify-gated-engineer.txt | head -5 | cut -c1-200
