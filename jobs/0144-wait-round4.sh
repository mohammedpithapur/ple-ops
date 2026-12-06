# timeout: 2700
for i in $(seq 1 125); do grep -q "flood round 4 graded" ~/plan.log && break; sleep 20; done; cat ~/flood_report4.txt; df -h / | tail -1
