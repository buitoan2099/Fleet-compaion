part of 'result.dart';

/// Thất bại. Mang theo [Failure] đã được phân loại.
///
/// Đặt tên `Err` (không phải `Error`) để không trùng `Error` có sẵn của Dart.
@immutable
final class Err<T> extends Result<T> {
  const Err(this.failure);

  final Failure failure;

  @override
  bool operator ==(Object other) => other is Err<T> && other.failure == failure;

  @override
  int get hashCode => failure.hashCode;

  @override
  String toString() => 'Err($failure)';
}
