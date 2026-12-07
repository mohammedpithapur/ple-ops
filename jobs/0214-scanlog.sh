# timeout: 120
for a in 3strong 3pipe 3plain; do for t in mv-conveyance-study heat-rejection-life-cycle-cost lv-cable-sizing; do d=$(ls -d /home/ple/ple/runs/$a/attempt*/jobs/*/${t}__*/ 2>/dev/null | head -1); [ -z "$d" ] && continue
  echo "$a $t: $(grep -h -o 'regflood scan: [^"]*' $d/agent/*.txt 2>/dev/null | head -2 | cut -c1-300)"; done; done
