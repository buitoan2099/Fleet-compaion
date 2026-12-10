import 'dart:async';

import 'package:fleet_companion/features/history/bloc/history_bloc.dart';
import 'package:fleet_companion/features/history/widgets/trip_tile.dart';
import 'package:fleet_companion/features/history/widgets/week_card.dart';
import 'package:fleet_companion/shared/error/failure_message.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/navigation/route_paths.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/widgets/empty_state.dart';
import 'package:fleet_companion/shared/ui/widgets/icon_square_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Màn 07 · Lịch sử. [HistoryBloc] cấp ở router.
///
/// Đọc lại dữ liệu mỗi khi màn **hiện lên**: lần đầu, chọn lại tab, quay về
/// từ màn chi tiết. Cả hai trường hợp sau Flutter đều báo qua [TickerMode]:
/// khung tab tắt ticker của tab ẩn; Navigator tắt ticker của màn bị che kín.
class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  /// Còn dưới khoảng này tới cuối danh sách → tải thêm trang.
  static const _loadMoreExtent = 400.0;

  var _visible = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Tab ẩn (`StatefulShellRoute.indexedStack`) / màn bị che (Overlay) nằm
    // trong `TickerMode(enabled: false)` → bật lại = màn vừa hiện lại.
    final visible = TickerMode.valuesOf(context).enabled;
    if (visible && !_visible) _refresh();
    _visible = visible;
  }

  void _refresh() => context.read<HistoryBloc>().add(const HistoryRefreshed());

  Future<void> _syncAndReload(BuildContext context) async {
    final bloc = context.read<HistoryBloc>()..add(const HistorySyncRequested());
    // RefreshIndicator cần Future: chờ lượt đồng bộ xong.
    await bloc.stream.firstWhere((s) => !s.syncing, orElse: () => bloc.state);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<HistoryBloc, HistoryState>(
          builder: (context, state) => RefreshIndicator(
            onRefresh: () => _syncAndReload(context),
            child: NotificationListener<ScrollNotification>(
              onNotification: (n) {
                if (n.metrics.extentAfter < _loadMoreExtent) {
                  // Gọi nhiều lần không sao: Bloc bỏ lần thừa (droppable).
                  context.read<HistoryBloc>().add(const HistoryMoreRequested());
                }
                return false;
              },
              child: CustomScrollView(
                // Danh sách ngắn vẫn kéo xuống làm mới được.
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.screenH,
                      AppSpacing.lg,
                      AppSpacing.screenH,
                      0,
                    ),
                    sliver: SliverList.list(
                      children: [
                        _Header(syncing: state.syncing),
                        const SizedBox(height: AppSpacing.lg),
                        if (state.week case final week?
                            when state.trips.isNotEmpty) ...[
                          WeekCard(week: week),
                          const SizedBox(height: AppSpacing.lg),
                        ],
                      ],
                    ),
                  ),
                  ..._body(context, state),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _body(BuildContext context, HistoryState state) {
    const padding = EdgeInsets.fromLTRB(
      AppSpacing.screenH,
      0,
      AppSpacing.screenH,
      AppSpacing.xxl,
    );
    if (state.loading) {
      return [
        SliverPadding(
          padding: padding,
          sliver: SliverList.separated(
            itemCount: 3,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (_, _) => const _SkeletonTile(),
          ),
        ),
      ];
    }
    if (state.trips.isEmpty && state.failure != null) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Padding(
              padding: padding,
              child: Text(
                state.failure!.message(context),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ];
    }
    if (state.trips.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: padding,
            child: EmptyState(
              illustration: AppIllustrations.emptyTrips,
              title: context.lang.historyEmpty,
              description: context.lang.historyEmptyHint,
              action: FilledButton(
                onPressed: () => context.go(RoutePaths.trip),
                child: Text(context.lang.startTrip),
              ),
            ),
          ),
        ),
      ];
    }
    return [
      SliverPadding(
        padding: padding,
        sliver: SliverList.separated(
          itemCount: state.trips.length + (state.loadingMore ? 1 : 0),
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (context, i) {
            if (i == state.trips.length) {
              return const Padding(
                padding: EdgeInsets.all(AppSpacing.lg),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            final trip = state.trips[i];
            return TripTile(
              key: ValueKey(trip.id),
              trip: trip,
              onTap: () =>
                  unawaited(context.push(RoutePaths.historyTrip(trip.id))),
            );
          },
        ),
      ),
    ];
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.syncing});

  final bool syncing;

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    return Row(
      children: [
        Expanded(
          child: Text(lang.navHistory, style: context.textTheme.headlineSmall),
        ),
        IconSquareButton(
          icon: AppIcons.sync,
          tooltip: lang.syncNow,
          onPressed: syncing
              ? null
              : () => context.read<HistoryBloc>().add(
                  const HistorySyncRequested(),
                ),
        ),
      ],
    );
  }
}

/// Chỗ giữ của TripTile khi đang đọc trang đầu.
class _SkeletonTile extends StatelessWidget {
  const _SkeletonTile();

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: context.appColors.surfaceHigh,
      borderRadius: BorderRadius.circular(AppRadius.md),
    ),
    child: const SizedBox(height: 64, width: double.infinity),
  );
}
