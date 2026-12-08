import 'package:fleet_companion/features/dashboard/presentation/bloc/dashboard_cubit.dart';
import 'package:fleet_companion/features/dashboard/presentation/widgets/disconnected_view.dart';
import 'package:fleet_companion/features/dashboard/presentation/widgets/live_view.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Bảng điều khiển (bản tạm). [DashboardCubit] được cấp ở router (lớp app),
/// để feature không phải import DI.
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.lang.navDashboard)),
      body: SafeArea(
        top: false,
        child: BlocBuilder<DashboardCubit, DashboardState>(
          builder: (context, state) => switch (state) {
            DashboardDisconnected() => const DisconnectedView(),
            DashboardConnecting() => const Center(
              child: CircularProgressIndicator(),
            ),
            DashboardConnected(
              :final source,
              :final info,
              :final telemetry,
              :final readFailure,
            ) =>
              LiveView(
                source: source,
                info: info,
                telemetry: telemetry,
                readFailure: readFailure,
              ),
            DashboardLost(:final source, :final info, :final telemetry) =>
              LiveView(
                source: source,
                info: info,
                telemetry: telemetry,
                lost: true,
              ),
          },
        ),
      ),
    );
  }
}
