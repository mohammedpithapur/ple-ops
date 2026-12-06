# timeout: 120
# How often did a rollback restore a near-skeleton? Count rollback lines per run and show the best-snapshot label restored.
for r in full2 all29 mainflood hygiene ultra lad-glm53 lad-step5 lad-mistral missing; do n=$(grep -h -o "rollback: [^'\"]\{0,90\}" /home/ple/ple/runs/$r/attempt*/jobs/*/*/agent/*.txt 2>/dev/null | wc -l); t=$(grep -l "rollback: " /home/ple/ple/runs/$r/attempt*/jobs/*/*/agent/*.txt 2>/dev/null | wc -l); echo "$r: $n rollbacks in $t trials"; done
grep -h -o "best: [0-9]* defect(s) after [a-z0-9:._+-]*" /home/ple/ple/runs/{all29,full2}/attempt*/jobs/*/*/agent/*.txt 2>/dev/null | awk '{print $NF}' | sort | uniq -c | sort -rn | head -8
