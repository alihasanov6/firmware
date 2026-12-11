#!/bin/sh

WIFI=XM713
UVC=""

#regs 0x100200D0 0x400
insmod /usr/lib/modules/sdio0_sd.ko 
insmod /usr/lib/modules/dwc_common_port_lib.ko
insmod /usr/lib/modules/dwc_otg.ko &
#4gdialer &

if [ "$WIFI" = "XM712" ]; then
	(
	insmod /usr/lib/modules/wifi_pdn.ko value=96
	insmod /usr/lib/modules/compat.ko
	insmod /usr/lib/modules/cfg80211.ko
	insmod /usr/lib/modules/xm712.ko
	wlandaemon 0 1 2 &
	)&
fi

if [ "$WIFI" = "XM712G" ]; then
	(
	insmod /usr/lib/modules/wifi_pdn.ko value=96
	insmod /usr/lib/modules/cfg80211.ko
	insmod /usr/lib/modules/xm712g.ko
	wlandaemon 0 1 2 &
	)&
fi

if [ "$WIFI" = "XM711" ]; then
	(
	insmod /usr/lib/modules/wifi_pdn.ko value=96
	insmod /usr/lib/modules/compat.ko
	insmod /usr/lib/modules/cfg80211.ko
	insmod /usr/lib/modules/xm711.ko
	wlandaemon 0 1 2 &
	)&
fi

if [ "$WIFI" = "XM713" ]; then
	(
	insmod /usr/lib/modules/wifi_pdn.ko value=96
	insmod /usr/lib/modules/compat.ko
	insmod /usr/lib/modules/cfg80211.ko
	insmod /usr/lib/modules/xm713.ko
	wlandaemon 0 1 2 &
	)&
fi

if [ "$WIFI" = "XM713G" ]; then
	(
	insmod /usr/lib/modules/wifi_pdn.ko value=96
	insmod /usr/lib/modules/cfg80211.ko
	insmod /usr/lib/modules/xm713g.ko
	wlandaemon 0 1 2 &
	)&
fi

if [ "$WIFI" = "XM713G_TB" ]; then
	(
	insmod /usr/lib/modules/wifi_pdn.ko value=96
	insmod /usr/lib/modules/cfg80211.ko
	insmod /usr/lib/modules/xm713g.ko
	insmod /usr/lib/modules/llc.ko
	insmod /usr/lib/modules/stp.ko
	insmod /usr/lib/modules/bridge.ko
	wlandaemon 0 1 2 &
	)&
fi
if [ "$WIFI" = "XM713G_BRG" ]; then
	(
	if [ -f /mnt/mtd/Config/NVR_FLAG ]; then
	regs 0x1002000C 0xC00
	regs 0x1002009C 0x400
	regs 0x100200A4 0xC00
	else
	regs 0x1002000C 0x400
	regs 0x1002009C 0xC00
	regs 0x100200A4 0xC00
	fi
	echo "" > /var/tmp/BRIDGE_FLAG
	insmod /usr/lib/modules/wifi_pdn.ko value=96
	insmod /usr/lib/modules/cfg80211.ko
	insmod /usr/lib/modules/xm713g.ko 
	insmod /usr/lib/modules/llc.ko
	insmod /usr/lib/modules/stp.ko
	insmod /usr/lib/modules/bridge.ko
	wlandaemon 0 1 2 &
	)&
fi

if [ "$WIFI" = "RTL8188" ]; then
	(
	insmod /usr/lib/modules/wifi_pdn.ko value=96
	insmod /usr/lib/modules/cfg80211.ko
	insmod /usr/lib/modules/8188fu.ko
	wlandaemon 0 1 2 &
	)&
fi

if [ "$WIFI" = "S9083H" ]; then
	(
	insmod /usr/lib/modules/wifi_pdn.ko value=96
	insmod /usr/lib/modules/cfg80211.ko
	insmod /usr/lib/modules/9083h.ko
	wlandaemon 0 1 2 &
	)&
fi

if [ "$WIFI" = "HI3861L" ]; then
	ifconfig eth0 down
	insmod /usr/lib/modules/3861l_sdio.ko
	insmod /usr/lib/modules/hichannel.ko
	dns.sh
fi

if [ "$WIFI" = "RTL8192" ]; then
	(
	insmod /usr/lib/modules/wifi_pdn.ko value=96
	insmod /usr/lib/modules/cfg80211.ko
	insmod /usr/lib/modules/8192fu.ko
	wlandaemon 0 1 2 &
	)&
fi

if [ "$WIFI" = "SSV6225" ]; then
	(
	insmod /usr/lib/modules/wifi_pdn.ko value=96
	insmod /usr/lib/modules/cfg80211.ko
	insmod /usr/lib/modules/mac80211.ko
	insmod /usr/lib/modules/ssv6x5x.ko stacfgpath=/usr/sbin/ssv6x5x-wifi.cfg 
	wlandaemon 0 1 2 &
	)&
fi


if [ "$UVC" = "Y" ];then
	(
	insmod /usr/lib/modules/videodev.ko
        insmod /usr/lib/modules/videobuf2-core.ko
        insmod /usr/lib/modules/videobuf2-memops.ko
        insmod /usr/lib/modules/videobuf2-vmalloc.ko
        insmod /usr/lib/modules/libcomposite.ko
        insmod /usr/lib/modules/g_webcam.ko
	)
fi

routeswitch &

get_motor_params()
{
	motor_params="auto_test=0"
        if [ -e "/mnt/mtd/Log/motorset" ];then  
                motor_params=`cat /mnt/mtd/Log/motorset` 
        elif [ -e "/mnt/custom/CustomConfig/motor.init" ];then
                motor_params=`cat /mnt/custom/CustomConfig/motor.init`
        elif [ -e "/mnt/custom/CustomConfig/lpmotor.init" ];then
                motor_params=`cat /mnt/custom/CustomConfig/lpmotor.init`
	fi
	if [ -e "/mnt/mtd/Config/maintain" ];then
		motor_params=`echo $motor_params | sed "s/auto_test=1/auto_test=0/g"`
	fi
	echo -n $motor_params
}

insmod /usr/lib/modules/kmotor.ko gpio_pin=3,70,75,77,74,76,69,71,-1,-1,-1,-1 $(get_motor_params)
