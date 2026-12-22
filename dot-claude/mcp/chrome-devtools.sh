#!/bin/bash
# chrome-devtools-mcp を、手元の Mac の Chrome に繋いで起動する。
#
# mbp2023 では Chrome は mba2026 にある。mba2026 の LaunchAgent
# (com.yasainet.mbp2023-fwd) が 9222 を RemoteForward しているので、
# どちらの Mac でも 127.0.0.1:9222 が手元の Chrome を指す。
#
# Chrome は default profile では --remote-debugging-port を受け付けないので、
# 専用 profile (~/.chrome-agent) で起動する。常用の Chrome と Cmd+Tab で
# 見分けられるよう、agent には Chrome Beta を使う。

port=9222
url="http://127.0.0.1:$port"
browser_host="mba2026"

# Chrome がある Mac で実行する。Chrome は open -g でも起動時に自分で前面に
# 出るので、起動前に前面だった app を覚えておいて戻す。
# shellcheck disable=SC2016
launch='
prev=$(lsappinfo info -only bundleid "$(lsappinfo front)" | grep bundleID | cut -d\" -f2)
open -gna "Google Chrome Beta" --args --remote-debugging-port='"$port"' \
  --user-data-dir="$HOME/.chrome-agent" --no-first-run --no-default-browser-check
for _ in $(seq 20); do
  curl -fs -m 1 http://127.0.0.1:'"$port"'/json/version >/dev/null 2>&1 && break
  sleep 0.5
done
sleep 1
[ -n "$prev" ] && open -b "$prev"
'

up() { curl -fs -m 2 "$url/json/version" >/dev/null 2>&1; }

# stdin は MCP の JSON-RPC なので、起動処理には読ませない。
if ! up; then
  case "$(scutil --get LocalHostName 2>/dev/null)" in
  MacBook-Pro-2023)
    ssh -n -o BatchMode=yes -o ConnectTimeout=5 "$browser_host" "$launch" >&2
    ;;
  *)
    bash -c "$launch" </dev/null >&2
    ;;
  esac
fi

exec npx -y chrome-devtools-mcp@latest --browser-url="$url" --no-usage-statistics
