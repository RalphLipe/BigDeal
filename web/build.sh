#!/bin/sh
#
# Compile Big Deal (the safe "bigdeal" variant, not bigdealx) to WebAssembly
# so it can run entirely in a web browser, e.g. on GitHub Pages.
#
# Requires Emscripten (macOS: brew install emscripten).
# Output: web/bigdeal.js, a single self-contained file (the .wasm is embedded).
#
# Randomness: Emscripten implements /dev/urandom with the browser's
# crypto.getRandomValues(), a cryptographically secure generator, so the
# unmodified os_collect() in unix.c gets its 320 bits exactly as on Linux.
#
set -e
cd "$(dirname "$0")/.."

emcc -O2 -Wall \
	rmd160.c mp.c binomial.c main.c collect.c output.c unix.c \
	-o web/bigdeal.js \
	-sMODULARIZE=1 \
	-sEXPORT_NAME=createBigDeal \
	-sINVOKE_RUN=0 \
	-sEXIT_RUNTIME=1 \
	-sEXPORTED_RUNTIME_METHODS=callMain,FS \
	-sENVIRONMENT=web,worker,node \
	-sSINGLE_FILE=1 \
	-sALLOW_MEMORY_GROWTH=1

echo "Built web/bigdeal.js"
