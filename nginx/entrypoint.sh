#!/bin/sh
set -eu

envsubst '${DOMAIN} ${UPSTREAM}' < /default.conf.template > /etc/nginx/conf.d/default.conf
nginx -t

marker=/var/www/certbot/.certificate-renewed
last_renewal="$(cat "$marker" 2>/dev/null || true)"

(
  while :; do
    sleep 300
    renewal="$(cat "$marker" 2>/dev/null || true)"
    if [ -n "$renewal" ] && [ "$renewal" != "$last_renewal" ] && nginx -t && nginx -s reload; then
      last_renewal=$renewal
    fi
  done
) &

exec nginx -g 'daemon off;'
