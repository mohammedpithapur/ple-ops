# ple-ops (private)

Job channel between Claude and the PLE VM. Private on purpose: results can hold dev-task content,
which the dataset terms forbid publishing.

- `jobs/NNNN-name.sh`: pushed by Claude; the VM runs each once, in name order (`# timeout: N`, default 900 s)
- `results/NNNN-name.log` / `.done`: output and exit code, pushed by the VM
- `status/heartbeat.txt`: VM status every 10 minutes
- `KEEP_AWAKE_UNTIL`: epoch seconds; the VM does not stop itself before then
- Never print secrets (`~/secrets/local.env`) in a job.
