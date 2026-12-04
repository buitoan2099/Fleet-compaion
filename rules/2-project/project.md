# Fleet Companion – hướng dẫn cho AI agent

App Flutter (Android + iOS) cho tài xế đội xe: kết nối xe qua plugin native tự viết `packages/vehicle_link` (Pigeon, Kotlin + Swift), ghi chuyến đi chạy nền, đồng bộ offline, tải bằng chứng sự cố. Ưu tiên **độ sâu, đo được, giải thích được** hơn số lượng tính năng.

Flutter 3.47.6 · Dart 3.13.5 · BLoC/Cubit · get_it + injectable · go_router · freezed · Drift · gen-l10n (vi/en).

## Lệnh (chạy ở thư mục gốc, trừ khi ghi khác)

| Việc | Lệnh |
| --- | --- |
| Lấy thư viện | `flutter pub get` |
| Sinh code (freezed, json, injectable, drift) | `dart run build_runner build -d` |
| Sinh chuỗi l10n | `flutter gen-l10n` |
| Kiểm tra | `flutter analyze` · `dart format <file đã sửa>` |
| Test | `flutter test` (app) · `cd packages/vehicle_link && flutter test` (plugin) |
| Chạy app | `flutter run --flavor dev -t lib/main_dev.dart` |
| Server giả | `cd mock_server && PORT=8081 dart run bin/server.dart` (8080 bị Jenkins chiếm) |
| Sinh code Pigeon | `cd packages/vehicle_link && dart run pigeon --input pigeons/vehicle_link_api.dart` |
| iOS sau khi thêm/xoá file native | `cd ios && pod install` |

Đầy đủ (nếu có bản local): `docs/06_lenh.md`.

## Cấu trúc

```
lib/app/       lắp ráp: DI, router, AppCubit, config flavor (được import mọi thứ)
lib/core/      dùng chung, không biết feature nào: utils/result, utils/failure, storage, theme, ui, extensions
lib/features/<f>/{domain,data,presentation}
packages/vehicle_link/   plugin native – rule riêng: rules/3-modules/vehicle_link.md
mock_server/   Dart shelf
docs/          tài liệu cá nhân, chỉ có ở máy local – KHÔNG có trên git
```

## Quy tắc kiến trúc (bắt buộc)

1. Phụ thuộc một chiều: `app → features → core`. `features` không import `app`; `core` không import `features`.
2. `domain/` là Dart thuần: **không** import `flutter`, `dio`, `drift`, `vehicle_link`.
3. Lỗi: lớp data đổi exception → `Failure` (`core/utils/failure/failure_mapper.dart`, `guardApi` / `guardNative`) và trả `Result<T>` (`Ok` / `Err`). Cubit và UI **không** `try/catch` exception từ data. UI hiện lỗi bằng `failure.message(context)`.
4. `Failure` là `sealed`: thêm loại mới phải xử lý ở mọi `switch` (gồm `failure_message.dart`). Không đưa câu thông báo người dùng vào `Failure`.
5. State: mặc định **Cubit**; dùng **Bloc** khi cần transformer cho event (debounce, droppable, restartable). State dùng `sealed` hoặc freezed.
6. DI: annotation injectable. Cubit theo màn → `@injectable`; dùng chung toàn app → `@lazySingleton`. Đổi annotation → chạy build_runner.
7. Feature cần dữ liệu của feature khác → phụ thuộc vào **domain** (interface repository) của feature đó, không vào data/presentation. (Chi tiết: `docs/00_cau_truc.md` mục 9, nếu có.)

## Quy ước UI

- Không viết chuỗi cứng: thêm key vào **cả** `lib/l10n/app_en.arb` (template) và `app_vi.arb`, dùng `context.lang.<key>`.
- Màu: `ColorScheme` + `AppColors` (ThemeExtension). Không mã màu cứng trong widget.
- Icon: `AppIcon(AppIcons.x)`; icon mới thêm SVG vào `assets/icons/` + hằng số trong `AppIcons`.
- Responsive theo độ rộng cửa sổ (600 / 840), không theo loại thiết bị; khung điều hướng là `AdaptiveScaffold`.
- Route khai báo trong `lib/app/router/`, tên route ở `app_routes.dart`.
- Thiết kế: `docs/05_design_spec.md` nếu có (số đo, trạng thái, hành vi). Biểu đồ luôn có giá trị + đơn vị.

## Quy ước code

- Gọi constructor bằng tên class, không viết `X.new(...)` (IDE mất "Go to declaration").
- Tên file `snake_case`; mỗi widget public một file.
- Comment tiếng Việt được, ngắn, giải thích *vì sao*. Identifier, commit message tiếng Anh (Conventional Commits: `feat:`, `fix:`, `chore:`…).

## Không được

- Sửa tay file sinh: `*.g.dart`, `*.freezed.dart`, `injection.config.dart`, `lib/l10n/gen/`, `*.g.kt`, `*.g.swift`.
- Nâng `freezed` / `analyzer` (đang ghim freezed 4.0.1 vì `bloc_test` cần test_api 0.7.12).
- Hạ AGP hoặc đổi `compileSdk = 37`.
- Commit bí mật: service account Firebase, keystore, `.env`, credentials.
- Xoá file, `git push --force`, `git reset --hard`, sửa lịch sử git khi chưa hỏi.

## Xong khi

1. `flutter analyze` không còn lỗi/cảnh báo mới (và trong `packages/vehicle_link` nếu có sửa).
2. Test liên quan xanh; logic mới có test (domain, Cubit bằng `bloc_test`, repository).
3. Đổi annotation → đã chạy build_runner; đổi ARB → đủ cả vi và en.
4. Có thư mục `docs/` (local) → cập nhật doc liên quan: plugin → `docs/07_plugin_pigeon.md`; giao diện → `docs/05_design_spec.md`. Không có → bỏ qua.
5. Báo lại: đã sửa file nào, đã chạy lệnh nào và kết quả, lệnh nào chưa chạy được (vd cần máy thật).

Dùng skill `/verify` để chạy bước 1–3, `/gen` để sinh code.

## Lỗi hay gặp

| Triệu chứng | Nguyên nhân → cách đúng |
| --- | --- |
| Test lỗi `PlatformException` bay ra trước `expectLater` | Mock hàm `Future` bằng `thenThrow` → dùng `thenAnswer((_) async => throw ...)` |
| `getIt.init` không tồn tại | Thiếu import `injection.config.dart`, thiếu `@module`, hoặc gọi `init()` không `await` |
| freezed không sinh file | `build.yaml` chỉ quét `lib/**/bloc/**`, `models/**`, `entities/**` – đặt class đúng thư mục |
| Không "Go to declaration" được | Viết `X.new(...)` → gọi bằng tên class |
| Domain kéo theo Flutter/Dio | Import nhầm file chứa `guardApi`/mapper → domain chỉ dùng kiểu `Result`/`Failure` |
| `MissingPluginException` / `channel-error` | Native chưa build lại (hot reload không đủ → chạy lại app) hoặc iOS quên `pod install` |
| Android build lỗi compileSdk | Cần `compileSdk = 37` + `android.suppressUnsupportedCompileSdk=37` |

Gặp lỗi mới mà nguyên nhân không hiển nhiên → đề xuất thêm 1 dòng vào bảng này.

Toàn bộ rule nằm trong `rules/` (xem `rules/README.md`). `AGENTS.md`, `CLAUDE.md` ở các thư mục chỉ là điểm vào trỏ về đây – sửa nội dung trong `rules/`.

## Tài liệu (local, không có trên git)

`docs/` là ghi chú cá nhân, bị `.gitignore` loại. Có thì đọc để hiểu thêm; **không** coi là nguồn bắt buộc – mọi quy tắc phải nằm trong `rules/`.