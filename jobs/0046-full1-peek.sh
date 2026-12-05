# timeout: 120
# Peek at full1: which tasks finished and their in-run scores (judge noise: regrade later).
grep -aE "score|reward|finished|Trial" ~/full1.log | grep -av '^ ' | tail -15 | cut -c1-200
