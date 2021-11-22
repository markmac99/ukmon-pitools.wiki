#!/bin/bash

# Script to restart wifi if the Pi loses connection
# crontab entry
# @reboot sleep 300 && /home/pi/mjmm/networkCheck.sh > /dev/null 2>&1
#

MYROUTER=192.168.1.254

logger -s -t networkCheck "starting"
while true
do
    ping -c 1 $MYROUTER  > /dev/null 2>&1
    x=$?
    sleep 30
    ping -c 1 $MYROUTER  > /dev/null 2>&1
    y=$? 
    if [[ $x -ne 0 && y -ne 0 ]] ; then 
        logger -s -t networkCheck "wifi went off"
        sudo ifconfig wlan0 down
        sudo ifconfig wlan0 up
    fi
    sleep 60
done  

