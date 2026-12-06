# timeout: 60
# Use spare capacity: run the 10 missing tasks (5 at a time) and Kimi (4 at a time) side by side: 9 environments,
# the load the VM handled in full1/full2 once images were built. Only if chain_kimi has not started yet.
if pgrep -f "chain_kimi.sh" >/dev/null || pgrep -f "chain_missing.sh" >/dev/null; then echo "already started: leave sequential"; exit 0; fi
sed -i 's#^bash ~/chain_missing.sh$#bash ~/chain_missing.sh \&#' ~/chain_kimi.sh
sed -i 's#--trials 6#--trials 4#' ~/chain_kimi.sh
grep -q '^wait$' ~/chain_kimi.sh || echo 'wait' >> ~/chain_kimi.sh
grep -n "chain_missing\|--trials\|^wait" ~/chain_kimi.sh
