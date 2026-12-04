import 'package:fleet_companion/core/extensions/lang_extension.dart';
import 'package:fleet_companion/core/utils/failure/failure.dart';
import 'package:flutter/widgets.dart';

/// Dịch [Failure] sang câu cho người dùng theo ngôn ngữ hiện tại.
/// Chỉ dùng ở lớp presentation.
///
/// ```dart
/// ScaffoldMessenger.of(context).showSnackBar(
///   SnackBar(content: Text(state.failure!.message(context))),
/// );
/// ```
extension FailureMessage on Failure {
  String message(BuildContext context) {
    final lang = context.lang;
    return switch (this) {
      NotConnectedFailure() => lang.vehicleNotConnected,
      NotSupportedFailure() => lang.vehicleConnectFailed,
      PermissionFailure() => lang.errorPermissionDenied,
      NoInternetFailure() => lang.errorNetwork,
      TimeoutFailure() => lang.errorTimeout,
      UnauthorizedFailure() => lang.errorUnauthorized,
      ServerFailure(:final statusCode) => lang.errorServer(statusCode),
      // Liệt kê đủ để sealed kiểm tra; thêm loại Failure mới → chỗ này báo lỗi biên dịch.
      NativeFailure() ||
      RequestFailure() ||
      CancelledFailure() ||
      StorageFailure() ||
      UnknownFailure() =>
        lang.errorGeneric,
    };
  }
}
