# timeout: 2400
for i in $(seq 1 110); do [ -f ~/flood_report3.txt ] && break; sleep 20; done; cat ~/flood_report3.txt 2>/dev/null || echo "not done"
