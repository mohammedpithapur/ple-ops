# timeout: 200
d=$(ls -d /home/ple/ple/runs/s29a/attempt1/jobs/*/data-center-site-model__*/ | head -1); l=$(ls $d/agent/*.txt | head -1)
grep -h -o -E "harness: \[[a-z]+\] [^\"]{0,140}" $l | cut -c1-170 | tail -40
grep -h -o -E "(untouched|unchanged|template|still the)[^\"]{0,160}" $l | sort | uniq -c | sort -rn | head -5 | cut -c1-200
