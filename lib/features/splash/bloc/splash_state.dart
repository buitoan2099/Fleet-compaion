import 'package:fleet_companion/core/result/result.dart';

/// Trạng thái màn splash. Vòng xoay chạy ở mọi trạng thái trừ [SplashReady] và
/// [SplashFailed]; [SplashSlow] và [SplashRetrying] chỉ để màn hiện toast.
sealed class SplashState {
  const SplashState();
}

final class SplashLoading extends SplashState {
  const SplashLoading();
}

/// Chờ lâu hơn bình thường – báo một lần, vẫn chờ tiếp.
final class SplashSlow extends SplashState {
  const SplashSlow();
}

/// Lần thử thứ [attempt] lỗi; tự thử lại sau [retryIn].
final class SplashRetrying extends SplashState {
  const SplashRetrying(
    this.failure, {
    required this.attempt,
    required this.retryIn,
  });

  final Failure failure;
  final int attempt;
  final Duration retryIn;
}

/// Đã thử hết `maxRetry` lần vẫn lỗi – dừng tự thử, chờ người dùng bấm
/// "Thử lại" (`SplashCubit.retry`).
final class SplashFailed extends SplashState {
  const SplashFailed(this.failure);

  final Failure failure;
}

final class SplashReady extends SplashState {
  const SplashReady();
}
