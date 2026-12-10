import 'dart:async';

import 'package:injectable/injectable.dart';

/// Trạng thái trong RAM dùng chung giữa `EvidenceRepositoryImpl` (thêm file,
/// hash) và `EvidenceSyncRepositoryImpl` (gửi server) – hai lớp tách theo hai
/// interface domain nhưng cùng một dữ liệu.
@lazySingleton
class EvidenceSignals {
  final _changes = StreamController<void>.broadcast();

  /// File đang được hash ở nền (sau khi thêm / tải lại). Bộ gửi bỏ qua để
  /// không hash trùng; app chết giữa chừng → set rỗng → bộ gửi tự hash lại.
  final Set<String> hashing = {};

  /// Có việc mới cho bộ đồng bộ (không bắn khi chỉ đổi tiến độ tải – tránh
  /// tự kích hoạt lượt đồng bộ vô hạn).
  Stream<void> get changes => _changes.stream;

  void notify() => _changes.add(null);
}
