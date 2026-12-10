import 'dart:async';

import 'package:fleet_companion/features/trip/bloc/trip_cubit.dart';
import 'package:fleet_companion/features/trip/widgets/elapsed_chip.dart';
import 'package:fleet_companion/features/trip/widgets/interrupt_reason_text.dart';
import 'package:fleet_companion/features/trip/widgets/trip_actions.dart';
import 'package:fleet_companion/features/trip/widgets/trip_map.dart';
import 'package:fleet_companion/features/trip/widgets/trip_sheet.dart';
import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/theme/tone.dart';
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

  Future<void> _showInterrupted(TripInterrupted status) async {
    final lang = context.lang;
    final resume = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(lang.tripInterruptedTitle),
        content: Text(
          '${interruptReasonText(lang, status.reason)}\n\n'
          '${lang.tripInterruptedChoice}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(lang.commonClose),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(lang.tripResume),
          ),
        ],
      ),
    );
    // "Đóng" → vẫn ở màn, tấm đáy có "Kết thúc" / "Ghi tiếp".
    if ((resume ?? false) && mounted) await TripActions.resume(context);
  }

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
            TripSheet(
              onEnd: () => unawaited(TripActions.confirmEnd(context)),
              onReport: () => unawaited(TripActions.reportIncident(context)),
            ),
          ],
        ),
      ),
    );
  }
}
