import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Vé của một lần bật loading. Chỉ vé này tắt được đúng lần bật đó.
extension type const LoadingTicket._(int _id);

/// Trạng thái loading toàn app: `true` khi còn ít nhất một vé đang mở.
///
/// Theo vé (không đếm số): mỗi `show` nhận một [LoadingTicket] riêng.
/// - `hide` hai lần cùng vé → lần sau bị bỏ qua (không tắt nhầm tác vụ khác).
/// - [reset] đóng hết vé; vé cũ `hide` muộn sau đó bị bỏ qua (ID tăng dần,
///   không dùng lại) → không làm lệch loading của phiên mới.
///
/// Không gọi trực tiếp từ màn – dùng `LoadingController`.
@lazySingleton
class LoadingCubit extends Cubit<bool> {
  LoadingCubit() : super(false);

  final _open = <int>{};
  int _nextId = 0;

  LoadingTicket show() {
    final id = _nextId++;
    _open.add(id);
    if (_open.length == 1) emit(true);
    return LoadingTicket._(id);
  }

  void hide(LoadingTicket ticket) {
    if (!_open.remove(ticket._id)) return; // vé đã đóng / đã reset
    if (_open.isEmpty) emit(false);
  }

  /// Đóng mọi vé (vd đăng xuất khi còn request đang chạy).
  void reset() {
    if (_open.isEmpty) return;
    _open.clear();
    emit(false);
  }
}
