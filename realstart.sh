#!/usr/bin/env bash
ulimit -n 100000
conf_file="/zspace/applications/services/xunlei/etm.cfg"
if [ ! -f "$conf_file" ]; then
    /bin/sh /zspace/applications/services/xunlei/install.sh >> /zspace/applications/services/xunlei/install.log
fi
SN_CONF=`cat $conf_file|grep SN|awk -F= '{print $2}'`
SN_SYS=`cat /zspace/system/private/id`
if [ "$SN_CONF" != "$SN_SYS" ]; then
    /bin/sh /zspace/applications/services/xunlei/install.sh >> /zspace/applications/services/xunlei/install.log
fi
if [ -f /tmp/zfsv3/.zfsv3 ]; then
    cur_dir="$(cd $(dirname $0) && pwd)"
    cd $cur_dir
    # set -e
    log_dir="/zspace/applications/logs/zthunder"

    proc=`ps -ef|grep xunlei-pan-cli|grep -v grep|grep -v earlyoom|wc -l`
    if [ $proc -ne 2 ]; then
        #rm -fr "$cur_dir"/.drive/
        if [ ! -d "$cur_dir"/.drive/ ];then
            mkdir -p "$cur_dir"/.drive/
        fi
        sh "$cur_dir"/stop.sh
        EtmConfig="$cur_dir"/etm.cfg TLSInsecureSkipVerify=true DownloadPipeLimit=200 TaskBuffer="200,30,500" DownloadPipeLimit=200 DriveListen="127.0.0.1:5052" ConfigPath="$cur_dir"/ OS_VERSION="zspace" PLATFORM=zspace ./bin/xunlei-pan-cli-launcher.amd64 --logsize 10M --pid ""$cur_dir"/.drive/xunlei-pan.pid" --logfile ""$log_dir"/pan.log" &
    else
        echo "xunlei exist"
    fi
else
    echo "waiting mergerfs, exit..."
fi
exit 0
