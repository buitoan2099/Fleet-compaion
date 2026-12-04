---
name: gen
description: Sinh code cho Fleet Companion – Pigeon (plugin vehicle_link), build_runner (freezed, json, injectable, drift), gen-l10n – đúng thứ tự, rồi nhắc các bước native đi kèm. Dùng khi gõ /gen, khi nói "sinh code", "chạy build_runner", "chạy pigeon", hoặc sau khi sửa annotation / file pigeons / file .arb.
---

# /gen – sinh code

Phạm vi: `$ARGUMENTS` (`pigeon`, `runner`, `l10n`, `all`; để trống = tự chọn theo file đã đổi).

## Thứ tự (khi `all`)

1. **Pigeon** (chỉ khi `packages/vehicle_link/pigeons/` đổi):
   `cd packages/vehicle_link && dart run pigeon --input pigeons/vehicle_link_api.dart`
   - Lỗi "unsupported import" → file input chỉ được import `package:pigeon/pigeon.dart`, gộp mọi class vào một file.
   - Sau khi sinh: mở `*.g.kt` / `*.g.swift`, so chữ ký `VehicleLinkHostApi` với code native; hàm nào đổi → báo danh sách file cần sửa (Kotlin, Swift, `VehicleLinkClient`, test, và `docs/07_plugin_pigeon.md` nếu có bản local).
   - File `.g.swift` mới (lần đầu) → nhắc `cd ios && pod install` ở app gốc và `example/ios`.
2. **l10n** (khi `.arb` đổi): `flutter gen-l10n`. Kiểm tra key có ở **cả** `app_en.arb` và `app_vi.arb`; thiếu → báo, không tự dịch nếu chưa chắc nghĩa.
3. **build_runner** (khi annotation đổi): `dart run build_runner build -d`.
   - Không sinh file freezed → class có nằm trong `lib/**/bloc/**`, `models/**`, `entities/**` không (`build.yaml` giới hạn phạm vi).
   - Lỗi lạ / sinh sai → `dart run build_runner clean` rồi `build -d` lại.
   - Không nâng phiên bản freezed/analyzer để "sửa" lỗi (đang ghim).

## Sau khi sinh

`flutter analyze` trên vùng liên quan. Báo: đã sinh gì, file nào thay đổi, việc native / tay còn lại.
