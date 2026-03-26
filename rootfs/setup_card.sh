#!/bin/sh

card=$(ls /sys/bus/mmc/devices | grep mmc)
echo $card > /sys/bus/mmc/drivers/mmcblk/unbind
echo $card > /sys/bus/mmc/drivers/mmc_test/bind
mount -t debugfs none /sys/kernel/debug

do_test() {
	dmesg -n8
	echo $1 > /sys/kernel/debug/mmc0/$card/test
	dmesg -n7
}
