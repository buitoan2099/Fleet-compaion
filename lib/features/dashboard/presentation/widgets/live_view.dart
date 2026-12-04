import 'package:fleet_companion/features/dashboard/presentation/bloc/dashboard_cubit.dart';
import 'package:fleet_companion/features/dashboard/presentation/widgets/stat_tile.dart';
import 'package:fleet_companion/features/dashboard/presentation/widgets/status_banner.dart';
import 'package:fleet_companion/shared/error/failure_message.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

/// Đã kết nối: thông tin xe + tốc độ + lưới chỉ số, cập nhật mỗi lần đọc.
class LiveView extends StatelessWidget {
  const LiveView({required this.state, super.key});

  final DashboardConnected state;

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final colors = context.appColors;
    final text = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final oneDecimal = NumberFormat('#,##0.0', locale);
    final integer = NumberFormat.decimalPattern(locale);
    final t = state.telemetry;
    final columns = context.windowSize == WindowSize.compact ? 2 : 4;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        // ---- Xe + trạng thái kết nối ----
        Text(
          '${state.info.model} · ${state.info.plate}',
          style: text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            _Dot(color: colors.success),
            const SizedBox(width: 6),
            Text(
              lang.vehicleConnectedVia(lang.vehicleSourceSimulator),
              style: text.labelMedium?.copyWith(color: colors.success),
            ),
            const Spacer(),
            Text(
              lang.vehicleVin(state.info.vin),
              style: text.bodySmall?.copyWith(color: colors.textMuted),
            ),
          ],
        ),
        if (state.readFailure != null) ...[
          const SizedBox(height: 12),
          StatusBanner(
            message: state.readFailure!.message(context),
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
                    style: text.bodySmall?.copyWith(color: colors.textMuted),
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
                    style: text.bodyMedium?.copyWith(color: colors.textMuted),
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
                value: t.hasFaults ? t.dtcCodes.join(', ') : integer.format(0),
                valueColor: t.hasFaults ? colors.error : null,
                caption: t.hasFaults ? null : lang.dashboardNoFaults,
              ),
            ],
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
          child: OutlinedButton(
            onPressed: context.read<DashboardCubit>().disconnect,
            child: Text(lang.vehicleDisconnect),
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
