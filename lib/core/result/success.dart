part of 'result.dart';

/// Thành công.
@immutable
final class Ok<T> extends Result<T> {
  const Ok(this.value);

  final T value;

  @override
  bool operator ==(Object other) => other is Ok<T> && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'Ok($value)';
}

/// Viết gọn cho hàm không trả dữ liệu: `return const Ok(unit);`
const unit = Unit._();

/// Thay cho `void` trong `Result<Unit>`.
final class Unit {
  const Unit._();

  @override
  String toString() => 'unit';
}
