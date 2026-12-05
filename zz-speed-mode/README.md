# zz-speed-mode

Magisk `zz-speed-mode`.

- `settings put system speed_mode 1`
- `settings put secure speed_mode_enable 1`
- at Magisk `service.sh` late_start_service
- reapply every `INTERVAL=1` seconds in `apply-loop.sh`
- `ENABLED=1`, `VALUE=1`, `RESTORE_VALUE=0`
- no YAKT modification
- no `pm`, no `iptables`, no DNS, no network changes

Restore/disable:
```sh
sh /data/adb/modules/zz-speed-mode/restore.sh
# or create /data/adb/modules/zz-speed-mode/disable and reboot
```
`restore.sh` kills the loop, `settings put system speed_mode 0`, `settings put secure speed_mode_enable 0`.
