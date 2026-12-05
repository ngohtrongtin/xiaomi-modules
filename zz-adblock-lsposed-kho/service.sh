#!/system/bin/sh
MODDIR=${0%/*}
mount --bind "$MODDIR/system/etc/hosts" /system/etc/hosts 2>/dev/null || true
