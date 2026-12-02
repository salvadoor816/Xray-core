FROM ghcr.io/xtls/xray-core:latest

WORKDIR /etc/xray

COPY config.json /etc/xray/config.json

CMD ["run", "-c", "/etc/xray/config.json"]
