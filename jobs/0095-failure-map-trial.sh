# timeout: 120
# Trial run of the failure map on all29 so far (all29b will override the missing tasks later).
python3 <(curl -s https://raw.githubusercontent.com/mohammedpithapur/ple-harness/main/dev/failure_map.py) /home/ple/ple/runs/all29 2>&1 | head -50
