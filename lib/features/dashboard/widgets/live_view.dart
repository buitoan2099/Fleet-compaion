import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/dashboard/bloc/dashboard_cubit.dart';
import 'package:fleet_companion/features/dashboard/widgets/speed_gauge.dart';
import 'package:fleet_companion/features/dashboard/widgets/stat_tile.dart';
import 'package:fleet_companion/features/dashboard/widgets/status_banner.dart';
import 'package:fleet_companion/features/dashboard/widgets/telemetry_tones.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:fleet_companion/shared/error/failure_message.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/navigation/route_paths.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/theme/tone.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/widgets/app_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

/// Phần số liệu của Bảng ĐK khi có xe: đồng hồ tốc độ + lưới 4 chỉ số + nút.
/// [lost] = mất kết nối giữa chừng: số cuối mờ 50%.
///
/// Telemetry đến ~5 lần/giây nên không truyền qua constructor: trang chỉ dựng
/// lại [LiveView] khi đổi trạng thái / xe; từng ô tự chọn giá trị của mình
/// bằng [_watch] → chỉ ô có **số hiển thị** đổi mới rebuild.
class LiveView extends StatelessWidget {
  const LiveView({this.readFailure, this.lost = false, super.key});

  /// Hẹp hơn → lưới 2 cột: StatTile (tỉ lệ 1,45) cần rộng ~170 mới không
  /// tràn chữ → 4 ô + 3 khe 12.
  static const _fourColumnsMinWidth = 720.0;

  final Failure? readFailure;
  final bool lost;

  /// Chọn một giá trị từ telemetry hiện tại; rebuild khi giá trị đó đổi
  /// (so bằng `==`). Nên trả đúng giá trị **hiển thị** (đã làm tròn / định
  /// dạng) để số lẻ đổi mà chữ không đổi thì không vẽ lại.
  static Widget _watch<T>(
    T Function(Telemetry t) pick,
    Widget Function(T value) build,
  ) => BlocSelector<DashboardCubit, DashboardState, (T,)?>(
    // Bọc trong record: `null` ngoài = chưa có telemetry; giá trị bên trong
    // được phép `null` (xe không hỗ trợ số đó).
    selector: (state) => switch (state) {
      DashboardConnected(:final telemetry?) => (pick(telemetry),),
      DashboardLost(:final telemetry?) => (pick(telemetry),),
      _ => null,
    },
    builder: (context, value) =>
        value == null ? const SizedBox.shrink() : build(value.$1),
  );

  static double? _oneDecimal(double? v) =>
      v == null ? null : (v * 10).round() / 10;

  /// Không có số → "–".
  static const _none = '–';

  /// Màu theo mức: thanh tiến độ luôn theo [tone]; riêng mức `error` thì số
  /// cũng đỏ để nhìn lướt thấy ngay (mức khác giữ màu chữ thường cho đỡ rối).
  static Widget _toned(
    BuildContext context,
    Tone tone,
    Widget Function(Color progressColor, Color? valueColor) build,
  ) {
    final color = tone.foreground(context);
    return build(color, tone == Tone.error ? color : null);
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final colors = context.appColors;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final oneDecimal = NumberFormat('#,##0.0', locale);
    final integer = NumberFormat.decimalPattern(locale);
    final wide = context.windowSize == WindowSize.expanded;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: [
        if (readFailure case final failure?)
          StatusBanner(
            message: failure.message(context),
            color: colors.warning,
          ),

        // Chờ mẫu đầu: chỉ đổi một lần (null → có số).
        BlocSelector<DashboardCubit, DashboardState, bool>(
          selector: (state) => switch (state) {
            DashboardConnected(:final telemetry) => telemetry != null,
            DashboardLost(:final telemetry) => telemetry != null,
            _ => false,
          },
          builder: (context, hasTelemetry) => !hasTelemetry
              ? const Padding(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.xxxl),
                  child: Center(child: CircularProgressIndicator()),
                )
              : Opacity(
                  opacity: lost ? 0.5 : 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: AppSpacing.lg,
                    children: [
                      AppCard(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                        // Ô đổi nhiều nhất (~5 lần/giây) → lớp vẽ riêng.
                        child: Center(
                          child: RepaintBoundary(
                            child: _watch(
                              (t) => t.speedKmh?.round(),
                              (kmh) => SpeedGauge(
                                speed: kmh?.toDouble(),
                                size: wide
                                    ? const Size(230, 150)
                                    : const Size(260, 170),
                              ),
                            ),
                          ),
                        ),
                      ),
                      LayoutBuilder(
                        // Theo độ rộng thật của khối (pane trái 400 trên màn rộng vẫn 2 cột),
                        // không theo cửa sổ.
                        builder: (context, box) => GridView.count(
                          crossAxisCount: box.maxWidth < _fourColumnsMinWidth
                              ? 2
                              : 4,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: AppSpacing.md,
                          crossAxisSpacing: AppSpacing.md,
                          childAspectRatio: 1.45,
                          children: [
                            // Vòng tua đổi theo tốc độ (~5 lần/giây).
                            RepaintBoundary(
                              child: _watch(
                                (t) => t.rpm,
                                (rpm) => StatTile(
                                  label: lang.dashboardRpm,
                                  icon: AppIcons.gauge,
                                  value: rpm == null
                                      ? _none
                                      : integer.format(rpm),
                                  unit: lang.unitRpm,
                                  progress: (rpm ?? 0) / 7000,
                                ),
                              ),
                            ),
                            // Làm tròn tới 1 số lẻ (đúng như hiển thị): giá
                            // trị thật đổi mỗi mẫu nhưng chữ đổi hiếm.
                            _watch(
                              (t) => _oneDecimal(t.fuelPercent),
                              (fuel) => _toned(
                                context,
                                fuel == null ? Tone.neutral : fuelTone(fuel),
                                (color, valueColor) => StatTile(
                                  label: lang.dashboardFuel,
                                  icon: AppIcons.fuel,
                                  value: fuel == null
                                      ? _none
                                      : oneDecimal.format(fuel),
                                  unit: lang.unitPercent,
                                  progress: (fuel ?? 0) / 100,
                                  progressColor: color,
                                  valueColor: valueColor,
                                ),
                              ),
                            ),
                            _watch(
                              (t) => _oneDecimal(t.coolantC),
                              (coolant) => _toned(
                                context,
                                coolant == null
                                    ? Tone.neutral
                                    : coolantTone(coolant),
                                (color, valueColor) => StatTile(
                                  label: lang.dashboardCoolant,
                                  icon: AppIcons.thermometer,
                                  value: coolant == null
                                      ? _none
                                      : oneDecimal.format(coolant),
                                  unit: lang.unitCelsius,
                                  progress: (coolant ?? 0) / 120,
                                  progressColor: color,
                                  valueColor: valueColor,
                                ),
                              ),
                            ),
                            // Số mã + mã đầu (record so theo giá trị).
                            _watch(
                              (t) => (
                                count: t.dtcCodes.length,
                                first: t.dtcCodes.firstOrNull,
                              ),
                              (dtc) => StatTile(
                                label: lang.dashboardFaultCodes,
                                icon: AppIcons.alertTriangle,
                                value: integer.format(dtc.count),
                                unit: lang.unitDtc,
                                valueColor: dtc.count == 0
                                    ? colors.success
                                    : colors.error,
                                caption: dtc.first ?? lang.dashboardNoFaults,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
        ),

        // Mỗi trạng thái một nút: đang kết nối → ngắt ngay tại đây; mất kết
        // nối → sang màn Kết nối xe để nối lại (màn đó khoá lựa chọn khi đang
        // kết nối nên mở lúc connected không làm được gì thêm).
        SizedBox(
          height: 48,
          child: lost
              ? OutlinedButton(
                  onPressed: () =>
                      unawaited(context.push<void>(RoutePaths.connection)),
                  child: Text(lang.vehicleConnectTitle),
                )
              : OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: colors.error,
                    side: BorderSide(color: colors.error),
                  ),
                  onPressed: () =>
                      unawaited(context.read<DashboardCubit>().disconnect()),
                  child: Text(lang.vehicleDisconnect),
                ),
        ),
      ],
    );
  }
}
