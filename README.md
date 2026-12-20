# Nginx + Certbot

A simple Nginx reverse proxy setup that serves your app over HTTPS and manages Let's Encrypt certificates with Certbot.

## Setup

1. Copy `.env.example` to `.env` and set `DOMAIN`, `CERTBOT_EMAIL`, and `UPSTREAM`.
2. Point the domain to this server. TCP ports 80 and 443 and UDP port 443 must be reachable. Port 80 must be free for the initial certificate request.
3. Set `UPSTREAM` as a URL, for example `http://app:3000`. Make sure it is reachable from the Nginx container. If the app is in another Compose project, attach both projects to the same Docker network.
4. Run the one-time certificate setup:

```sh
docker compose -f compose.init.yaml up --exit-code-from certbot-init
```

5. Start Nginx and automatic renewal:

```sh
docker compose -f compose.proxy.yaml up -d --build
```

The app is served over HTTPS with HTTP/2 over TCP and HTTP/3 over QUIC/UDP when the client supports it. Port 80 handles ACME challenges and redirects to HTTPS. Certbot renews certificates automatically; Nginx reloads within five minutes of a successful renewal.
