# timeout: 60
sed -i "s/PLE_GATEMORE=1\"/PLE_GATEMORE=1 PLE_HARDBIND=1\"/" ~/queue/0090-r8-thin.sh && bash -n ~/queue/0090-r8-thin.sh && grep -n EXTRA_ENV ~/queue/0090-r8-thin.sh
