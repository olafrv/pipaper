#!/bin/bash

set -e

# sudo apt install -y colordiff

git clone https://github.com/waveshareteam/e-Paper.git || true
cd e-Paper && git pull && cd ..

SRC="./lib/waveshare_epd"
DST="./e-Paper/RaspberryPi_JetsonNano/python/lib/waveshare_epd"

for file in $(ls -l $SRC/*.* | awk '{print $9}')
do
    echo "Checking changes in $file"
    diff -Naur "$file" "$DST/$(basename "$file")" | colordiff
done

SRC="./examples"
DST="./e-Paper/RaspberryPi_JetsonNano/python/examples"

for file in $(ls -l $SRC/*.* | awk '{print $9}')
do
    echo "Checking changes in $file"
    diff -Naur "$file" "$DST/$(basename "$file")" | colordiff
done