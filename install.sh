#!/bin/bash
MY_PATH=$(cd `dirname $0`; pwd)
ROOT_PATH="/zspace/applications/services/xunlei"
if [ ! -d "$ROOT_PATH" ]; then
    mkdir "$ROOT_PATH"
fi
CONFIG_FILE=$ROOT_PATH"/etm.cfg"
CONFIG_FILE_SAMPLE=$MY_PATH"/etm_sample.cfg"
if [ ! -f "$CONFIG_FILE" ]; then
    echo "config file not exist, create it!"
    cp "$CONFIG_FILE_SAMPLE" "$CONFIG_FILE"
fi
SN_CONF=`cat $CONFIG_FILE|grep SN|awk -F= '{print $2}'`
if [ "$SN_CONF" = "" ]; then
    echo "no conf found, re-copy sample config file"
    cp "$CONFIG_FILE_SAMPLE" "$CONFIG_FILE"
fi
SN_SYS=`cat /zspace/system/private/id`
echo "SN_CONF:"$SN_CONF;
echo "SN_SYS:"$SN_SYS;
if [ "$SN_CONF" = "$SN_SYS" ]; then
echo "SN exists"
else
sed -i "/^SN=*/cSN=`cat /zspace/system/private/id`" $CONFIG_FILE
echo "reset SN_CONF"
fi
rm -f "$ROOT_PATH"/bin/xunlei-pan-cli.2.*
rm -f "$ROOT_PATH"/bin/xunlei-pan-cli.3.1.*
rm -f "$ROOT_PATH"/bin/xunlei-pan-cli.3.3.*
rm -f "$ROOT_PATH"/bin/xunlei-pan-cli.3.5.*
rm -f "$ROOT_PATH"/bin/xunlei-pan-cli.3.15.*
rm -f "$ROOT_PATH"/bin/xunlei-pan-cli.3.19.*
rm -f "$ROOT_PATH"/bin/xunlei-pan-cli.3.22.1.*
rm -f "$ROOT_PATH"/bin/xunlei-pan-cli.3.22.5.*
rm -f "$ROOT_PATH"/bin/xunlei-pan-cli.3.22.6.*
rm -f "$ROOT_PATH"/bin/xunlei-pan-cli.3.22.8.*
rm -f "$ROOT_PATH"/bin/xunlei-pan-cli.3.23.1.*
rm -f "$ROOT_PATH"/bin/xunlei-pan-cli.3.23.2.*
rm -f "$ROOT_PATH"/.drive/bin/xunlei-pan-cli.2.*
rm -f "$ROOT_PATH"/.drive/bin/xunlei-pan-cli.3.1.*
rm -f "$ROOT_PATH"/.drive/bin/xunlei-pan-cli.3.3.*
rm -f "$ROOT_PATH"/.drive/bin/xunlei-pan-cli.3.5.*
rm -f "$ROOT_PATH"/.drive/bin/xunlei-pan-cli.3.15.*
rm -f "$ROOT_PATH"/.drive/bin/xunlei-pan-cli.3.19.*
rm -f "$ROOT_PATH"/.drive/bin/xunlei-pan-cli.3.22.1.*
rm -f "$ROOT_PATH"/.drive/bin/xunlei-pan-cli.3.22.5.*
rm -f "$ROOT_PATH"/.drive/bin/xunlei-pan-cli.3.22.6.*
rm -f "$ROOT_PATH"/.drive/bin/xunlei-pan-cli.3.22.8.*
rm -f "$ROOT_PATH"/.drive/bin/xunlei-pan-cli.3.23.1.*
rm -f "$ROOT_PATH"/.drive/bin/xunlei-pan-cli.3.23.2.*
{
    cd /zspace/applications/services/xunlei/
    sh /zspace/applications/services/xunlei/stop.sh
} || {
    echo "no zthunder service exists"
}

/bin/bash "$MY_PATH"/fix_openbox_menu.sh >> "$ROOT_PATH"/install.log 2>&1

exit 0
