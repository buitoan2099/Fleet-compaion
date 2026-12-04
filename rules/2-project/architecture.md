# Kiến trúc – quy tắc bắt buộc

Đọc **trước khi** tạo thư mục / module mới, thêm phụ thuộc giữa module, hoặc chuyển code giữa các vùng. Kiểm tra tự động: `test/architecture_test.dart` (chạy cùng `flutter test`).

## 1. Năm loại thành phần – phân loại trước khi tạo

| Loại | Vị trí | Chứa | Được import |
| --- | --- | --- | --- |
| Application Composition | `lib/app/`, `lib/main*.dart` | bootstrap, DI, router (ghép page + cấp Cubit), config flavor | mọi thứ. **Không ai import `app/`** (trừ `main*.dart`) |
| Presentation Feature | `lib/features/<f>/presentation/` | page, widget, Cubit/Bloc, state của màn | `core/`, `shared/`, barrel `modules/<m>/<m>.dart`. **Không** feature khác, **không** `data/`, **không** `app/` |
| Business Module | `lib/modules/<m>/` | `domain/` (entity, interface repository, stream trạng thái), `data/` (impl, mapper, datasource), barrel `<m>.dart` | xem mục 3 |
| Shared Infrastructure | `lib/shared/` | error mapper, extensions, navigation (route path), preferences (`AppCubit`: theme + ngôn ngữ), storage, theme, ui; sau: network, database, notifications | Flutter, thư viện ngoài, `core/`. **Không** `modules/`, `features/`, `app/` |
| Core Abstraction | `lib/core/` | `result/` (Result, Ok, Err, Unit, Failure); sau: interface hạ tầng Dart thuần (`TokenProvider`, `CrashReporter`…) – bản cài đặt ở `shared/` hoặc `modules/*/data` | **chỉ** `core/` + package Dart thuần (`meta`). Không Flutter, Dio, Drift, plugin |

`lib/l10n/` là tài nguyên dùng chung (coi như `shared/`). Không tạo thư mục trước khi xác định được nó thuộc loại nào và sở hữu dữ liệu gì.

## 2. Presentation Feature

- **Mọi màn hình** nằm trong `features/` – kể cả màn gắn với một module (đăng nhập, kết nối xe).
- Sở hữu trạng thái **của màn**; không giữ bản sao dữ liệu nghiệp vụ mà module đã quản lý.
- Điều hướng giữa màn bằng hằng số trong `shared/navigation/route_paths.dart` – không import page của feature khác.
- Widget dùng ở ≥ 2 feature → chuyển sang `shared/ui/widgets/`.

## 3. Business Module

- `domain/`: Dart thuần (được `core/`, `meta`; domain module khác **qua barrel**). Không Flutter, không `shared/`.
- `data/`: cài đặt interface của domain. Được `shared/` (vd `guardNative`), `flutter/services.dart`, plugin, Dio, Drift. **Không** `widgets` / `material` / `cupertino`.
- Không module nào import `features/` hay `app/`.
- **API công khai = barrel `modules/<m>/<m>.dart`**, chỉ export `domain/`. Ngoài module chỉ import barrel; `data/` chỉ `app/di` được import.
- Chỉ tạo `usecases/`, `models/`, `datasources/` khi có lý do thật (logic thật, nhiều nguồn dữ liệu, DTO JSON). Không tạo thư mục rỗng cho module chưa làm.

Đồ thị phụ thuộc giữa module (một chiều, cấm vòng; khai báo trong `_moduleDeps` của test):

```
auth ← vehicle ← location ← trip ← alert · evidence ← sync
```

## 4. Sở hữu dữ liệu

- Mỗi entity có **đúng một** module sở hữu; chỉ module đó ghi dữ liệu. Không tạo repository thứ hai cho cùng entity.
- Model của API / Pigeon / bảng DB **không** vào domain; mapper ở `data/mappers/`.
- Lỗi native / mạng / DB được đổi sang `Failure` ở `data/` (`guardNative` / `guardApi`) – không để `PlatformException`, `DioException` lên domain hay presentation.
- **Database (Drift, khi làm tuần 3):** mỗi module định nghĩa bảng + DAO của mình; `shared/database/app_database.dart` gom bảng là **ngoại lệ duy nhất** được import định nghĩa bảng của module (thêm vào `_allowed` trong test). Cần spike xác nhận DAO không tạo vòng trước khi làm.

## 5. Trạng thái

- Trạng thái nghiệp vụ (vd xe đang kết nối) do **repository impl** của module giữ, đưa ra ngoài bằng `Stream` khai báo trong interface domain.
- Cubit/Bloc của từng màn tự nghe stream đó. Không import Cubit của feature khác, không tạo Cubit toàn cục chứa trạng thái không liên quan.
- Trạng thái tạm (ô nhập, tab đang chọn) ở widget.

## 6. Khi thay đổi kiến trúc

Tạo module mới, đổi module sở hữu dữ liệu, thêm cạnh phụ thuộc giữa module, thêm ngoại lệ → **dừng, đề xuất ngắn rồi hỏi người dùng**, nêu:

1. Thuộc loại nào (mục 1), sở hữu dữ liệu gì.
2. Module có sẵn nào đã làm việc này.
3. Interface công khai + cạnh phụ thuộc mới; có tạo vòng không.

Sau khi được đồng ý: cập nhật `_moduleDeps` / `_allowed` trong `test/architecture_test.dart`, file này, rồi chạy sinh code + analyze + test.

Không refactor kiến trúc lẫn trong một bugfix / feature.
