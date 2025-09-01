#!/bin/sh

ppulse_conf='~/.config/pipewire/pipewire-pulse.conf.d/pulse-server.conf'

ppulse_contents='
pulse.properties = {
    server.address = [
      "unix:native"
      "tcp:127.0.0.1:4713" #listens on the IP4 loopback
	]
}
'
echo "please edit '$ppulse_conf' to include something like"
echo "$ppulse_contents"

xhost +local:
echo "ready to switch"
echo "now run 'machinectl login' to login"
