# timeout: 60
sed -i 's|^run ~/ple-dev-r9p r9pa $W1 \& sleep 300; run ~/ple-dev-r9t r9ta $W1 \& sleep 600$|run ~/ple-dev-r9p r9pa $W1 \& sleep 300; run ~/ple-dev-r9t r9ta $W1 \& wait|' ~/queue/0100-r9-paired.sh
bash -n ~/queue/0100-r9-paired.sh && sed -n '/^run ~/p' ~/queue/0100-r9-paired.sh
