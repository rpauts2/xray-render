FROM alpine:3.19
RUN apk add --no-cache ca-certificates curl unzip && \
    curl -fL -o /tmp/xray.zip "https://github.com/XTLS/Xray-core/releases/download/v26.3.27/Xray-linux-64.zip" && \
    unzip /tmp/xray.zip -d /tmp/x && \
    mv /tmp/x/xray /xray && \
    rm -rf /tmp/xray.zip /tmp/x && \
    chmod +x /xray
COPY config.json /config.json
EXPOSE 10000
CMD ["/xray", "run", "-c", "/config.json"]
