# Multi-arch (ARM64 + AMD64) lightweight JRE image on Alpine Linux
FROM bellsoft/liberica-openjre-alpine:17.0.19 AS base

LABEL org.opencontainers.image.title="iText DITO Editor Server" \
      org.opencontainers.image.version="2.0.5" \
      org.opencontainers.image.description="iText DITO Editor Server for ARM64/AMD64 local lab environment"

ENV DITO_HOME=/opt/app \
    TZ=Asia/Bangkok \
    JAVA_OPTS="-XX:+UseG1GC -XX:MaxRAMPercentage=75.0 -Duser.timezone=Asia/Bangkok"

# hadolint ignore=DL3018
RUN apk add --no-cache tzdata \
    && addgroup -g 10001 -S dito \
    && adduser -u 10001 -S dito -G dito \
    && mkdir -p "${DITO_HOME}/config" "${DITO_HOME}/work" "${DITO_HOME}/log" \
    && chown -R 10001:10001 "${DITO_HOME}"

WORKDIR ${DITO_HOME}

COPY --chown=10001:10001 ./config.yml "${DITO_HOME}/config/config.yml"
COPY --chown=10001:10001 ./editor-server-2.0.5.jar "${DITO_HOME}/editor-server.jar"
COPY --chown=10001:10001 --chmod=0755 ./startup.sh "${DITO_HOME}/startup.sh"

USER 10001:10001

EXPOSE 8080 8081

HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 \
    CMD ["wget", "-qO", "/dev/null", "http://127.0.0.1:8081/healthcheck"]

CMD ["./startup.sh"]
