# timeout: 120
c=$(docker ps --format '{{.Names}}' | grep main | grep lv-cable-sizing__txfednv | head -1)
docker exec $c sh -c 'ls /logs/agent 2>/dev/null; f=$(ls /logs/agent/*.txt 2>/dev/null | head -1); echo "f=$f"; grep -an "spec" $f | grep -v "^.*exec {\"command\": \"mkdir -p /tmp/ple_work && printf" | head -30 | cut -c1-300'
