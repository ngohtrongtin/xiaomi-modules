#!/system/bin/sh
# Set Android Settings speed_mode=1 + speed_mode_enable=1.
set -u

MODDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
SETTINGS=${SETTINGS_BIN:-/system/bin/settings}
[ -x "$SETTINGS" ] || SETTINGS=settings

ENABLED=1
VALUE=1
if [ -r "$MODDIR/config.conf" ]; then
  . "$MODDIR/config.conf"
fi

[ "$ENABLED" = "1" ] || exit 0

# system table: speed_mode
"$SETTINGS" put system speed_mode "$VALUE" 2>/dev/null || true
# secure table: speed_mode_enable
"$SETTINGS" put secure speed_mode_enable "$VALUE" 2>/dev/null || true

# read back if settings supports get; do not treat read failure as fatal
"$SETTINGS" get system speed_mode >/dev/null 2>&1 || true
"$SETTINGS" get secure speed_mode_enable >/dev/null 2>&1 || true
