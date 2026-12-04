import 'package:meta/meta.dart';

/// Native báo trạng thái kết nối đổi (vd mất kết nối, người dùng ngắt).
@immutable
class ConnectionStatus {
  const ConnectionStatus({required this.connected, this.reason});

  final bool connected;

  /// `user` = người dùng chủ động ngắt; giá trị khác = lý do từ native.
  final String? reason;

  bool get disconnectedByUser => !connected && reason == 'user';
}
