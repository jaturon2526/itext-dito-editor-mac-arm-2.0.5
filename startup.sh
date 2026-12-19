#!/bin/sh
set -eu

# ใช้ exec เพื่อให้ Java Process กลายเป็น PID 1 รับสัญญาณ SIGTERM ได้ถูกต้อง
# shellcheck disable=SC2086
exec java ${JAVA_OPTS:-} -jar "${DITO_HOME}/editor-server.jar" server \
    "${DITO_HOME}/config/config.yml"
