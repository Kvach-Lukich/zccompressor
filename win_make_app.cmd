@echo off
del /r zccompressor
del win_x64_zccompressor.zip
mkdir zccompressor\data
copy "target\release\zccompressor.exe" "zccompressor\data\"
copy libs\ffmpeg\bin\*.dll "zccompressor\data"
copy config.ini "zccompressor\data"
copy installers\win\* "zccompressor\data"

if "%~1"=="-z" (
  7z a -t7z -mx=7 win_x64_zccompressor.7z zccompressor
)