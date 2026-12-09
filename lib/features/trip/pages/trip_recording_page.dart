import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/trip/bloc/trip_cubit.dart';
import 'package:fleet_companion/features/trip/widgets/elapsed_chip.dart';
import 'package:fleet_companion/features/trip/widgets/interrupt_reason_text.dart';
import 'package:fleet_companion/features/trip/widgets/trip_map.dart';
import 'package:fleet_companion/features/trip/widgets/trip_sheet.dart';
import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:fleet_companion/shared/error/failure_message.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/theme/tone.dart';
import 'package:fleet_companion/shared/ui/widgets/app_toast.dart';
import 'package:fleet_companion/shared/ui/widgets/status_chip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:go_router/go_router.dart';

/// Màn 05 · Chuyến đi đang ghi – toàn màn (ngoài khung tab): bản đồ + tấm chỉ số.
///
/// Chuyến kết thúc ở nơi khác (nút Dừng trên thông báo Android) → tự đóng màn.
class TripRecordingPage extends StatefulWidget {
  const TripRecordingPage({this.tileProvider, super.key});

  /// Chỉ test truyền (không tải ảnh nền qua mạng).
  final TileProvider? tileProvider;

  @override
  State<TripRecordingPage> createState() => _TripRecordingPageState();
}

class _TripRecordingPageState extends State<TripRecordingPage> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    final cubit = context.read<TripCubit>();
    // Quay lại từ nền: chuyến có thể đã bị gián đoạn khi app không hiển thị.
    _lifecycle = AppLifecycleListener(
      onResume: () => unawaited(cubit.refresh()),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _confirmEnd() async {
    final lang = context.lang;
    final colors = context.appColors;
    final cubit = context.read<TripCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(lang.tripEndConfirmTitle),
        content: Text(lang.tripEndConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(lang.commonCancel),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: colors.error),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(lang.endTrip),
          ),
        ],
      ),
    );
    if (!(confirmed ?? false) || !mounted) return;
    final result = await context.withLoading(cubit.stop);
    if (!mounted) return;
    // Thành công: listener bên dưới thấy status = null và đóng màn.
    if (result case Err(:final failure)) {
      AppToast.show(context, title: failure.message(context), tone: Tone.error);
    }
  }

  Future<void> _showInterrupted(TripInterrupted status) => showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(context.lang.tripInterruptedTitle),
      content: Text(interruptReasonText(context.lang, status.reason)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.lang.commonClose),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    return BlocListener<TripCubit, TripScreenState>(
      listenWhen: (prev, next) => prev.status != next.status,
      listener: (context, state) {
        switch (state.status) {
          case null:
            if (context.canPop()) context.pop();
          case final TripInterrupted interrupted:
            unawaited(_showInterrupted(interrupted));
          case TripRecording():
            break;
        }
      },
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              child: BlocBuilder<TripCubit, TripScreenState>(
                buildWhen: (prev, next) =>
                    prev.points != next.points ||
                    prev.status.runtimeType != next.status.runtimeType,
                builder: (context, state) => TripMap(
                  points: state.points,
                  tileProvider: widget.tileProvider,
                  topLeading: Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      switch (state.status) {
                        TripRecording(:final startedAt) => ElapsedChip(
                          startedAt: startedAt,
                        ),
                        _ => StatusChip(
                          label: lang.tripStatusInterrupted,
                          tone: Tone.error,
                          showDot: true,
                        ),
                      },
                      if (state.points.isEmpty && state.status is TripRecording)
                        StatusChip(label: lang.tripWaitingGps),
                    ],
                  ),
                ),
              ),
            ),
            TripSheet(onEnd: () => unawaited(_confirmEnd())),
          ],
        ),
      ),
    );
  }
}
