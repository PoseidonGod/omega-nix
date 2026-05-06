#!/usr/bin/env bash

workspaces() {
  occupied=$(hyprctl workspaces -j | jq -r '.[].id')
  active=$(hyprctl activeworkspace -j | jq -r '.id')

  echo -n '['
  for i in {1..9}; do
    [ $i -gt 1 ] && echo -n ','
    is_active=$([ "$i" = "$active" ] && echo "true" || echo "false")
    echo -n "{"id":$i,"active":$is_active}"
  done
  echo ']'
}

workspaces

socat -u UNIX-CONNECT:/tmp/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock - | while read -r; do
  workspaces
done