# timeout: 120
for N in base kit scan; do echo "== $N"; head -12 ~/probe-$N-splice.txt | cut -c1-200; done
P=/home/ple/ple/runs/probe-scan; ls $P | head; find $P -maxdepth 5 -name "*register*" | head -5
for T in $P/attempt1/jobs/*/*__*/; do echo "-- $(basename $T)"; ls $T/artifacts 2>/dev/null | head -5; tail -3 $T/agent/*.log 2>/dev/null | cut -c1-160; done
tail -5 ~/probe-scan.log | cut -c1-200
