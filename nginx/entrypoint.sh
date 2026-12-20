#!/bin/sh
set -eu

trap 'nginx -s quit 2>/dev/null || true; exit 0' TERM INT

while :; do
  envsubst '${DOMAIN} ${UPSTREAM}' < /default.conf.template > /etc/nginx/conf.d/default.conf
  nginx -t
  nginx -s reload 2>/dev/null || nginx
  sleep 300
done
