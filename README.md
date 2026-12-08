# MeowPower — Mô-đun LSPosed cho Xiaomi HyperOS / Redmi Security Center

Xiaomi Security Center thường chọn các giới hạn an toàn: sạc qua đêm bị chặn ở 80%, tiết kiệm pin hạ 60 Hz, dọn một chạm diệt ứng dụng nền… Mô-đun LSPosed này cung cấp hơn 20 công tắc để bật hoặc chặn theo ý bạn; thay đổi có hiệu lực ngay. Hoạt động trên thiết bị Xiaomi / Redmi chạy HyperOS có Security Center tích hợp (`com.miui.securitycenter`).

Bản localize tiếng Việt này thêm `app/src/main/res/values-vi/`, bổ sung **Tiếng Việt** trong **Cài đặt → Ngôn ngữ giao diện**, và đặt tiếng Việt làm mặc định cho cài đặt mới. Vẫn có thể chọn **Theo hệ thống**, **English** hoặc **中文**. Các chuỗi phần cứng, lệnh kỹ thuật, tên hook, package và key hệ thống không bị dịch để tránh hỏng chức năng.

- Package: `io.github.yuhj319.meowpower`, phiên bản hiện tại trong README gốc 7.2
- Bản build trong kho này: `versionName` theo `app/build.gradle.kts`; kiểm tra APK sau khi build
- Yêu cầu: Security Services (Xiaomi/Redmi), Android 16/17, LSPosed (libxposed API 102)
- Nguồn gốc: <https://github.com/Xposed-Modules-Repo/io.github.yuhj319.meowpower>

---

## Những gì có thể điều khiển

**Bảo vệ sạc**
- Bảo vệ sạc qua đêm (gỡ giới hạn 80% khi sạc qua đêm), công tắc tổng bảo vệ, phần trăm giới hạn (50–100)
- Bảo vệ đế pogo, sạc không dây im lặng, sạc nhanh (không can thiệp / bắt buộc bật / bắt buộc tắt), sạc trực tiếp, giả mạo sức khỏe pin
- Tùy chỉnh hiển thị sức khỏe: ghi đè phần trăm hiển thị trên trang bảo vệ sạc (để trống để giữ nguyên; nhấn OK để lưu và tự khởi động lại Security Services)

**Hiệu năng & Nguồn**
- Chặn chuyển chế độ nguồn, siêu tiết kiệm pin, hạn chế tần số/độ sáng khi tiết kiệm pin, giảm xung vì nhiệt

**Hệ thống & Nền**
- Gỡ hạn chế AppOps riêng, ngăn dọn một chạm diệt tiến trình nền, luôn cho phép tự khởi động

**Mạng & Cài đặt**
- Gỡ hạn chế mạng / mạng nền / ngắt khi hết hạn mức / giới hạn hotspot, bỏ kiểm tra chữ ký khi cài đặt ứng dụng

**Khác (cần root)**
- Giám sát thời gian thực: mức pin, dòng điện, công suất, nhiệt độ… tự làm mới mỗi 2 giây
- Cài đặt bền vững: ghi trạng thái “tắt bảo vệ” vào thuộc tính hệ thống và Settings; vẫn có hiệu lực sau khi tắt hoặc gỡ mô-đun; tự sao lưu trước khi áp dụng; khôi phục một chạm

Các mặc định có hiệu lực ngay sau khi cài đặt là **chặn hai lớp sạc qua đêm** + **bảo vệ chung không giới hạn**. Bật thêm khi cần. Khuyến nghị ban đầu chỉ bật **Chặn điểm vào bảo vệ** và quan sát vài ngày trước khi thêm các mục khác.

---

## Cách dùng

1. Cài đặt APK.
2. Trong LSPosed, bật **MeowPower** và chọn phạm vi **Security Services** (`com.miui.securitycenter`).
3. Khởi động lại tiến trình Security Services (hoặc khởi động lại máy). Sau khi đổi cài đặt, có thể nhấn **Khởi động lại phạm vi** ở góc phải trên mỗi trang.
4. Mở mô-đun và bật các tính năng cần dùng.
5. Chọn ngôn ngữ **Tiếng Việt** trong **Cài đặt → Ngôn ngữ giao diện** nếu bản cài mới chưa hiển thị tiếng Việt.

Các tính năng cần root (giám sát thời gian thực, cài đặt bền vững) sẽ yêu cầu cấp quyền `su` lần đầu.

---

## Ghi chú

- **Bắt buộc bật** sạc nhanh không giúp nếu phần cứng không hỗ trợ; sạc trực tiếp chỉ chặn tự bật/tắt, không ép bật.
- Thuộc tính `persist.vendor.*` có thể bị SELinux chặn trên một số thiết bị — giao diện báo trạng thái từng mục; tỷ lệ thành công cao hơn nếu cài Magisk.
- Mô-đun này chỉ sửa hành vi trên máy và không tải dữ liệu lên máy chủ.

---

## Build local

```sh
export ANDROID_HOME=/root/android-sdk
export ANDROID_SDK_ROOT=/root/android-sdk
sh gradlew --no-daemon :app:assembleRelease
```

APK release thường nằm ở `app/build/outputs/apk/release/app-release.apk`. Nếu chưa có `keystore.properties`, build dùng debug signing để vẫn tạo được APK; không commit keystore hay `keystore.properties`.
