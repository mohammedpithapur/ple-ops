# timeout: 600
# Forensics for data-hall-mep-routing / data-center-site-model. Never prints truth/expected files.
set +e
echo "### task dirs"
DH=$(find /home/ple -maxdepth 7 -type d -iname "*data_hall_mep*" -o -maxdepth 7 -type d -iname "*data-hall-mep-routing*" 2>/dev/null | grep -v '/runs/' | head -5); echo "$DH"
DC=$(find /home/ple -maxdepth 7 -type d \( -iname "*data_center_site*" -o -iname "*data-center-site-model*" \) 2>/dev/null | grep -v '/runs/' | head -5); echo "$DC"
for d in $DH $DC; do echo "--- tree $d"; find "$d" -maxdepth 3 \( -name '*.py' -o -name '*.sh' -o -name '*.toml' -o -name '*.md' -o -name '*.json' \) | grep -vi -E 'truth|expected|answer|solution' | head -60; done
echo "### data-hall grader: connectivity code"
for d in $DH; do for f in $(grep -rl -i -E "connectivity|unserved|joint_tolerance" "$d" --include=*.py 2>/dev/null | grep -vi -E 'truth|expected|solution'); do echo "=== FILE $f ($(wc -l <$f) lines)"; grep -n -i -E "def |connect|unserved|reach|joint|entry|entries|coverage|IfcCable|IfcPipe|IfcDuct|IfcFlow|busway|tray|chw|classify|predefined|ObjectType|Name" "$f" | head -150; done; done
echo "### data-center grader: building extraction"
for d in $DC; do for f in $(grep -rl -E "no_buildings|IfcBuilding" "$d" --include=*.py 2>/dev/null | grep -vi -E 'truth|expected|solution'); do echo "=== FILE $f ($(wc -l <$f) lines)"; grep -n -E "def |no_buildings|IfcBuilding|by_type|EXTRACTION|gate_errors|code\"|open\(" "$f" | head -80; done; done
echo "### trial dirs"
for r in r5b r7b; do for t in /home/ple/ple/runs/$r/attempt*/jobs/*/data-center-site-model__*; do echo "=== $t"; ls -la $t/agent 2>/dev/null | head -30;
  for f in $t/agent/*.txt; do echo "--- $f"; grep -c "" $f; done
  python3 - "$t" <<'PY'
import json,sys,os,glob
t=sys.argv[1]
try:
  r=json.load(open(t+'/result.json')); ai=r.get('agent_result') or {}
  print({k:ai.get(k) for k in ('n_input_tokens','n_cache_tokens','n_output_tokens')})
except Exception as e: print('result.json',e)
PY
  grep -h -E "empty turn|compact|finish|read_file|output limit|cut off" $t/agent/*.txt 2>/dev/null | cut -c1-300 | head -80
  echo "--- turn trace timeline (first 120 lines, 260 chars)"
  for f in $(grep -l -E "\[(work|work\+1|work-gate)" $t/agent/*.txt 2>/dev/null); do echo ">> $f"; grep -E "^[0-9]{2}:[0-9]{2}:[0-9]{2} \[" $f | cut -c1-260 | head -120; done
done; done
echo "### data-hall r7a trace: connectivity mentions and gate"
for t in /home/ple/ple/runs/r7a/attempt*/jobs/*/data-hall-mep-routing__*; do grep -h -i -E "connect|entry|gate" $t/agent/*.txt | cut -c1-300 | tail -40; done
