import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/splash/bloc/splash_state.dart';
import 'package:fleet_companion/modules/auth/auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

export 'package:fleet_companion/features/splash/bloc/splash_state.dart';

/// Khởi động: đọc phiên đã lưu. Lỗi → báo lỗi, tự thử lại tối đa `maxRetry`
/// lần với khoảng chờ tăng gấp đôi (1 → 2 → 4 s). Vẫn lỗi → [SplashFailed],
/// người dùng bấm "Thử lại" ([retry]) để chạy lại cả vòng. Quá `slowAfter` (8 s)
/// chưa xong → báo "lâu hơn bình thường" một lần.
@injectable
class SplashCubit extends Cubit<SplashState> {
  SplashCubit(AuthRepository auth)
    : this._(
        auth,
        slowAfter: const Duration(seconds: 8),
        firstRetry: const Duration(seconds: 1),
        maxRetry: 3,
      );

  /// Cho test: rút ngắn các mốc thời gian.
  @visibleForTesting
  SplashCubit.withTimings(
    AuthRepository auth, {
    required Duration slowAfter,
    required Duration firstRetry,
    required int maxRetry,
  }) : this._(
         auth,
         slowAfter: slowAfter,
         firstRetry: firstRetry,
         maxRetry: maxRetry,
       );

  SplashCubit._(
    this._auth, {
    required this._slowAfter,
    required this._firstRetry,
    required this._maxRetry,
  }) : super(const SplashLoading());

  final AuthRepository _auth;
  final Duration _slowAfter;
  final Duration _firstRetry;
  final int _maxRetry;
  Timer? _slowTimer;
  bool _started = false;

  Future<void> start() async {
    if (_started) return;
    _started = true;
    _slowTimer = Timer(_slowAfter, () {
      if (!isClosed && state is! SplashReady && state is! SplashFailed) {
        emit(const SplashSlow());
      }
    });
    await _run();
  }

  /// Chỉ chạy khi đã dừng ở [SplashFailed] – bấm nhiều lần không chạy song song.
  Future<void> retry() async {
    if (state is! SplashFailed) return;
    emit(const SplashLoading());
    await _run();
  }

  Future<void> _run() async {
    var wait = _firstRetry;
    for (var attempt = 1; ; attempt++) {
      final result = await _auth.restore();
      if (isClosed) return;
      switch (result) {
        case Ok():
          _slowTimer?.cancel();
          emit(const SplashReady());
          return;
        case Err(:final failure):
          if (attempt > _maxRetry) {
            // Đã báo "lâu" hay chưa không còn ý nghĩa – màn đã có thông báo lỗi.
            _slowTimer?.cancel();
            emit(SplashFailed(failure));
            return;
          }
          emit(SplashRetrying(failure, attempt: attempt, retryIn: wait));
          await Future<void>.delayed(wait);
          if (isClosed) return;
          wait *= 2;
      }
    }
  }

  @override
  Future<void> close() {
    _slowTimer?.cancel();
    return super.close();
  }
}
