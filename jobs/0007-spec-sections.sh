# timeout: 600
# Submittal/deliverable sections of every dev task instruction (instructions only; never truth files).
F=$(find ~ -name instruction.md -not -path '*/runs/*' -not -path '*/uv/tools/*' 2>/dev/null | sort -u)
echo "count: $(echo "$F" | grep -c .)"; echo "$F" | head -40
OUT=~/ple-watch/specs; mkdir -p $OUT
for f in $F; do
  t=$(basename $(dirname $f)); [ -e "$OUT/$t.md" ] && [ "$(wc -l < $OUT/$t.md)" -gt 3 ] && continue; python3 - "$f" > "$OUT/$t.md" <<'PY'
import re, sys
s = open(sys.argv[1], encoding="utf-8", errors="replace").read()
lines = s.splitlines()
keep = set()
for i, l in enumerate(lines):
    if re.search(r"submittal|deliverable|submission\.zip|output/|register|sheet|column|must contain|named", l, re.I):
        for j in range(max(0, i-2), min(len(lines), i+25)): keep.add(j)
print(f"# {sys.argv[1]}  ({len(lines)} lines)\n")
prev = -2
for j in sorted(keep):
    if j != prev + 1: print("...")
    print(lines[j]); prev = j
PY
done
cd ~/ple-watch && git pull -q --rebase origin main && git add specs && git commit -qm "dev task spec sections" && (git push -q origin HEAD:main || (git pull -q --rebase origin main && git push -q origin HEAD:main)); ls specs | head -40; du -sh specs
