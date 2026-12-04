import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/dashboard/presentation/widgets/stat_tile.dart';
import 'package:fleet_companion/features/dashboard/presentation/widgets/status_banner.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:fleet_companion/shared/error/failure_message.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/navigation/route_paths.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

/// Đã kết nối: thông tin xe + tốc độ + lưới chỉ số, cập nhật mỗi lần đọc.
/// [lost] = mất kết nối giữa chừng: chữ đỏ, số cuối mờ 50% (spec 04).
class LiveView extends StatelessWidget {
  const LiveView({
    required this.source,
    required this.info,
    this.telemetry,
    this.readFailure,
    this.lost = false,
    super.key,
  });

  final VehicleSourceType source;
  final VehicleInfo info;
  final Telemetry? telemetry;
  final Failure? readFailure;
  final bool lost;

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final colors = context.appColors;
    final text = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final oneDecimal = NumberFormat('#,##0.0', locale);
    final integer = NumberFormat.decimalPattern(locale);
    final t = telemetry;
    final sourceLabel = switch (source) {
      VehicleSourceType.simulator => lang.vehicleSourceSimulator,
      VehicleSourceType.ble => lang.vehicleSourceBluetooth,
    };
    final statusColor = lost ? colors.error : colors.success;
    final columns = context.windowSize == WindowSize.compact ? 2 : 4;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        // ---- Xe + trạng thái kết nối ----
        Text(
          '${info.model} · ${info.plate}',
          style: text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            _Dot(color: statusColor),
            const SizedBox(width: 6),
            Text(
              lost
                  ? lang.vehicleDisconnected
                  : lang.vehicleConnectedVia(sourceLabel),
              style: text.labelMedium?.copyWith(color: statusColor),
            ),
            const Spacer(),
            Text(
              lang.vehicleVin(info.vin),
              style: text.bodySmall?.copyWith(color: colors.textMuted),
            ),
          ],
        ),
        if (readFailure case final failure?) ...[
          const SizedBox(height: 12),
          StatusBanner(
            message: failure.message(context),
            color: colors.warning,
          ),
        ],
        const SizedBox(height: 16),

        if (t == null)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 40),
            child: Center(child: CircularProgressIndicator()),
          )
        else ...[
          Opacity(
            opacity: lost ? 0.5 : 1,
            child: Column(
              children: [
                // ---- Tốc độ ----
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: colors.outline),
                  ),
                  child: Semantics(
                    label: lang.dashboardSpeedSemantics(t.speedKmh.round()),
                    excludeSemantics: true,
                    child: Column(
                      children: [
                        Text(
                          lang.speed,
                          style: text.bodySmall?.copyWith(
                            color: colors.textMuted,
                          ),
                        ),
                        Text(
                          integer.format(t.speedKmh.round()),
                          style: text.displayLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colors.text,
                          ),
                        ),
                        Text(
                          lang.unitKmh,
                          style: text.bodyMedium?.copyWith(
                            color: colors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // ---- Lưới chỉ số ----
                GridView.count(
                  crossAxisCount: columns,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.45,
                  children: [
                    StatTile(
                      label: lang.dashboardRpm,
                      icon: AppIcons.gauge,
                      value: integer.format(t.rpm),
                      unit: lang.unitRpm,
                      progress: t.rpm / 7000,
                    ),
                    StatTile(
                      label: lang.dashboardFuel,
                      icon: AppIcons.fuel,
                      value: oneDecimal.format(t.fuelPercent),
                      unit: lang.unitPercent,
                      progress: t.fuelPercent / 100,
                      progressColor: t.fuelPercent < 15
                          ? colors.warning
                          : colors.success,
                    ),
                    StatTile(
                      label: lang.dashboardCoolant,
                      icon: AppIcons.thermometer,
                      value: oneDecimal.format(t.coolantC),
                      unit: lang.unitCelsius,
                      progress: t.coolantC / 120,
                      progressColor: t.coolantC >= 105
                          ? colors.error
                          : colors.primary,
                    ),
                    StatTile(
                      label: lang.dashboardFaultCodes,
                      icon: AppIcons.obdDevice,
                      value: t.hasFaults
                          ? t.dtcCodes.join(', ')
                          : integer.format(0),
                      valueColor: t.hasFaults ? colors.error : null,
                      caption: t.hasFaults ? null : lang.dashboardNoFaults,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            lang.dashboardUpdatedAt(DateFormat.Hms(locale).format(t.readAt)),
            style: text.bodySmall?.copyWith(color: colors.textMuted),
          ),
        ],

        const SizedBox(height: 4),
        Text(
          lang.dashboardPollingNote,
          style: text.bodySmall?.copyWith(color: colors.textMuted),
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 48,
          // Ngắt / đổi kịch bản ở màn 03.
          child: OutlinedButton(
            onPressed: () =>
                unawaited(context.push<void>(RoutePaths.connection)),
            child: Text(lang.vehicleConnectTitle),
          ),
        ),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: 8,
    height: 8,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}
