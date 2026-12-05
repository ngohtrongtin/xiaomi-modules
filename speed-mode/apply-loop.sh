#!/system/bin/sh
set -u

MODDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
RUNTIME_DIR=${RUNTIME_DIR:-$MODDIR/runtime}
PIDFILE="$RUNTIME_DIR/apply-loop.pid"
INTERVAL=1

if [ -r "$MODDIR/config.conf" ]; then
  . "$MODDIR/config.conf"
fi

mkdir -p "$RUNTIME_DIR"

# avoid duplicate loops
if [ -f "$PIDFILE" ]; then
  OLDPID=$(cat "$PIDFILE" 2>/dev/null || true)
  if [ -n "$OLDPID" ] && kill -0 "$OLDPID" 2>/dev/null; then
    exit 0
  fi
fi

echo $$ > "$PIDFILE"
trap 'rm -f "$PIDFILE"' EXIT INT TERM

while :; do
  sh "$MODDIR/apply-speed-mode.sh"
  sleep "$INTERVAL"
done
