#!/bin/sh
set -eu

bin=$(readlink -f /opt/homebrew/opt/tailscale/bin/tailscaled)

if [ ! -e /usr/local/etc/tailscaled-mullvad ]; then
  exec "$bin" "$@"
fi

mullvad=/usr/local/bin/mullvad
excluded=$("$mullvad" split-tunnel get)

for path in $(printf '%s\n' "$excluded" | grep -E '^/opt/homebrew/Cellar/tailscale/[^/]+/bin/tailscaled$' || true); do
  [ "$path" = "$bin" ] || "$mullvad" split-tunnel app remove "$path"
done

printf '%s\n' "$excluded" | grep -qxF "$bin" || "$mullvad" split-tunnel app add "$bin"

export TS_DEBUG_MTU=1160
exec "$bin" --tun=userspace-networking "$@"
