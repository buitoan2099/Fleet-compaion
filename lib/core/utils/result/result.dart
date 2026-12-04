/// Kết quả của một thao tác: thành công ([Ok]) hoặc thất bại ([Err]).
///
///
///
/// ```dart
/// final result = await repository.getVehicleInfo();
/// switch (result) {
///   case Ok(:final value):    emit(state.copyWith(info: value));
///   case Err(:final failure): emit(state.copyWith(failure: failure));
/// }
/// ```
library;

import 'package:dio/dio.dart';
import 'package:fleet_companion/core/utils/failure/failure.dart';
import 'package:fleet_companion/core/utils/failure/failure_mapper.dart';
import 'package:flutter/services.dart';
import 'package:meta/meta.dart';

part 'error.dart';
part 'success.dart';

@immutable
sealed class Result<T> {
  const Result();

  /// Bọc một giá trị thành công.
  const factory Result.ok(T value) = Ok<T>;

  /// Bọc một lỗi.
  const factory Result.err(Failure failure) = Err<T>;

  bool get isOk => this is Ok<T>;

  bool get isErr => this is Err<T>;

  /// Giá trị nếu thành công, ngược lại `null`.
  T? get valueOrNull => switch (this) {
    Ok(:final value) => value,
    Err() => null,
  };

  /// Lỗi nếu thất bại, ngược lại `null`.
  Failure? get failureOrNull => switch (this) {
    Ok() => null,
    Err(:final failure) => failure,
  };

  /// Xử lý cả 2 trường hợp, trả về một giá trị. Bắt buộc truyền đủ 2 nhánh.
  R when<R>({
    required R Function(T value) ok,
    required R Function(Failure failure) err,
  }) => switch (this) {
    Ok(:final value) => ok(value),
    Err(:final failure) => err(failure),
  };

  /// Giá trị nếu thành công, ngược lại giá trị dự phòng.
  T getOrElse(T Function(Failure failure) orElse) => switch (this) {
    Ok(:final value) => value,
    Err(:final failure) => orElse(failure),
  };

  /// Đổi giá trị thành công sang kiểu khác, giữ nguyên lỗi.
  /// Ví dụ: `Result<TripDto>` → `Result<Trip>`.
  Result<R> map<R>(R Function(T value) transform) => switch (this) {
    Ok(:final value) => Ok(transform(value)),
    Err(:final failure) => Err(failure),
  };

  /// Nối bước tiếp theo cũng trả về Result (đồng bộ).
  Result<R> flatMap<R>(Result<R> Function(T value) next) => switch (this) {
    Ok(:final value) => next(value),
    Err(:final failure) => Err(failure),
  };

  /// Nối bước tiếp theo bất đồng bộ. Lỗi ở bước trước → bỏ qua bước sau.
  Future<Result<R>> flatMapAsync<R>(
    Future<Result<R>> Function(T value) next,
  ) async => switch (this) {
    Ok(:final value) => await next(value),
    Err(:final failure) => Err(failure),
  };

  /// Đổi lỗi sang lỗi khác (ví dụ gộp lỗi kỹ thuật thành lỗi nghiệp vụ).
  Result<T> mapFailure(Failure Function(Failure failure) transform) =>
      switch (this) {
        Ok() => this,
        Err(:final failure) => Err(transform(failure)),
      };
}

// ============================================================================
// Bọc lời gọi
// ============================================================================

/// Gọi API, đổi [DioException] sang [Failure].
///
/// Cố ý **không** bắt lỗi khác (TypeError, lỗi parse JSON do code sai...):
/// lỗi lập trình phải lộ ra để sửa và để Crashlytics ghi lại, không bị giấu
/// thành "lỗi mạng".
Future<Result<T>> guardApi<T>(Future<T> Function() call) async {
  try {
    return Ok(await call());
  } on DioException catch (e) {
    return Err(failureFromDio(e));
  }
}

/// Gọi plugin native, đổi [PlatformException] sang [Failure].
Future<Result<T>> guardNative<T>(Future<T> Function() call) async {
  try {
    return Ok(await call());
  } on PlatformException catch (e) {
    return Err(failureFromPlatform(e));
  }
}
