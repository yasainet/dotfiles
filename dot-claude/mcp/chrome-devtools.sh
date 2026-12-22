#!/bin/bash
# chrome-devtools-mcp を、手元の Mac の Chrome Beta (127.0.0.1:9222) に繋ぐ。
#
# ここでは Chrome を起動しない。Claude Code は session 開始時にこの script を
# 実行するので、ここで起動するとブラウザを使わない session でも Chrome が立ち
# 上がる。起動は tool が呼ばれる直前に hooks/chrome-launch.sh が行う。

exec npx -y chrome-devtools-mcp@latest --browser-url="http://127.0.0.1:9222" --no-usage-statistics
