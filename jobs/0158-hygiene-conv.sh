# timeout: 30
sed -i 's#EXTRA_ENV="PLE_RESERVE=1 PLE_SUPNOTE=1"#EXTRA_ENV="PLE_RESERVE=1 PLE_SUPNOTE=1 PLE_CONVENTIONS=1"#' ~/chain_hygiene.sh; grep EXTRA_ENV ~/chain_hygiene.sh | cut -c1-90; grep -c "kimi1 graded" ~/plan.log
