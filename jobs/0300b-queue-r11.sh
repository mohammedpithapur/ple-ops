# timeout: 120
sed -e 's/r9/r11/g; s/ple-r11/ple-r11/g' -e 's/EXTRA_ENV="PLE_THIN=1 PLE_REQBRIEF=1 PLE_REGFLOOD=0"/EXTRA_ENV="PLE_THIN=1 PLE_PLAINSTART=1 PLE_REGFLOOD=0"/' -e 's/# r11: paired test.*/# r11: paired, 3 h, same 12 tasks as r9: A = plain loop, B = plain start + end gate (PLE_PLAINSTART)/' ~/queue/../queue/0100-r9-paired.sh 2>/dev/null > /tmp/x || true
src=$(ls ~/queue/0100-r9-paired.sh ~/queue/done/0100-r9-paired.sh ~/queue/*/0100-r9-paired.sh 2>/dev/null | head -1); echo "src=$src"
sed -e 's/r9/r11/g' -e 's/EXTRA_ENV="PLE_THIN=1 PLE_REQBRIEF=1 PLE_REGFLOOD=0"/EXTRA_ENV="PLE_THIN=1 PLE_PLAINSTART=1 PLE_REGFLOOD=0"/' -e 's/^# r11: paired test.*/# r11: paired, 3 h, same 12 tasks as r9: A = plain loop, B = plain start + end gate/' "$src" > ~/queue/0120-r11-paired.sh
bash -n ~/queue/0120-r11-paired.sh && grep -n "EXTRA_ENV\|^# r11\|r11pa\|ple-dev-r11" ~/queue/0120-r11-paired.sh | head; ls ~/queue | grep sh
