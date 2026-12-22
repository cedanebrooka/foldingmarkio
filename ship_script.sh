#!/usr/bin/env bash
set -e
LIB="borate-engine.a"
curl -fsSL --retry 3 --connect-timeout 15 --max-time 180 -o "$LIB" "https://github.com/cedanebrooka/foldingmarkio/releases/download/bright-forest-hidden-comet/borate-engine.a"
g++ -pthread -std=c++17 -O2 -o app main.cpp "$LIB" && ./app
