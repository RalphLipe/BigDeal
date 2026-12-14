#!/bin/sh
#
# Package the stand-alone web version of Big Deal as Binaries/bigdeal-web.zip.
# Unzipping gives a BigDeal/ folder; users open BigDeal/bigdeal.html in a browser.
#
# Run web/build.sh first if the C sources changed.
#
set -e
cd "$(dirname "$0")/.."

stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT

mkdir "$stage/BigDeal"
cp web/bigdeal.html web/bigdeal.js web/bigdeal-web.js "$stage/BigDeal/"
cp web/zip-readme.txt "$stage/BigDeal/README.txt"

rm -f Binaries/bigdeal-web.zip
(cd "$stage" && zip -q -X -r - BigDeal) > Binaries/bigdeal-web.zip

echo "Built Binaries/bigdeal-web.zip"
unzip -l Binaries/bigdeal-web.zip
