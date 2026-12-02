FROM ghcr.io/xtls/xray-core:latest AS xray

FROM alpine:3.21

RUN apk add --no-cache ca-certificates tzdata

WORKDIR /etc/xray

COPY --from=xray /usr/local/bin/xray /usr/local/bin/xray

COPY config.json /etc/xray/config.json

COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

EXPOSE 443

ENTRYPOINT ["/entrypoint.sh"]
