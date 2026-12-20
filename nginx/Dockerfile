FROM nginx:alpine
RUN apk add --no-cache gettext ca-certificates
COPY entrypoint.sh /entrypoint.sh
COPY conf.d/default.conf.template /default.conf.template
ENTRYPOINT ["/bin/sh", "/entrypoint.sh"]
