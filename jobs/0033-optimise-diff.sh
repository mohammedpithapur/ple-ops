# timeout: 200
for R in verify-gated-engineer-20261205-041408 verify-gated-engineer-20261204-235032 verify-gated-engineer-20261204-200452; do
  for t in emergency-spillway-check fire-test-validation-memo; do
    for T in /home/ple/ple/runs/$R/attempt1/jobs/*/${t}__*/; do
      [ -d "$T" ] || continue
      echo "== $R $t: $(grep -ao 'harness: \[pipeline\] [a-z0-9+:-]*: \(start\|done\|PASS\|not passed\)[^"]\{0,30\}' $T/agent/verify-gated-engineer.txt | sed 's/harness: \[pipeline\] //' | tr '\n' '|' | cut -c1-700)"
      ls -la $T/artifacts 2>/dev/null | head -5; find $T -name "*.docx" -o -name "*.md" -path "*output*" 2>/dev/null | head -3 | xargs -r ls -la 2>/dev/null | awk '{print $5, $9}'
    done
  done
done
