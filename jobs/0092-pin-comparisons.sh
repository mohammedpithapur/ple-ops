# timeout: 120
# main now has the IFC/script checks + register completion. Kimi (cross-model vs Nemotron all29) and the six-hour
# test (vs the 3 h all29 runs) must use the same code as all29 (ba26a39), so pin them; restore main after the A/B.
for f in ~/chain_kimi.sh ~/chain_6h.sh; do
  sed -i 's#git -C ~/ple-harness pull -q;#git -C ~/ple-harness fetch -q; git -C ~/ple-harness checkout -q ba26a39;#' $f
  grep -n "ple-harness.*ba26a39" $f | head -2
done
grep -q "checkout -q main" ~/chain_ab.sh || echo 'git -C ~/ple-harness checkout -q main && git -C ~/ple-harness pull -q' >> ~/chain_ab.sh
tail -1 ~/chain_ab.sh; tail -3 ~/plan.log | cut -c1-100
