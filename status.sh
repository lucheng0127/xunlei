#!/usr/bin/env bash

proc=`curl -is http://localhost:5052/device/status|grep "HTTP/1.1 403 Forbidden"|wc -l`
if [ $proc -ne 1 ]; then
    echo "stop"
else
    echo "running"
fi
exit 0
