# timeout: 60
# smoke 0135 hit KeyError '"id"' in the spec reader (brace bug, fixed in harness 1a94d15); rerun it before r13's guard
f=$(ls ~/queue/0135-speclist-smoke.sh ~/queue/*/0135-speclist-smoke.sh 2>/dev/null | head -1)
cp "$f" ~/queue/0137-speclist-smoke2.sh && bash -n ~/queue/0137-speclist-smoke2.sh && ls ~/queue | grep sh
tail -3 ~/plan.log
