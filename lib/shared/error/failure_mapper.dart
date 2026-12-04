import 'dart:io';

import 'package:dio/dio.dart';
import 'package:fleet_companion/core/result/result.dart';
import 'package:flutter/services.dart';

/// "Dịch" exception của từng nguồn sang [Failure]. Chỉ dùng ở lớp **data**
/// (repository impl / datasource) – domain và UI không import file này.

// ============================================================================
// API (Dio)
// ============================================================================

Failure failureFromDio(DioException e) {
  return switch (e.type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout => const TimeoutFailure(),
    DioExceptionType.connectionError => const NoInternetFailure(),
    DioExceptionType.cancel => const CancelledFailure(),
    DioExceptionType.badResponse => _failureFromStatus(e.response),
    DioExceptionType.unknown when e.error is SocketException =>
      const NoInternetFailure(),
    _ => UnknownFailure(e, e.stackTrace),
  };
}

Failure _failureFromStatus(Response<dynamic>? response) {
  final status = response?.statusCode ?? 0;
  final message = _serverMessage(response?.data);
  return switch (status) {
    401 => const UnauthorizedFailure(),
    final int code when code >= 500 => ServerFailure(code, message),
    final int code => RequestFailure(code, message),
  };
}

/// Lấy câu lỗi từ body server một cách an toàn, chấp nhận các dạng:
/// `"text"`, `{"message": "..."}`, `{"error": {"message": "..."}}`.
/// Không bao giờ ném lỗi (body có thể là List, null, số...).
String? _serverMessage(Object? data) {
  if (data is String) return data.trim().isEmpty ? null : data;
  if (data is Map) {
    final direct = data['message'];
    if (direct is String && direct.isNotEmpty) return direct;
    final error = data['error'];
    if (error is Map && error['message'] is String) {
      return error['message'] as String;
    }
    if (error is String && error.isNotEmpty) return error;
  }
  return null;
}

// ============================================================================
// Native (plugin)
// ============================================================================

/// Code phải khớp với `FlutterError` (Kotlin) / `PigeonError` (Swift).
Failure failureFromPlatform(PlatformException e) {
  return switch (e.code) {
    'NOT_CONNECTED' => const NotConnectedFailure(),
    'NOT_SUPPORTED' => NotSupportedFailure(e.message),
    'PERMISSION_DENIED' => PermissionFailure(e.message),
    // Pigeon: native chưa setUp / chưa build lại → không có ai trả lời
    'channel-error' => NativeFailure(e.code, e.message),
    _ => NativeFailure(e.code, e.message),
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
