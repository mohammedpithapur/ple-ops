# timeout: 120
for a in hygiene ultrasingle ultra; do echo "== $a: $(ls -d /home/ple/ple/runs/$a/attempt* 2>/dev/null | xargs -n1 basename | tr '\n' ' ')"; tail -c 400 ~/$a.log | tr '\r' '\n' | grep -v '^\s*$' | tail -2 | cut -c1-180
  for L in /home/ple/ple/runs/$a/attempt*/jobs/*/*__*/agent/*.txt; do [ -f "$L" ] || continue; echo "   $(echo $L | sed 's#.*/jobs/[^/]*/##; s#__[^/]*/agent/# #') $(stat -c %y $L | cut -c12-19) $(grep -o 'harness: \[[a-z]*\] [a-z0-9:_.-]*' $L | tail -1)"; done; done
docker ps --format '{{.Names}} {{.Status}}' | grep env-main
