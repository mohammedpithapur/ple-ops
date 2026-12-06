# timeout: 300
for i in $(seq 1 12); do grep -q "flood round 3 graded" ~/plan.log && break; sleep 20; done; cat ~/flood_report3.txt
