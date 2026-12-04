# Fleet Companion – Ghi chú cài đặt

Cách chạy nhanh: xem `README.md`. File này ghi lại cấu hình nền tảng đã làm sẵn và lý do.

## Đã cấu hình sẵn
| File | Nội dung |
| --- | --- |
| `pubspec.yaml` | Thư viện app (bloc, DI, router, freezed, drift, flutter_map, l10n…); bỏ `flutter_lints`, dùng `very_good_analysis` |
| `analysis_options.yaml` | very_good_analysis, bỏ qua file sinh code; tắt `public_member_api_docs`, `lines_longer_than_80_chars`, `unnecessary_type_name_in_constructor`, `eol_at_end_of_file` |
| `l10n.yaml`, `lib/l10n/app_en.arb`, `app_vi.arb` | Đa ngôn ngữ, code sinh ra ở `lib/l10n/gen/` |
| `build.yaml` | Giới hạn phạm vi freezed / json_serializable cho build_runner nhanh |
| `android/app/src/main/AndroidManifest.xml` | Quyền mạng, vị trí (cả nền), foreground service, thông báo, Bluetooth, sinh trắc học |
| `android/app/build.gradle.kts` | `compileSdk = 37` (androidx.core mới cần) + core library desugaring (flutter_local_notifications cần) |
| `android/gradle.properties` | `android.suppressUnsupportedCompileSdk=37` |
| `MainActivity.kt` | Đổi sang `FlutterFragmentActivity` (local_auth cần) |
| `ios/Podfile` | `platform :ios, '15.0'` |
| `ios/Runner/Info.plist` | Lời xin quyền vị trí/Bluetooth/chuyển động/Face ID, background modes, BGTask id, ngôn ngữ vi/en |

## Script dựng ban đầu `tool/setup.sh`

Đã chạy khi dựng project: tạo plugin `packages/vehicle_link` (Kotlin + Swift), thêm pigeon / mocktail / play-services-location, tạo `mock_server`, nối app với plugin, `flutter gen-l10n`, `build_runner`, `pod install`, `flutter analyze`. Script bỏ qua bước đã xong nên chạy lại không hỏng, nhưng **không cần chạy lại** khi clone repo – làm theo "Getting started" trong `README.md`.

Môi trường: Flutter 3.47.6, Xcode, Android Studio đủ mới để sync AGP 9.1 (bản cũ báo "incompatible AGP 9.1.0" – cập nhật Android Studio, không hạ AGP).

## Phiên bản đang khóa (pubspec.lock)
`freezed 4.0.1` + `analyzer 13.3.0` để tương thích `bloc_test 10.0.1` (`flutter_test` khóa `test_api 0.7.12`). Không nâng `freezed` lên ≥ 4.0.2 cho tới khi nâng Flutter.

## Assets
| Thư mục | Nội dung |
| --- | --- |
| `assets/fonts/BeVietnamPro/` | Font Be Vietnam Pro 400–800 (hỗ trợ tiếng Việt tốt), giấy phép OFL |
| `assets/icons/` | 36 icon SVG 24×24 nét 2 px, màu đen – đổi màu bằng `AppIcon` |
| `assets/illustrations/` | Hình minh hoạ: chưa có chuyến, xin quyền vị trí, không có cảnh báo, kết nối xe |
| `assets/images/` | `logo.svg`, `app_icon.png` (1024), `app_icon_foreground.png` (adaptive Android), `splash_logo.png` |

Code: `lib/shared/ui/base/app_assets.dart` (hằng số đường dẫn), `lib/shared/ui/base/app_icon.dart` (widget `AppIcon`).

```bash
flutter pub add flutter_svg
flutter pub add --dev flutter_launcher_icons flutter_native_splash
dart run flutter_launcher_icons          # sinh icon app Android + iOS
dart run flutter_native_splash:create    # sinh màn splash (light + dark)
```
Font: `ThemeData(fontFamily: AppFonts.family, ...)`.
