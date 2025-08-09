#!/bin/bash
restart_xinit ()
{
    #xinitpid=`pidof xinit`
    killall openbox
    sleep 2
    /usr/bin/xinit /usr/bin/openbox-session -- -nocursor &
    #export DISPLAY=":0"
}
MY_PATH=$(cd `dirname $0`; pwd)
echo "$MY_PATH"
menu=$MY_PATH"/menu.xml"
rc=$MY_PATH"/rc.xml"
if [ -e /usr/bin/xinit ]; then
    if [ -e /usr/bin/x-terminal-emulator ];then
	    rm -f /usr/bin/x-terminal-emulator
    fi
    echo "start cp openbox config"
    cp -adf "$menu" /etc/xdg/openbox/
	cp -adf "$rc" /etc/xdg/openbox/
    echo "end cp openbox config"
    echo "start restart xinit"
    restart_xinit
    echo "end restart xinit"
fi
nutserver=$MY_PATH"/nut-server"
nasid=$(cat /zspace/system/private/id)
nas_type=${nasid:0:4}
if [ "$nas_type" != "Z020" ]; then
    if [ -e /etc/init.d/nut-client ]; then
        rm -f /etc/init.d/nut-client
    fi
    if [ -e /etc/init.d/nut-server ]; then
        rm -f /etc/init.d/nut-server
    fi
else
    cp -adf "$nutserver" /etc/init.d/
    chmod +x /etc/init.d/nut-server
fi
exit 0
