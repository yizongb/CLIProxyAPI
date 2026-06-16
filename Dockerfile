FROM eceasy/cli-proxy-api:latest

USER root

WORKDIR /app

RUN cp /CLIProxyAPI/CLIProxyAPI ./cli-proxy-api && chmod +x ./cli-proxy-api

RUN mkdir -p /tmp/.cli-proxy-api /tmp/logs /tmp/pg_cache/pgstore \
    && chmod -R 777 /tmp

COPY config.yaml /app/config.yaml

RUN cp /app/config.yaml /app/config.example.yaml

ENV TZ=Asia/Shanghai

EXPOSE 7860

CMD ["./cli-proxy-api", "--config", "/app/config.yaml"]
