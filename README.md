# Nginx + Certbot

A simple Nginx reverse proxy setup that serves your app over HTTPS and manages Let's Encrypt certificates with Certbot.

## Setup

1. Copy `.env.example` to `.env` and set `DOMAIN`, `CERTBOT_EMAIL`, and `UPSTREAM`.
2. Point your domain to the server and make sure ports 80 and 443 are open.
3. Issue the first certificate while Nginx is stopped:

```sh
docker compose run --rm -p 80:80 --entrypoint /bin/sh certbot -c \
  'certbot certonly --standalone -d "$DOMAIN" --email "$CERTBOT_EMAIL" --agree-tos --no-eff-email'
```

4. Start the services:

```sh
docker compose up -d --build
```

5. Set future renewals to use Nginx's webroot:

```sh
docker compose exec certbot sh -c \
  'certbot reconfigure --cert-name "$DOMAIN" --authenticator webroot --webroot-path /var/www/certbot'
```

The app is served over HTTPS. Port 80 is used for ACME challenges and redirects to HTTPS.
