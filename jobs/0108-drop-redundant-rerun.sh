# timeout: 60
# eval/run.py already retries evaluator faults by itself: all29 is on attempt 3 with the 8 failed tasks.
# The separate missing-10 rerun would repeat them; drop it, run Kimi 6 at a time after all29.
sed -i '/^bash ~\/chain_missing.sh &$/d' ~/chain_kimi.sh
sed -i 's#--trials 4#--trials 6#' ~/chain_kimi.sh
grep -n "chain_missing\|--trials\|^wait" ~/chain_kimi.sh
