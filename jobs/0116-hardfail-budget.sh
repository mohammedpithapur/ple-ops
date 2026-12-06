# timeout: 240
bash ~/vm_status.sh 2>/dev/null | tail -8
nproc; uptime
R=/home/ple/ple/runs/all29/attempt1/jobs
T=$(ls -d $R/*/frame-extension-method__*/ | head -1); echo "== layout of one trial: $T"; find $T/verifier -maxdepth 2 | head -20
