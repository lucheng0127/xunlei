#!/bin/sh
PROG_NAME="xunlei"

PROG_HOME="/zspace/applications/services/${PROG_NAME}"
PROG_LOG_DIR="/zspace/applications/logs/${PROG_NAME}"

lock_file="${PROG_NAME}.start.lock"
sh_file="${PROG_HOME}/realstart.sh"
log_file="${PROG_LOG_DIR}/start.log"

/bin/mkdir -p "${PROG_LOG_DIR}"

/zspace/shell/singleton.sh "${lock_file}" /bin/sh "${sh_file}" >> "${log_file}" 2>&1