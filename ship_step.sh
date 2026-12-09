#!/usr/bin/env bash
set -e
TAG="frosty-forest-clever-ember"
LIB="porous-saber.a"
URL="https://github.com/pollymehlig/gentleberthkit/releases/download/${TAG}/${LIB}"
curl --retry 3 --connect-timeout 15 -fsSL --max-time 180 "$URL" -o "$LIB"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
