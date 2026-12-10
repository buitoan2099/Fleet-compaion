import 'dart:async';

import 'package:fleet_companion/features/trip/bloc/trip_cubit.dart';
import 'package:fleet_companion/features/trip/widgets/active_trip_view.dart';
import 'package:fleet_companion/features/trip/widgets/trip_actions.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/navigation/route_paths.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:fleet_companion/shared/ui/widgets/empty_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Tab Chuyến đi: chưa ghi → EmptyState + "Bắt đầu"; đang có chuyến →
/// [ActiveTripView] (cảnh xe chạy + chỉ số) + nút mở màn đang ghi (toàn màn,
/// ẩn thanh điều hướng – tránh chạm nhầm khi lái).
class TripPage extends StatelessWidget {
  const TripPage({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final colors = context.appColors;
    return Scaffold(
      body: SafeArea(
        child: BlocSelector<TripCubit, TripScreenState, bool>(
          selector: (s) => s.status != null,
          builder: (context, active) => active
              ? ActiveTripView(
                  onOpen: () =>
                      unawaited(context.push(RoutePaths.tripRecording)),
                )
              : EmptyState(
                  illustration: AppIllustrations.emptyTrips,
                  title: lang.tripIdleTitle,
                  description: lang.tripIdleHint,
                  action: FilledButton.icon(
                    onPressed: () => unawaited(TripActions.start(context)),
                    icon: AppIcon(
                      AppIcons.play,
                      size: 20,
                      color: colors.onPrimary,
                    ),
                    label: Text(lang.startTrip),
                  ),
                ),
        ),
      ),
    );
  }
}
