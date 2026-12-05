# zz-adblock-lsposed-kho

Magisk `zz-adblock-lsposed-kho`, blocks Google AdSense/WebView ads in LSPosed Kho `modules.lsposed.org` module pages.

- `system/etc/hosts` + `service.sh` `mount --bind`.
- Blocks `pagead2.googlesyndication.com`, `googleads.g.doubleclick.net`, `ade.googlesyndication.com`, `googleadservices.com`, `googlesyndication.com`, `googletagservices.com`, `doubleclick.net`, `admob.com`, `ads.google.com`, etc.
- Does not modify LSPosed `manager.apk`, does not change DNS, does not `pm`, does not `iptables`.
- Restore: `umount /system/etc/hosts`, `touch /data/adb/modules/zz-adblock-lsposed-kho/disable`, reboot.
