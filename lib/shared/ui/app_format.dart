import 'package:fleet_companion/l10n/gen/app_localizations.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// Định dạng số / giờ / ngày (Hôm nay · Hôm qua · dd/MM) theo ngôn ngữ đang
/// chọn (giờ máy). Dùng ở Lịch sử và Cảnh báo.
class AppFormat {
  AppFormat.of(BuildContext context)
    : lang = context.lang,
      _locale = Localizations.localeOf(context).toLanguageTag();

  final AppLocalizations lang;
  final String _locale;

  late final _time = DateFormat.Hm(_locale);
  late final _dayMonth = DateFormat.Md(_locale);
  late final _integer = NumberFormat.decimalPattern(_locale);
  late final _oneDecimal = NumberFormat.decimalPattern(_locale)
    ..minimumFractionDigits = 1
    ..maximumFractionDigits = 1;

  String time(DateTime t) => _time.format(t.toLocal());

  String dayMonth(DateTime t) => _dayMonth.format(t.toLocal());

  /// "Hôm nay" / "Hôm qua" / "30/11".
  String day(DateTime t, {DateTime? now}) {
    final local = t.toLocal();
    final today = (now ?? DateTime.now()).toLocal();
    // So ngày lịch qua UTC → không lệch ở ngày đổi giờ mùa hè (23 / 25 giờ).
    final days = DateTime.utc(
      today.year,
      today.month,
      today.day,
    ).difference(DateTime.utc(local.year, local.month, local.day)).inDays;
    return switch (days) {
      0 => lang.commonToday,
      1 => lang.commonYesterday,
      _ => dayMonth(t),
    };
  }

  String oneDecimal(double v) => _oneDecimal.format(v);

  String integer(num v) => _integer.format(v.round());

  /// "24 phút" / "1 giờ 5 phút"; `null` → "–".
  String duration(Duration? d) {
    if (d == null) return '–';
    final minutes = d.inMinutes;
    return minutes < 60
        ? lang.durationMinutes(minutes)
        : lang.durationHoursMinutes(minutes ~/ 60, minutes % 60);
  }
}
