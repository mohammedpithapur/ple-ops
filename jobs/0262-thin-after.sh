# timeout: 200
tail -15 ~/queue/0025-thin-smoke.log | cut -c1-200; echo ---; tail -6 ~/thinsmoke.log 2>/dev/null | cut -c1-250
ls /home/ple/ple/runs/thinsmoke 2>/dev/null | head; ls /home/ple/ple/runs/thinsmoke/attempt1/jobs/*/ 2>/dev/null | head -12
echo ---; tail -4 ~/heavy4a.log 2>/dev/null | cut -c1-200; cd ~/ple-ops && git remote -v | head -1
