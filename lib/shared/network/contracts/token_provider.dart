/// Nguồn access token cho `AuthInterceptor`.
///
/// Interface nằm ở `shared/` để interceptor không phụ thuộc module `auth`
/// (`shared/` không được import `modules/`). Module `auth` cài đặt, `app/di` nối.
abstract interface class TokenProvider {
  /// Token hiện tại, đọc đồng bộ (gắn vào mỗi request).
  String? get accessToken;

  /// Lấy token mới sau khi request bị 401; `null` nếu không lấy được.
  /// [failedAccessToken]: token của request vừa bị 401.
  Future<String?> refreshAccessToken({String? failedAccessToken});
}
