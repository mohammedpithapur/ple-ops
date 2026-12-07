# timeout: 200
d=$(ls -d /home/ple/ple/runs/s29a/attempt3/jobs/*/backfeed-energization-reply__*/ | head -1)
tail -c 1500 $d/exception.txt; echo; grep -i -E "health|serve|mcp|memory|oom|killed|timeout" $d/trial.log | tail -12 | cut -c1-220
T=/home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks
for t in backfeed-energization-reply engineers-estimate-check fill-compaction-acceptance permission-to-operate-memo solar-supplemental-review solar-witness-test-package; do echo "== $t: $(grep -h -E 'cpus|memory|storage|timeout|mcp|services' $T/$t/task.toml 2>/dev/null | tr '\n' ' ' | cut -c1-260)"; done
dmesg 2>/dev/null | grep -i -E "out of memory|oom" | tail -3
