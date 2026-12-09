# timeout: 120
t=$(ls -d /home/ple/ple/runs/r5b/attempt1/jobs/*/data-center-site-model__* | head -1)
sed -n 85,130p $t/agent/verify-gated-engineer.txt | cut -c1-400
t=$(ls -d /home/ple/ple/runs/r5b/attempt1/jobs/*/cooling-water-flush-plan__* | head -1)
echo ======; grep -n "harness:" $t/agent/verify-gated-engineer.txt | sed -n '40,200p' | grep -v "harness: bash\|harness: read_file\|harness: write_file" | cut -c1-300
grep -c "harness: bash\|harness: read_file\|harness: write_file" $t/agent/verify-gated-engineer.txt
