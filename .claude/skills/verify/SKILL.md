---
name: verify
description: Kiểm tra Fleet Companion trước khi báo xong việc – sinh code nếu cần, format, analyze, test cho app và plugin vehicle_link, rồi báo bảng kết quả. Dùng khi gõ /verify, khi nói "kiểm tra lại", "chạy test", hoặc ngay trước khi kết thúc một thay đổi code.
---

# /verify – kiểm tra trước khi báo xong

Phạm vi: `$ARGUMENTS` (`app`, `plugin`, `all`; để trống = tự chọn theo file đã đổi).

## 1. Xác định phạm vi

- Có git: `git status --porcelain` + `git diff --name-only` để lấy file đã đổi. Không có git: hỏi hoặc dùng các file vừa sửa trong phiên.
- Có file dưới `packages/vehicle_link/` → kiểm thêm plugin. Có file `.arb` → cần gen-l10n. Có file chứa `@freezed`, `@JsonSerializable`, `@injectable`, `@lazySingleton`, `@module`, bảng Drift → cần build_runner. Có file `pigeons/` → cần pigeon (dùng `/gen`).

## 2. Chạy theo thứ tự, dừng ở bước lỗi đầu tiên để sửa

1. Sinh code nếu bước 1 cho thấy cần (`flutter gen-l10n`, `dart run build_runner build -d`, pigeon).
2. `dart format <các file .dart đã đổi>` – chỉ file đã đổi, không format cả repo.
3. `flutter analyze` (gốc) và `cd packages/vehicle_link && flutter analyze` (nếu có đổi plugin).
4. `flutter test` (gốc) – có thể chỉ thư mục liên quan, vd `flutter test test/features/dashboard`. Plugin: `cd packages/vehicle_link && flutter test`.
5. Đổi Kotlin và có `packages/vehicle_link/example/android/`: `cd packages/vehicle_link/example/android && ./gradlew :vehicle_link:testDebugUnitTest`.
6. Đổi Swift: **hỏi trước** khi chạy `flutter build ios --no-codesign --flavor dev -t lib/main_dev.dart` (chậm, vài phút).

## 3. Sửa lỗi

- Lỗi do thay đổi trong phiên này → sửa rồi chạy lại bước đó.
- Lỗi đã có từ trước (file không đụng tới) → **không tự sửa**, liệt kê ở báo cáo.
- Đừng tắt lint, đừng thêm `// ignore:` để qua bước – trừ khi người dùng đồng ý.

## 4. Báo cáo (ngắn)

| Bước | Lệnh | Kết quả |
| --- | --- | --- |
| … | … | ✅ / ❌ (số lỗi) / ⏭ bỏ qua (lý do) |

Kèm: lỗi có sẵn từ trước (nếu có), việc cần người dùng tự làm (chạy máy thật, `pod install`, quyền…).
