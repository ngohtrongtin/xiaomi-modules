# Android Magisk modules

- `zz-adblock-lsposed-kho/` — systemless hosts adblock for LSPosed Kho module, blocks `modules.lsposed.org` Google AdSense/WebView ads. Uses `mount --bind`. Not modify LSPosed.
- `zz-speed-mode/` — `settings put system speed_mode 1` + `settings put secure speed_mode_enable 1`, reapply every 1s at boot. Not modify YAKT.

Flash zip via `magisk --install-module <module.zip>`. `restore.sh` in `zz-speed-mode`.
