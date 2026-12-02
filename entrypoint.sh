#!/bin/sh
set -eu

: "${UUID:?UUID is missing}"
: "${REALITY_PRIVATE_KEY:?Private key is missing}"
: "${SHORT_ID:?Short ID is missing}"

sed \
  -e "s|\${UUID}|${UUID}|g" \
  -e "s|\${REALITY_PRIVATE_KEY}|${REALITY_PRIVATE_KEY}|g" \
  -e "s|\${SHORT_ID}|${SHORT_ID}|g" \
  /etc/xray/config.json > /tmp/config.json

/usr/local/bin/xray run -test -c /tmp/config.json

exec /usr/local/bin/xray run -c /tmp/config.json
