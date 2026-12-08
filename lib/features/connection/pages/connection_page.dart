import 'package:fleet_companion/features/connection/bloc/connection_cubit.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:fleet_companion/shared/error/failure_message.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/navigation/route_paths.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/theme/tone.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:fleet_companion/shared/ui/widgets/app_card.dart';
import 'package:fleet_companion/shared/ui/widgets/app_segmented.dart';
import 'package:fleet_companion/shared/ui/widgets/app_toast.dart';
import 'package:fleet_companion/shared/ui/widgets/icon_square_button.dart';
import 'package:fleet_companion/shared/ui/widgets/list_item_card.dart';
import 'package:fleet_companion/shared/ui/widgets/radio_card.dart';
import 'package:fleet_companion/shared/ui/widgets/section_title.dart';
import 'package:fleet_companion/shared/ui/widgets/status_chip.dart';
import 'package:fleet_companion/shared/ui/widgets/tone_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Màn Kết nối xe. [ConnectionCubit] được cấp ở router.
class ConnectionPage extends StatelessWidget {
  const ConnectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ConnectionCubit, ConnectionScreenState>(
      // Chỉ phản ứng khi một lần kết nối vừa kết thúc (connecting → …):
      // mở màn lúc đã kết nối (để ngắt) không bị đẩy về Bảng ĐK.
      listenWhen: (prev, curr) =>
          prev.connection is VehicleConnecting &&
          curr.connection != prev.connection,
      listener: (context, state) {
        final connection = state.connection;
        if (connection is VehicleConnected) {
          context.go(RoutePaths.dashboard); // Kết nối thành công → về Bảng ĐK
        } else if (connection case VehicleDisconnected(:final failure?)) {
          AppToast.show(
            context,
            title: failure.message(context),
            tone: Tone.error,
          );
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
            child: BlocBuilder<ConnectionCubit, ConnectionScreenState>(
              builder: (context, state) => Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.lg,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: AppSpacing.lg,
                        children: [
                          const _Header(),
                          _SourceTabs(state: state),
                          if (state.source == VehicleSourceType.simulator)
                            _SimulatorCard(state: state)
                          else
                            const _BleSection(),
                        ],
                      ),
                    ),
                  ),
                  _ActionButton(connection: state.connection),
                  const SizedBox(height: AppSpacing.xxxl),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    return Row(
      children: [
        IconSquareButton(
          icon: AppIcons.chevronLeft,
          tooltip: lang.commonBack,
          onPressed: () => context.pop(),
        ),
        Expanded(
          child: Text(
            lang.vehicleConnectTitle,
            textAlign: TextAlign.center,
            style: context.textTheme.titleMedium?.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 40), // cân với nút trái → tiêu đề đúng giữa
      ],
    );
  }
}

class _SourceTabs extends StatelessWidget {
  const _SourceTabs({required this.state});

  final ConnectionScreenState state;

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final cubit = context.read<ConnectionCubit>();
    final editable = state.connection is VehicleDisconnected;
    return AppSegmented(
      // Thứ tự khớp enum VehicleSourceType { simulator, ble }.
      items: [lang.vehicleSourceSimulator, lang.vehicleSourceBluetooth],
      selectedIndex: state.source.index,
      onChanged: editable
          ? (i) => cubit.selectSource(VehicleSourceType.values[i])
          : null,
    );
  }
}

class _SimulatorCard extends StatelessWidget {
  const _SimulatorCard({required this.state});

  final ConnectionScreenState state;

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final colors = context.appColors;
    final text = context.textTheme;
    final cubit = context.read<ConnectionCubit>();
    final editable = state.connection is VehicleDisconnected;

    RadioCard option(DrivingScenario s, String title, String hint) => RadioCard(
      title: title,
      subtitle: hint,
      selected: state.scenario == s,
      onTap: editable ? () => cubit.selectScenario(s) : null,
    );

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          Row(
            spacing: AppSpacing.md,
            children: [
              const ToneAvatar(icon: AppIcons.obdDevice, tone: Tone.primary),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 3,
                  children: [
                    Text(lang.vehicleSourceSimulator, style: text.titleMedium),
                    Text(
                      lang.vehicleSimulatorDescription,
                      style: text.bodySmall?.copyWith(color: colors.textMuted),
                    ),
                  ],
                ),
              ),
              _ConnectionChip(connection: state.connection),
            ],
          ),
          SectionTitle(lang.vehicleScenario),
          Column(
            spacing: AppSpacing.sm,
            children: [
              option(
                DrivingScenario.city,
                lang.vehicleScenarioCity,
                lang.vehicleScenarioCityHint,
              ),
              option(
                DrivingScenario.highway,
                lang.vehicleScenarioHighway,
                lang.vehicleScenarioHighwayHint,
              ),
              option(
                DrivingScenario.incident,
                lang.vehicleScenarioIncident,
                lang.vehicleScenarioIncidentHint,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ConnectionChip extends StatelessWidget {
  const _ConnectionChip({required this.connection});

  final VehicleConnection connection;

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final (label, tone) = switch (connection) {
      VehicleConnecting() => (lang.vehicleConnecting, Tone.primary),
      VehicleConnected() => (
        lang.vehicleConnectedVia(lang.vehicleSourceSimulator),
        Tone.success,
      ),
      VehicleDisconnected(failure: _?) => (
        lang.vehicleConnectFailed,
        Tone.error,
      ),
      VehicleDisconnected() => (lang.vehicleReady, Tone.success),
    };
    return StatusChip(label: label, tone: tone, showDot: true);
  }
}

class _BleSection extends StatelessWidget {
  const _BleSection();

  /// Dữ liệu mẫu theo mockup – thay bằng kết quả quét BLE khi làm BleObdSource.
  static const _sampleDevice = 'OBDII-ELM327';
  static const _sampleRssi = -62;

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final colors = context.appColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          child: Row(
            spacing: AppSpacing.md,
            children: [
              const ToneAvatar(icon: AppIcons.bluetooth, tone: Tone.warning),
              Expanded(
                child: Text(
                  lang.vehicleBleNotSupported,
                  style: context.textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        SectionTitle(lang.vehicleNearbyDevices),
        ListItemCard(
          dimmed: true,
          leading: const ToneAvatar(icon: AppIcons.bluetooth),
          title: _sampleDevice,
          subtitle:
              '${lang.vehicleSignal(_sampleRssi)} · ${lang.vehicleNotPaired}',
          trailing: AppIcon(
            AppIcons.chevronRight,
            size: 20,
            color: colors.textMuted,
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.connection});

  final VehicleConnection connection;

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final colors = context.appColors;
    final cubit = context.read<ConnectionCubit>();
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: switch (connection) {
        VehicleConnected() => FilledButton(
          // Nút "nguy hiểm": nền error, chữ trắng.
          style: FilledButton.styleFrom(
            backgroundColor: colors.error,
            foregroundColor: context.colorScheme.onError,
          ),
          onPressed: cubit.disconnect,
          child: Text(lang.vehicleDisconnect),
        ),
        VehicleConnecting() => FilledButton.icon(
          onPressed: null,
          icon: const SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          label: Text(lang.vehicleConnecting),
        ),
        VehicleDisconnected() => FilledButton.icon(
          onPressed: cubit.connect,
          icon: AppIcon(AppIcons.bluetooth, size: 20, color: colors.onPrimary),
          label: Text(lang.vehicleConnect),
        ),
      },
    );
  }
}
