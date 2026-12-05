# timeout: 120
C=$(docker ps --format '{{.Names}}' | grep foundation | head -1)
docker exec $C sh -c 'ls -la /filesystem/ /filesystem/output 2>&1 | head -30; ls -la /filesystem/dc_structural__foundation_strategy__blind/output; ls -la /tmp/ple_work | head -40; head -c 600 /tmp/ple_work/facts.json; echo; wc -c /tmp/ple_work/notes.md'
