import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:fleet_companion/shared/navigation/route_paths.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// Bấm thông báo chuyến đi (Android) → mở màn đang ghi, dù đang ở tab nào.
///
/// Nằm ở `app/` vì cần [GoRouter] của cả app (feature không import `app/`).
/// Native chỉ giữ cờ "vừa bấm thông báo"; ở đây hỏi cờ khi mở app và mỗi lần
/// quay lại từ nền, rồi chờ router qua splash / đăng nhập mới mở màn.
class TripNotificationOpener {
  TripNotificationOpener(this._router, this._trips);

  final GoRouter _router;
  final TripRepository _trips;
  AppLifecycleListener? _lifecycle;
  bool _pending = false;
  bool _opening = false;

  void start() {
    _lifecycle = AppLifecycleListener(onResume: () => unawaited(check()));
    _router.routerDelegate.addListener(_onRoute);
    unawaited(check()); // app chết, mở lại từ thông báo
  }

  /// Hỏi native; có yêu cầu → mở màn khi router sẵn sàng.
  @visibleForTesting
  Future<void> check() async {
    if (await _trips.consumeOpenRequest() case Ok(value: true)) {
      _pending = true;
      await _tryOpen();
    }
  }

  void _onRoute() => unawaited(_tryOpen());

  String? get _location {
    final matches = _router.routerDelegate.currentConfiguration;
    return matches.isEmpty ? null : matches.last.matchedLocation;
  }

  Future<void> _tryOpen() async {
    if (!_pending || _opening) return;
    final location = _location;
    // Splash đang đọc phiên / chưa đăng nhập: giữ yêu cầu, router đi tiếp sẽ gọi lại.
    if (location == null ||
        location == RoutePaths.splash ||
        location == RoutePaths.login) {
      return;
    }
    _pending = false;
    if (location == RoutePaths.tripRecording) return;
    _opening = true;
    try {
      // Hỏi lại native: chuyến có thể đã kết thúc (bấm "Dừng" ngay trước đó).
      final status = await _trips.refresh();
      if (status case Ok(value: _?)
          when _location != RoutePaths.tripRecording) {
        unawaited(_router.push(RoutePaths.tripRecording));
      }
    } finally {
      _opening = false;
    }
  }

  void dispose() {
    _lifecycle?.dispose();
    _router.routerDelegate.removeListener(_onRoute);
  }
}
