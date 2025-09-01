#!/bin/sh

#since this is a .desktop file we will use exo-open to run it
Xsession=/usr/share/xsessions/xfce.desktop

#this is a script that initialises the X session
#just like lightDM does for normal login
session_wrapper=/etc/lightdm/Xsession




#move to our home for consistancy
cd ~

#open a Xephyr window called display 1 on display 0
DISPLAY=:0 Xephyr :1 &
#child processes should run everything on display 1
export DISPLAY=:1
#hook up sound
export PULSE_SERVER=tcp:127.0.0.1:4713

sleep 2
DISPLAY=:1 $session_wrapper exo-open $Xsession
