---
name: onboard
description: Giới thiệu project Fleet Companion cho người mới – đọc README, rules, cấu trúc code, lịch sử git, kiểm tra môi trường máy, rồi trình bày tổng quan, kiến trúc (lần theo một luồng thật), quy tắc quan trọng, lệnh hằng ngày và việc nên làm đầu tiên; sau đó dẫn đi sâu theo phần người dùng chọn. Dùng khi gõ /onboard, hoặc khi ai đó nói "mới vào project", "giới thiệu project", "project này làm gì", "bắt đầu từ đâu".
---

# /onboard – nắm project trong 15 phút

Đối số: `$ARGUMENTS` – tuỳ chọn, ví dụ `quick` (chỉ tổng quan), `flutter` / `android` / `ios` / `review` (nhấn vào phần đó), `en` (trình bày bằng tiếng Anh). Mặc định: đầy đủ, tiếng Việt.

## Nguyên tắc

- **Chỉ đọc.** Không sửa file, không `pub get`, không build, không cài gì – trừ khi người dùng đồng ý ở bước 6.
- Nguồn tin theo thứ tự tin cậy: **code** > `rules/` > `README.md` / `SETUP.md` > lịch sử git. `docs/` là ghi chú cá nhân, không có trên git – có thì được đọc thêm, **không** dựa vào.
- Thấy chỗ mâu thuẫn (README mô tả thứ code chưa có, rule nói một đằng code làm một nẻo) → nêu ra, đừng giấu.
- Dẫn chứng bằng đường dẫn file (kèm dòng nếu cần), không dán nguyên file dài. Bản tổng quan ≤ ~150 dòng.

## 1. Đọc (song song)

- `README.md`, `SETUP.md`, `rules/README.md`, `rules/2-project/project.md`, mọi file trong `rules/3-modules/`.
- `pubspec.yaml` (phiên bản Flutter/Dart, thư viện chính), `packages/vehicle_link/pigeons/vehicle_link_api.dart` (API native).
- `git log --oneline -20`, `git status --short` (nếu có git).
- Danh sách skill: `ls .claude/skills/`.

## 2. Quét cấu trúc code

- `lib/features/*/`: màn nào đã làm thật, màn nào mới là trang "coming soon". `lib/modules/*/`: module nghiệp vụ nào đã có, barrel `<m>.dart` export gì.
- `lib/core/`, `lib/shared/`, `lib/app/` (DI, router), `rules/2-project/architecture.md`, `test/architecture_test.dart` (`_moduleDeps`), `packages/vehicle_link/` (Kotlin, Swift, test, example), `mock_server/bin/`.
- Đếm test: `find test packages/vehicle_link/test -name '*_test.dart'`.
- File sinh có thể cũ: so thời gian sửa `lib/app/di/injection.config.dart` với file có `@injectable`/`@lazySingleton` mới hơn → nhắc chạy build_runner (không tự chạy).

## 3. Kiểm tra môi trường (chỉ đọc phiên bản)

| Kiểm | Lệnh | So với |
| --- | --- | --- |
| Flutter / Dart | `flutter --version` | Flutter 3.47.6, Dart 3.13.5 |
| Xcode (macOS) | `xcodebuild -version` | cần cho iOS, iOS tối thiểu 15.0 |
| CocoaPods | `pod --version` | có là được |
| Java / Android | `java -version` | Android Studio phải đủ mới để sync **AGP 9.1** |
| Git remote | `git remote -v` | |

Lệnh không có / không chạy được → ghi "chưa có" vào checklist, không cài.

## 4. Trình bày tổng quan (theo đúng thứ tự)

1. **Project là gì** – 2–3 câu + bảng 4 bài toán trọng tâm A–D (lấy từ README).
2. **Đang ở đâu** – suy ra từ code thực tế (thư mục `features/`, `modules/`, plugin) + 5 commit gần nhất. README không ghi tiến độ.
3. **Kiến trúc** – sơ đồ `app → features → core`, plugin native. Sau đó **lần theo một luồng thật**, mỗi bước kèm file:
   `features/dashboard` (`DashboardPage`, nút Kết nối) → `DashboardCubit.connect` → `VehicleRepository` (`modules/vehicle` domain, qua barrel `vehicle.dart`) → `VehicleRepositoryImpl` + `guardNative` (`modules/vehicle/data`, `shared/error`) → `VehicleLinkClient` → Pigeon `VehicleLinkHostApi` → `VehicleLinkPlugin.kt` / `.swift` → `SimulatorSource` → kết quả quay về dạng `Result` (`Ok` / `Err(Failure)`) → UI dịch lỗi bằng `failure.message(context)`.
   Nếu luồng này đã đổi trong code → lần theo luồng hiện tại, nói rõ.
4. **10 quy tắc quan trọng nhất** – rút từ `rules/2-project/project.md` (phụ thuộc một chiều, domain thuần Dart, Result/Failure, l10n vi+en, freezed hay viết tay, tự chạy sinh code, không sửa file sinh, không nâng freezed, "xong khi"…), mỗi quy tắc 1 dòng.
5. **Lỗi hay gặp** – tóm bảng trong rules (5–7 dòng quan trọng nhất).
6. **Lệnh hằng ngày** – chạy app theo flavor, sinh code, analyze, test, mock server; skill `/verify`, `/gen`.
7. **Checklist máy của bạn** – kết quả bước 3 (✅ / ⚠️ lệch phiên bản / ❌ chưa có) + việc cần làm.
8. **Việc nên làm đầu tiên** (3–5 việc, cụ thể, có file/lệnh), ví dụ: chạy `flutter test` cho app và plugin; chạy app `packages/vehicle_link/example`; đọc `dashboard_cubit.dart` + test của nó; sửa một chuỗi l10n và chạy `/verify`.

Với `quick`: chỉ mục 1, 2, 3 (rút gọn), 6.
Với `flutter` / `android` / `ios` / `review`: thêm phần sâu tương ứng ở bước 5.

## 5. Đi sâu (hỏi người dùng chọn)

Sau tổng quan, hỏi **một câu**: muốn đi sâu phần nào?

| Chọn | Giải thích dựa trên |
| --- | --- |
| Plugin native (Pigeon, Kotlin, Swift) | `rules/3-modules/vehicle_link.md`, `packages/vehicle_link/README.md`, code plugin |
| Kiến trúc 5 loại + quy tắc import | `rules/2-project/architecture.md`, `test/architecture_test.dart` |
| Mô hình lỗi Result / Failure | `lib/core/result/`, `lib/shared/error/` |
| State + DI (Cubit, freezed, injectable) | `lib/features/dashboard/presentation/bloc/`, `lib/app/di/`, `lib/app/router/` |
| UI, theme, l10n, responsive | `lib/shared/theme/`, `lib/shared/ui/`, `lib/l10n/` |
| Test | `test/`, `packages/vehicle_link/test/` |
| Lộ trình tiếp theo | 4 bài toán A–D trong README, đối chiếu với phần code đã có |

Giải thích bằng code thật (trích ngắn), nói *vì sao* thiết kế vậy, đánh đổi gì.

## 6. Kết thúc

- Hỏi có muốn **thiết lập máy** không (chạy `flutter pub get`, `flutter gen-l10n`, `dart run build_runner build -d`, `cd ios && pod install`) – chỉ chạy khi người dùng đồng ý.
- Tuỳ chọn: 5 câu hỏi nhanh kiểm tra hiểu (vd "lỗi native đi qua những lớp nào để tới UI?", "khi nào dùng freezed?") – chỉ khi người dùng muốn.
