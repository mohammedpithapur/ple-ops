# timeout: 30
sed -i 's#EXTRA_ENV="PLE_RESERVE=1 PLE_SUPNOTE=1 PLE_CONVENTIONS=1"#EXTRA_ENV="PLE_RESERVE=1 PLE_SUPNOTE=1 PLE_CONVENTIONS=1 PLE_REQBRIEF=1"#' ~/chain_hygiene.sh; grep -o 'EXTRA_ENV="[^"]*"' ~/chain_hygiene.sh; tmux ls | grep -E "hygiene|ultra"; tail -1 ~/plan.log | cut -c1-100
