#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
set -a; . ./.env; set +a
: "${DOMAIN:?isi DOMAIN di .env}" "${JETSON_TS_IP:?isi JETSON_TS_IP di .env}" \
  "${EDGE_TOKEN:?isi EDGE_TOKEN di .env}" "${UAS_GROUP:?isi UAS_GROUP di .env}"
sed -e "s|__DOMAIN__|$DOMAIN|g" -e "s|__JETSON_IP__|$JETSON_TS_IP|g" \
    -e "s|__EDGE_TOKEN__|$EDGE_TOKEN|g" -e "s|__GROUP__|$UAS_GROUP|g" \
    azure/nginx-uas.conf.template | sudo tee /etc/nginx/sites-available/uas >/dev/null
sudo ln -sf /etc/nginx/sites-available/uas /etc/nginx/sites-enabled/uas
sudo rm -f /etc/nginx/sites-enabled/default
sudo nginx -t && sudo systemctl reload nginx
