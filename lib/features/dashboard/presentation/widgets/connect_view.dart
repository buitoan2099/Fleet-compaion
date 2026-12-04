import 'package:fleet_companion/features/dashboard/presentation/bloc/dashboard_cubit.dart';
import 'package:fleet_companion/features/dashboard/presentation/widgets/status_banner.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:fleet_companion/shared/error/failure_message.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Chưa kết nối / đang kết nối: chọn kịch bản simulator + nút Kết nối.
class ConnectView extends StatelessWidget {
  const ConnectView({required this.state, super.key});

  final DashboardState state;

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final colors = context.appColors;
    final text = Theme.of(context).textTheme;
    final cubit = context.read<DashboardCubit>();
    final connecting = state is DashboardConnecting;
    final failure = switch (state) {
      DashboardDisconnected(:final failure) => failure,
      _ => null,
    };

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Center(child: AppIcon(AppIcons.car, size: 56, color: colors.primary)),
        const SizedBox(height: 16),
        Text(
          lang.vehicleNotConnected,
          textAlign: TextAlign.center,
          style: text.titleLarge,
        ),
        const SizedBox(height: 8),
        Text(
          lang.vehicleNotConnectedHint,
          textAlign: TextAlign.center,
          style: text.bodyMedium?.copyWith(color: colors.textMuted),
        ),
        if (failure != null) ...[
          const SizedBox(height: 16),
          StatusBanner(message: failure.message(context), color: colors.error),
        ],
        const SizedBox(height: 24),
        Text(
          lang.vehicleScenario,
          style: text.labelLarge?.copyWith(color: colors.textMuted),
        ),
        const SizedBox(height: 8),
        SegmentedButton<DrivingScenario>(
          showSelectedIcon: false,
          segments: [
            ButtonSegment(
              value: DrivingScenario.city,
              label: Text(lang.vehicleScenarioCity),
            ),
            ButtonSegment(
              value: DrivingScenario.highway,
              label: Text(lang.vehicleScenarioHighway),
            ),
            ButtonSegment(
              value: DrivingScenario.incident,
              label: Text(lang.vehicleScenarioIncident),
            ),
          ],
          selected: {state.scenario},
          onSelectionChanged: connecting
              ? null
              : (s) => cubit.selectScenario(s.first),
        ),
        const SizedBox(height: 6),
        Text(switch (state.scenario) {
          DrivingScenario.city => lang.vehicleScenarioCityHint,
          DrivingScenario.highway => lang.vehicleScenarioHighwayHint,
          DrivingScenario.incident => lang.vehicleScenarioIncidentHint,
        }, style: text.bodySmall?.copyWith(color: colors.textMuted)),
        const SizedBox(height: 24),
        SizedBox(
          height: 56,
          child: FilledButton.icon(
            onPressed: connecting ? null : cubit.connect,
            icon: connecting
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : AppIcon(
                    AppIcons.bluetooth,
                    size: 20,
                    color: colors.onPrimary,
                  ),
            label: Text(
              connecting ? lang.vehicleConnecting : lang.vehicleConnect,
            ),
          ),
        ),
      ],
    );
  }
}
