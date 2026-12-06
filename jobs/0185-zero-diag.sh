# timeout: 120
for a in hygiene/attempt1 ultra/attempt1 ultrastrong/attempt1 ultrastrong/attempt2; do for d in /home/ple/ple/runs/$a/jobs/*/*__*/; do n=$(basename $d | sed 's/__.*//'); echo "== $a $n"; cat $d/exception.txt 2>/dev/null | grep -v "^ " | tail -2 | cut -c1-200
  L=$(ls $d/agent/*.txt 2>/dev/null | head -1); [ -n "$L" ] && grep -o -E "Traceback|Error[A-Za-z]*: [^'\"]{0,120}|harness: \[[a-z]+\] (final|gate)[^'\"]{0,100}" $L | tail -3 | cut -c1-200; done; done 2>/dev/null | head -60
