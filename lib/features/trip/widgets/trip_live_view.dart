import 'dart:async';

import 'package:fleet_companion/features/trip/bloc/trip_cubit.dart';
import 'package:fleet_companion/features/trip/widgets/elapsed_chip.dart';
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

/// Bản đồ chuyến đang ghi + tấm chỉ số / nút ở đáy. Dùng cho màn đang ghi
/// (toàn màn) và pane phải của Bảng điều khiển trên màn rộng.
class TripLiveView extends StatefulWidget {
  const TripLiveView({this.tileProvider, super.key});

  /// Chỉ test truyền (không tải ảnh nền qua mạng).
  final TileProvider? tileProvider;

  @override
  State<TripLiveView> createState() => _TripLiveViewState();
}

class _TripLiveViewState extends State<TripLiveView> {
  late final AppLifecycleListener _lifecycle;

  /// Giữ bản đồ (vị trí, đang theo xe) khi xoay máy đổi bố cục.
  final GlobalKey _mapKey = GlobalKey();

  /// Điện thoại nằm ngang: thấp hơn chừng này và ngang hơn dọc → bản đồ trái,
  /// cột chỉ số phải (tấm đáy sẽ che quá nửa bản đồ).
  static const _sideMaxHeight = 500.0;
  static const _sideWidth = 320.0;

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

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final map = KeyedSubtree(
      key: _mapKey,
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
    );

    return LayoutBuilder(
      builder: (context, box) {
        final side =
            box.maxWidth > box.maxHeight && box.maxHeight < _sideMaxHeight;
        final sheet = TripSheet(
          onEnd: () => unawaited(TripActions.confirmEnd(context)),
          onReport: () => unawaited(TripActions.reportIncident(context)),
          side: side,
        );
        return side
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: map),
                  SizedBox(width: _sideWidth, child: sheet),
                ],
              )
            : Column(
                children: [
                  Expanded(child: map),
                  sheet,
                ],
              );
      },
    );
  }
}
