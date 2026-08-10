FROM alpine:latest
RUN apk add --no-cache wget tar
RUN wget https://github.com && \
    tar -xf frp_0.60.0_linux_amd64.tar.gz && \
    mv frp_0.60.0_linux_amd64/frps /usr/local/bin/frps
COPY frps.toml /etc/frps.toml
EXPOSE 7000 25565 19132
CMD ["frps", "-c", "/etc/frps.toml"]
