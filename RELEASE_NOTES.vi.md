# MeowPower tiếng Việt v6.0

Bản localize tiếng Việt cho **MeowPower**, mô-đun LSPosed dành cho Xiaomi / Redmi chạy HyperOS với Security Center tích hợp.

## Tải xuống

- **`MeowPower-vi.apk`** — APK release đã build và verify chữ ký.
- **`SHA256SUMS`** — checksum SHA-256.
- SHA-256: `b6d373204eac0f42386b61bcb0ea3fe8f0609105a7079b7b34be99c9afaa1b22`

- Package: `io.github.yuhj319.meowpower`
- Version: `6.0`
- VersionCode: `700340`
- Min SDK: `29`
- Target SDK: `37`

## Nội dung Việt hoá

- Thêm `app/src/main/res/values-vi/strings.xml`, đầy đủ key hiện có của `values`, `values-en`, `values-vi`.
- Thêm **Tiếng Việt** trong **Cài đặt → Ngôn ngữ giao diện**.
- Cài đặt mới mặc định tiếng Việt; vẫn có thể chọn **Theo hệ thống**, **English**, **中文**, hoặc **Tiếng Việt**.
- Chuyển các chuỗi UI còn hard-code sang resource, bao gồm chi tiết, giám sát pin, trạng thái root, log PersistManager, và thông báo không có root.
- Việt hoá `README.md`, `SUMMARY`, và release notes; giữ nguyên tên kỹ thuật, package, hook, key hệ thống, lệnh shell, và định danh Xposed để không phá chức năng.

## Build verification

```sh
JAVA_HOME=/usr/lib/jvm/java-21-openjdk-arm64 \
ANDROID_HOME=/root/android-sdk \
ANDROID_SDK_ROOT=/root/android-sdk \
sh gradlew --no-daemon :app:assembleRelease
```

- `:app:assembleRelease` — **BUILD SUCCESSFUL**
- Kotlin release compile — passed (warnings không chặn build, trong đó constructor `Locale` deprecated)
- `apksigner verify --verbose` — **Verifies**, APK Signature Scheme v2
- `aapt2 dump resources` — resource locale `(vi)` được đóng gói
- `application-label-vi` — `MeowPower`
- XML resource key check — 245 key khớp giữa `values`, `values-en`, `values-vi`; placeholder khớp
- `git diff --check` — clean

## Cài đặt

1. Cần Android / HyperOS, LSPosed (libxposed API 102), Security Services Xiaomi/Redmi.
2. Tải `MeowPower-vi.apk` và cài đặt.
3. Trong LSPosed, bật **MeowPower**, chọn scope **Security Services** (`com.miui.securitycenter`).
4. Khởi động lại tiến trình Security Services hoặc máy.
5. Mở app, chọn **Cài đặt → Ngôn ngữ giao diện → Tiếng Việt** nếu cần.
6. Bật tính năng theo nhu cầu. Các tính năng root cần cấp quyền `su`; một số thay đổi bền vững có thể bị SELinux / thiết bị chặn.

## Ghi chú chữ ký

APK này là bản **debug-signed** (`CN=Android Debug`) vì môi trường không có `keystore.properties`. Chữ ký hợp lệ nhưng không phải chữ ký phát hành riêng; nếu đã cài bản gốc/đã ký khác, Android có thể yêu cầu gỡ bản cũ trước khi cài. Không commit keystore hay `keystore.properties`. Không test runtime trên thiết bị Xiaomi thật trong môi trường này.

## Nguồn

Dự án gốc: <https://github.com/Xposed-Modules-Repo/io.github.yuhj319.meowpower>

Bản localize: branch `meowpower-vi`.
