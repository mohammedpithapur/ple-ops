# timeout: 60
sed -i 's|EXTRA_ENV="PLE_THIN=1 PLE_REQBRIEF=1"|EXTRA_ENV="PLE_THIN=1 PLE_REQBRIEF=1 PLE_FLOODNOTE=1"|' ~/queue/0040-r3-thin.sh && bash -n ~/queue/0040-r3-thin.sh && grep -n EXTRA_ENV ~/queue/0040-r3-thin.sh
