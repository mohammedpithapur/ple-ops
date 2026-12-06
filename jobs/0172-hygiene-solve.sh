# timeout: 30
sed -i 's#PLE_REQBRIEF=1"#PLE_REQBRIEF=1 PLE_SOLVE=1"#' ~/chain_hygiene.sh; grep -o 'EXTRA_ENV="[^"]*"' ~/chain_hygiene.sh
