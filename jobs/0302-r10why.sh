# timeout: 120
t=$(ls -d /home/ple/ple/runs/r10a/attempt1/jobs/*/lv-cable-sizing__* | head -1)
grep -n "check-\|checker\|PhaseSession\|Traceback\|Error" $t/agent/*.txt | head -40 | cut -c1-300
