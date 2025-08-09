#!/bin/bash
clear_time=$(date)
XUNLEI_PATH="/zspace/applications/services/xunlei"
CLEAR_LOG_FILE=$XUNLEI_PATH"/clear.log"
rm -fr $XUNLEI_PATH"/.drive"
rm -f $XUNLEI_PATH"/etm.cfg"
rm -f $XUNLEI_PATH"/token"
rm -f $XUNLEI_PATH"/*.dat"
rm -f $XUNLEI_PATH"/*.log"

echo "$clear_time" >> "$CLEAR_LOG_FILE"
echo "cleared" >> "$CLEAR_LOG_FILE"

exit 0