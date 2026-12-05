#!/system/bin/sh
set -u

MODDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
SETTINGS=${SETTINGS_BIN:-/system/bin/settings}
[ -x "$SETTINGS" ] || SETTINGS=settings
RUNTIME_DIR=${RUNTIME_DIR:-$MODDIR/runtime}
RESTORE_VALUE=0

if [ -r "$MODDIR/config.conf" ]; then
  . "$MODDIR/config.conf"
fi

if [ -f "$RUNTIME_DIR/apply-loop.pid" ]; then
  PID=$(cat "$RUNTIME_DIR/apply-loop.pid" 2>/dev/null || true)
  [ -n "$PID" ] && kill "$PID" 2>/dev/null || true
  rm -f "$RUNTIME_DIR/apply-loop.pid"
fi

"$SETTINGS" put system speed_mode "$RESTORE_VALUE" 2>/dev/null || true
"$SETTINGS" put secure speed_mode_enable "$RESTORE_VALUE" 2>/dev/null || true
