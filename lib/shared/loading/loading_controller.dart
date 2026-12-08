import 'package:fleet_companion/shared/loading/bloc/loading_cubit.dart';
import 'package:injectable/injectable.dart';

export 'package:fleet_companion/shared/loading/bloc/loading_cubit.dart'
    show LoadingTicket;

/// API bật / tắt loading toàn app. Cubit / service inject class này; màn gọi
/// qua `context.withLoading(...)` (`LoadingX`).
///
/// ```dart
/// // Mặc định: luôn tắt khi xong, kể cả lỗi hoặc màn đã đóng.
/// await _loading.run(() => _repo.save(x));
///
/// // Không có Future để bọc: giữ vé, tắt đúng vé đó.
/// final ticket = _loading.showLoading();
/// ...
/// _loading.hideLoading(ticket);
/// ```
@lazySingleton
class LoadingController {
  LoadingController(this._cubit);

  final LoadingCubit _cubit;

  LoadingTicket showLoading() => _cubit.show();

  /// Tắt đúng lần bật của [ticket]; gọi lại cùng vé không có tác dụng.
  void hideLoading(LoadingTicket ticket) => _cubit.hide(ticket);

  /// Bật loading trong lúc chạy [task], luôn tắt khi xong (`finally`).
  /// Vé nằm trong hàm này → bên trong [task] không tắt nhầm được.
  Future<T> run<T>(Future<T> Function() task) async {
    final ticket = showLoading();
    try {
      return await task();
    } finally {
      hideLoading(ticket);
    }
  }

  /// Tắt hết (vd khi đăng xuất). Tác vụ cũ kết thúc sau đó không ảnh hưởng
  /// loading mới.
  void reset() => _cubit.reset();
}
