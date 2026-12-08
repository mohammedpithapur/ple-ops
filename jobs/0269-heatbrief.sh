# timeout: 900
date -u; tail -3 ~/plan.log; ls ~/queue
d=$(find /home/ple -maxdepth 6 -type d -name "*heat*" 2>/dev/null | grep -iv runs | head -5); echo "$d"
src=$(find /home/ple -maxdepth 8 -type d -name "final_batch4__mechanical_task3_ct_heat_lcc__blind" 2>/dev/null | grep -v runs | head -1); echo "SRC=$src"
[ -n "$src" ] || exit 0
find "$src" -type f | sed 's/.*\.//' | sort | uniq -c
find "$src" -type f -name "*.pdf" -size +15M | head
rm -rf /tmp/hb && mkdir /tmp/hb && cd ~/ple-entry-check 2>/dev/null || { rm -rf ~/ple-entry-check; git clone -q -b main https://github.com/mohammedpithapur/ple-harness ~/ple-entry-check; cd ~/ple-entry-check; }
git pull -q; /usr/bin/time -f "%e s" timeout 300 python3 reqscan.py "$src" /tmp/hb 600 240 | tail -3
ls -la /tmp/hb
python3 - <<'PY'
import harness,subprocess
s=harness.REQBRIEF_SCRIPT
open('/tmp/hb/rb.py','w').write(s)
out=subprocess.run(['python3','/tmp/hb/rb.py','/tmp/hb',str(harness.REQBRIEF_CAP)],capture_output=True,text=True)
print("BRIEF LINES", len(out.stdout.strip().splitlines()), "ERR", out.stderr[-500:])
print(out.stdout[:800])
PY
