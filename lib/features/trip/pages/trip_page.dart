import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/trip/bloc/trip_cubit.dart';
import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:fleet_companion/shared/error/failure_message.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/navigation/route_paths.dart';
import 'package:fleet_companion/shared/theme/tone.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:fleet_companion/shared/ui/widgets/app_toast.dart';
import 'package:fleet_companion/shared/ui/widgets/empty_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Tab Chuyến đi: chưa ghi → EmptyState + "Bắt đầu"; đang có chuyến → nút mở
/// màn đang ghi (toàn màn, ẩn thanh điều hướng – tránh chạm nhầm khi lái).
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
              ? EmptyState(
                  illustration: AppIllustrations.emptyTrips,
                  title: lang.tripActiveTitle,
                  action: FilledButton.icon(
                    onPressed: () =>
                        unawaited(context.push(RoutePaths.tripRecording)),
                    icon: AppIcon(
                      AppIcons.route,
                      size: 20,
                      color: colors.onPrimary,
                    ),
                    label: Text(lang.tripView),
                  ),
                )
              : EmptyState(
                  illustration: AppIllustrations.emptyTrips,
                  title: lang.tripIdleTitle,
                  description: lang.tripIdleHint,
                  action: FilledButton.icon(
                    onPressed: () => unawaited(_start(context)),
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

  /// Thiếu quyền vị trí → màn 02 trước; đủ → hỏi quyền thông báo nếu còn hỏi
  /// được → bắt đầu (loading toàn app) → màn đang ghi.
  static Future<void> _start(BuildContext context) async {
    final cubit = context.read<TripCubit>();
    final lang = context.lang;
    if (!await cubit.hasLocationPermission()) {
      if (!context.mounted) return;
      // Màn 02 đã gồm bước quyền thông báo.
      final granted = await context.push<bool>(RoutePaths.locationPermission);
      if (!(granted ?? false) || !context.mounted) return;
    } else {
      await cubit.askNotificationsIfNeeded();
    }
    // Chữ thông báo nền (Android) theo ngôn ngữ app, không theo ngôn ngữ máy.
    final settings = TripSettings(
      notificationTitle: lang.tripNotificationTitle,
      notificationText: lang.tripNotificationText,
      stopLabel: lang.tripNotificationStop,
      interruptedTitle: lang.tripInterruptedTitle,
      interruptedText: lang.tripInterruptedNotificationText,
    );
    if (!context.mounted) return;
    final result = await context.withLoading(() => cubit.start(settings));
    if (!context.mounted) return;
    switch (result) {
      case Ok():
        unawaited(context.push(RoutePaths.tripRecording));
      case Err(:final failure):
        AppToast.show(
          context,
          title: failure.message(context),
          tone: Tone.error,
        );
    }
  }
}
