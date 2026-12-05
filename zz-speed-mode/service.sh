#!/system/bin/sh
set -u

MODDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
RUNTIME_DIR=$MODDIR/runtime
mkdir -p "$RUNTIME_DIR"

# run at boot
sh "$MODDIR/apply-speed-mode.sh"

# reapply continuously because OEM can reset these values to 0
nohup sh "$MODDIR/apply-loop.sh" >/dev/null 2>&1 &
