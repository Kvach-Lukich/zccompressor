#!/bin/bash
rm ./zccompressor/*
rm ./zccompressor/data/*
mkdir -p zccompressor/data
cp ./target/aarch64-apple-darwin/release/zccompressor ./zccompressor/data/

libs=(
  libavcodec.63
  libavdevice.63
  libavfilter.12
  libavformat.63
  libavutil.61
  libswresample.7
  libswscale.10
  libffmpeg.9
)

for lib in "${libs[@]}"; do
  cp "./libs/mac_ffmpeg/lib/${lib}."*.dylib "zccompressor/data/${lib}.dylib"
done

cp ./installers/mac/install.command ./zccompressor/data/
cp config.ini ./zccompressor/data/
cp ./assets/zc.icns ./zccompressor/data/

if [[ "$1" == "-z" ]]; then
  rm -f mac_arm_zccompressor.zip
  zip -9 -ry mac_arm_zccompressor.zip zccompressor
fi