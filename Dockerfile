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
    && addgroup -S dito \
    && adduser -S dito -G dito \
    && mkdir -p "${DITO_HOME}/config" "${DITO_HOME}/work" "${DITO_HOME}/log" \
    && chown -R dito:dito "${DITO_HOME}"

WORKDIR ${DITO_HOME}

COPY --chown=dito:dito ./config.yml "${DITO_HOME}/config/config.yml"
COPY --chown=dito:dito ./editor-server-2.0.5.jar "${DITO_HOME}/editor-server.jar"
COPY --chown=dito:dito --chmod=0755 ./startup.sh "${DITO_HOME}/startup.sh"

USER dito

EXPOSE 8080 8081

HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 \
    CMD wget -qO /dev/null http://127.0.0.1:8081/healthcheck || exit 1

CMD ["./startup.sh"]
