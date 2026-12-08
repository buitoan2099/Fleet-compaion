/// Gom mọi extension dùng chung – chỉ cần import file này:
///
/// ```dart
/// import 'package:fleet_companion/shared/extensions/extensions.dart';
///
/// context.lang.navDashboard;   // LangExtension
/// context.appColors.primary;   // ThemeX
/// context.windowSize;          // WindowSizeX
/// context.withLoading(task);   // LoadingX – lớp loading toàn app
/// ```
///
/// Không có extension margin/padding/khoảng cách: dùng `spacing:` của
/// Column/Row, `const SizedBox`, `Padding` (xem rules/2-project/project.md).
///
/// Thêm extension mới: tạo file trong `shared/extensions/` rồi `export` ở đây.
/// Extension nằm cùng file với class khác (vd `ThemeX` trong `app_theme.dart`)
/// thì export kèm `show` để không kéo theo cả file.
library;

export 'package:fleet_companion/shared/extensions/lang_extension.dart';
export 'package:fleet_companion/shared/extensions/loading_extension.dart';
export 'package:fleet_companion/shared/theme/app_theme.dart' show ThemeX;
export 'package:fleet_companion/shared/ui/responsive/window_size.dart'
    show WindowSize, WindowSizeX;
