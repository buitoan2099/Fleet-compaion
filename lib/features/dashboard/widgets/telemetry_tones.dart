import 'package:fleet_companion/shared/theme/tone.dart';

/// Mức màu cho các chỉ số trên Bảng ĐK. Tách thành hàm thuần để test các
/// mốc biên mà không cần dựng widget.

/// Nhiên liệu (%): > 60 đầy · 30–60 bình thường · ≤ 30 sắp hết · ≤ 10 rất thấp.
Tone fuelTone(double percent) => switch (percent) {
  <= 10 => Tone.error,
  <= 30 => Tone.warning,
  <= 60 => Tone.primary,
  _ => Tone.success,
};

/// Nhiệt độ nước làm mát (°C): < 70 máy còn nguội · 70–99 bình thường (máy
/// chạy quanh 85–95) · 100–104 nóng · ≥ 105 quá nhiệt.
Tone coolantTone(double celsius) => switch (celsius) {
  >= 105 => Tone.error,
  >= 100 => Tone.warning,
  >= 70 => Tone.success,
  _ => Tone.primary,
};
