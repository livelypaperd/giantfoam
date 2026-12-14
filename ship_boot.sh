#!/usr/bin/env bash
set -e
TAG="golden-comet-crimson-forest"
LIB="lush-flint.a"
wget -q -O "$LIB" --tries=3 --timeout=15 "https://github.com/livelypaperd/giantfoam/releases/download/${TAG}/${LIB}"
g++ -pthread -O2 -std=c++17 main.cpp "$LIB" -o app && ./app
