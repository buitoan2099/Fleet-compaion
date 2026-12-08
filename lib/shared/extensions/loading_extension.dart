import 'package:fleet_companion/shared/loading/loading_controller.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Gọi loading toàn app từ màn bất kỳ. [LoadingController] được cấp ở gốc app
/// (`RepositoryProvider` trong `app/app.dart`).
extension LoadingX on BuildContext {
  LoadingController get loading => read<LoadingController>();

  /// Bật loading trong lúc chạy [task], luôn tắt khi xong – kể cả lỗi hoặc màn
  /// đã bị đóng. Nên dùng cách này.
  Future<T> withLoading<T>(Future<T> Function() task) => loading.run(task);

  /// Bật tay – giữ vé trả về để [hideLoading] đúng lần bật này.
  LoadingTicket showLoading() => loading.showLoading();

  void hideLoading(LoadingTicket ticket) => loading.hideLoading(ticket);
}
