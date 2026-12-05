/// Số di động Việt Nam: 10 số, bắt đầu bằng 0 (vd 0901234567).
///
/// Chỉ kiểm tra định dạng để báo lỗi sớm trên form – server vẫn kiểm tra lại.
/// Regex để private: nơi dùng gọi validator, không tự viết lại regex.
abstract final class PhoneValidator {
  static final _vnMobile = RegExp(r'^0\d{9}$');

  static bool isValid(String value) => _vnMobile.hasMatch(value);
}
