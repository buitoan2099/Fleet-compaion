import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/alerts/bloc/alerts_cubit.dart';
import 'package:fleet_companion/features/alerts/widgets/alert_tile.dart';
import 'package:fleet_companion/modules/alert/alert.dart';
import 'package:fleet_companion/shared/error/failure_message.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/navigation/route_paths.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/theme/tone.dart';
import 'package:fleet_companion/shared/ui/app_format.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:fleet_companion/shared/ui/widgets/app_segmented.dart';
import 'package:fleet_companion/shared/ui/widgets/app_toast.dart';
import 'package:fleet_companion/shared/ui/widgets/empty_state.dart';
import 'package:fleet_companion/shared/ui/widgets/section_title.dart';
import 'package:fleet_companion/shared/ui/widgets/status_chip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Màn 06 · Cảnh báo. [AlertsCubit] cấp ở router.
class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  /// Thứ tự mục của AppSegmented.
  static const _filters = <AlertCategory?>[
    null,
    AlertCategory.driving,
    AlertCategory.zone,
    AlertCategory.vehicle,
  ];

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<AlertsCubit, AlertsState>(
          builder: (context, state) => CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenH,
                  AppSpacing.lg,
                  AppSpacing.screenH,
                  AppSpacing.lg,
                ),
                sliver: SliverList.list(
                  children: [
                    _Header(enabled: state.hasUnread),
                    const SizedBox(height: AppSpacing.lg),
                    AppSegmented(
                      items: [
                        lang.alertsFilterAll,
                        lang.alertsFilterDriving,
                        lang.alertsFilterZones,
                        lang.alertsFilterVehicle,
                      ],
                      selectedIndex: _filters.indexOf(state.filter),
                      onChanged: (i) =>
                          context.read<AlertsCubit>().setFilter(_filters[i]),
                    ),
                  ],
                ),
              ),
              ..._body(context, state),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _body(BuildContext context, AlertsState state) {
    const padding = EdgeInsets.fromLTRB(
      AppSpacing.screenH,
      0,
      AppSpacing.screenH,
      AppSpacing.xxl,
    );
    final lang = context.lang;
    if (state.loading) {
      return const [SliverPadding(padding: padding, sliver: _SkeletonList())];
    }
    final Widget? message = switch (state) {
      AlertsState(:final failure?, alerts: []) => Text(
        failure.message(context),
        textAlign: TextAlign.center,
      ),
      AlertsState(alerts: []) => EmptyState(
        illustration: AppIllustrations.noAlerts,
        title: lang.alertsEmpty,
        description: lang.alertsEmptyHint,
      ),
      _ when state.visible.isEmpty => Text(
        lang.alertsFilterEmpty,
        textAlign: TextAlign.center,
        style: context.textTheme.bodyMedium?.copyWith(
          color: context.appColors.textMuted,
        ),
      ),
      _ => null,
    };
    if (message != null) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: padding,
            child: Center(child: message),
          ),
        ),
      ];
    }
    return [
      SliverPadding(
        padding: padding,
        sliver: SliverList.list(children: _grouped(context, state.visible)),
      ),
    ];
  }

  /// Tiêu đề ngày (Hôm nay / Hôm qua / dd/MM) trước nhóm đầu của mỗi ngày.
  List<Widget> _grouped(BuildContext context, List<Alert> alerts) {
    final f = AppFormat.of(context);
    final children = <Widget>[];
    String? day;
    for (final alert in alerts) {
      final d = f.day(alert.occurredAt);
      if (d != day) {
        if (day != null) children.add(const SizedBox(height: AppSpacing.lg));
        children
          ..add(SectionTitle(d))
          ..add(const SizedBox(height: AppSpacing.sm));
        day = d;
      } else {
        children.add(const SizedBox(height: 10));
      }
      children.add(_SwipeToRead(alert: alert));
    }
    return children;
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.enabled});

  /// Còn cảnh báo chưa đọc.
  final bool enabled;

  Future<void> _markAllRead(BuildContext context) async {
    final result = await context.read<AlertsCubit>().markAllRead();
    if (result case Err(:final failure) when context.mounted) {
      AppToast.show(context, title: failure.message(context), tone: Tone.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    return Row(
      children: [
        Expanded(
          child: Text(lang.navAlerts, style: context.textTheme.headlineSmall),
        ),
        Semantics(
          button: true,
          enabled: enabled,
          child: InkWell(
            customBorder: const StadiumBorder(),
            onTap: enabled ? () => unawaited(_markAllRead(context)) : null,
            // Vùng chạm tối thiểu 44 (chip thấp hơn).
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 44),
              child: Center(
                widthFactor: 1,
                child: Opacity(
                  opacity: enabled ? 1 : 0.5,
                  child: StatusChip(
                    label: lang.alertsMarkAllRead,
                    icon: AppIcons.check,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Vuốt trái tile chưa đọc → đánh dấu đã đọc. Tile ở lại danh sách (mờ đi)
/// nên `confirmDismiss` trả `false`.
class _SwipeToRead extends StatelessWidget {
  const _SwipeToRead({required this.alert});

  final Alert alert;

  @override
  Widget build(BuildContext context) {
    final tile = AlertTile(
      alert: alert,
      onTap: () => unawaited(context.push(RoutePaths.alert(alert.id))),
    );
    if (alert.read) return tile;
    final colors = context.appColors;
    return Dismissible(
      key: ValueKey('swipe-${alert.id}'),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async {
        await context.read<AlertsCubit>().markRead(alert.id);
        return false;
      },
      background: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surfaceHigh,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: const EdgeInsets.only(right: AppSpacing.xl),
            child: AppIcon(
              AppIcons.check,
              color: colors.success,
              semanticLabel: context.lang.alertSwipeRead,
            ),
          ),
        ),
      ),
      child: tile,
    );
  }
}

/// Chỗ giữ của AlertTile khi đang đọc lần đầu.
class _SkeletonList extends StatelessWidget {
  const _SkeletonList();

  @override
  Widget build(BuildContext context) => SliverList.separated(
    itemCount: 3,
    separatorBuilder: (_, _) => const SizedBox(height: 10),
    itemBuilder: (context, _) => DecoratedBox(
      decoration: BoxDecoration(
        color: context.appColors.surfaceHigh,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: const SizedBox(height: 72, width: double.infinity),
    ),
  );
}
