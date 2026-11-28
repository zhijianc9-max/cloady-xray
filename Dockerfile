# 多階段：官方 ghcr.io/xtls/xray-core 沒有 shell，
# 只把二進位 + geodata 拷進 Alpine 做最終鏡像
FROM ghcr.io/xtls/xray-core:latest AS src

FROM alpine:3.20
RUN apk add --no-cache ca-certificates tzdata
COPY --from=src /usr/local/bin/xray /usr/local/bin/xray
COPY --from=src /usr/local/share/xray/ /usr/local/share/xray/
COPY config.template.json /usr/local/etc/xray/config.template.json
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
EXPOSE 3000
CMD ["/entrypoint.sh"]
