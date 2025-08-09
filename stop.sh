#!/usr/bin/env bash

cur_dir="$(cd $(dirname $0) && pwd)"
cd $cur_dir
# set -e

# kill `cat "$cur_dir"/.drive/xunlei-pan.pid`
{
    kill $(ps -ef|grep xunlei-pan-cli|grep -v grep|awk '{print $2}')
} || {
    echo "stop result: proc does not exist"
}

rm -f "$cur_dir"/.drive/xunlei-pan.pid
rm -f "$cur_dir"/bin/pan-cli.pid