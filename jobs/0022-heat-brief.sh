# timeout: 120
C=$(docker ps --format '{{.Names}}' | grep heat-rejection | head -1)
docker exec $C sh -c 'python3 - <<PY
import re, json
b = open("/tmp/ple_work/brief.md").read()
for m in re.finditer(r"\`\`\`(?:json)?\n(.*?)\`\`\`", b, re.S):
    if "path" in m.group(1) or "in\"" in m.group(1):
        print(m.group(1)[:2500]); break
PY
ls /filesystem/*/ | head -30'
