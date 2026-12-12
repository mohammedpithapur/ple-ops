# timeout: 60
pgrep -af "eval/run.py" | cut -c1-150
sudo journalctl -u ple-batchq -n 8 --no-pager | cut -c1-200
ps -ef | grep -E "batchq|queue/0" | grep -v grep | cut -c1-160
