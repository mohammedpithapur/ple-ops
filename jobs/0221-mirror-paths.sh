# timeout: 120
cd ~/ple; f=$(ls eval/dev_set.yaml 2>/dev/null || find . -name dev_set.yaml | head -1); echo "file $f"
python3 - "$f" <<'PY'
import sys, re
t = open(sys.argv[1]).read()
for task in ("lv-cable-sizing", "foundation-strategy", "frame-extension-method", "eor-review-corrections"):
    i = t.find(task); seg = t[i:i+1500]
    print("==", task); print("\n".join(l for l in seg.splitlines()[:30] if "filesystem" in l or "final_message" in l or "deliver" in l)[:900])
PY
d=$(ls -d /home/ple/ple/runs/3strong/attempt*/jobs/*/lv-cable-sizing__*/ | head -1); echo "== lv 3strong artifacts"; find $d -path '*filesystem*' -name '*.xlsx' -o -path '*filesystem*' -name '*.zip' 2>/dev/null | sed "s|$d||" | head -10
