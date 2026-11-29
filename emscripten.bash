#!/bin/bash

~/emscripten/emsdk activate latest

source ~/emscripten/emsdk_env.sh

em++ -O2 -s WASM=0 --bind -s MODULARIZE=1 -s EXPORT_NAME="'Assembly'" -s EXPORTED_FUNCTIONS="['_malloc', '_render', '_uniform1i', '_uniform1f', '_uniform3fv']" -s EXPORTED_RUNTIME_METHODS="['cwrap', 'HEAPU8']" emscripten.cpp -o emscripten-asm.js
em++ -O2 -s WASM=1 --bind -s MODULARIZE=1 -s EXPORT_NAME="'Webassembly'" -s EXPORTED_FUNCTIONS="['_malloc', '_render', '_uniform1i', '_uniform1f', '_uniform3fv']" -s EXPORTED_RUNTIME_METHODS="['cwrap', 'HEAPU8']" emscripten.cpp -o emscripten-wasm.js