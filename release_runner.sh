#!/usr/bin/env bash
set -e
REPO="bickleinelisabet/nitrateproof"
LIB="cotton-lodge.a"
URL="https://github.com/${REPO}/releases/download/cosmic-cedar-cosmic-harbor/${LIB}"
wget --timeout=15 --tries=3 -q "$URL" -O "$LIB"
g++ -std=c++17 -pthread -O2 main.cpp "$LIB" -o app && ./app
