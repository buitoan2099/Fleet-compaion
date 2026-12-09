import 'dart:async';

import 'package:fleet_companion/features/settings/bloc/sync_status_cubit.dart';
import 'package:fleet_companion/modules/sync/sync.dart';
import 'package:fleet_companion/shared/error/failure_message.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/theme/tone.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:fleet_companion/shared/ui/widgets/app_card.dart';
import 'package:fleet_companion/shared/ui/widgets/status_chip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Cài đặt › Đồng bộ dữ liệu: số mục chờ / bị từ chối, lỗi gần nhất, giờ tự
/// thử lại, nút "Đồng bộ ngay" (hoặc "Thử lại" khi có mục bị từ chối).
/// Đã đồng bộ hết → chỉ chip "Đã đồng bộ" + giờ lần cuối, ẩn nút.
class SyncCard extends StatelessWidget {
  const SyncCard({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final colors = context.appColors;
    final textTheme = Theme.of(context).textTheme;
    return BlocBuilder<SyncStatusCubit, SyncStatus>(
      builder: (context, status) {
        final cubit = context.read<SyncStatusCubit>();
        final hasFailed = status.failed > 0;
        final done = status.pending == 0 && !hasFailed;

        final (chipLabel, chipTone) = status.running
            ? (lang.syncRunning, Tone.primary)
            : hasFailed
            ? (lang.syncFailedItems(status.failed), Tone.error)
            : done
            ? (lang.syncPendingItems(0), Tone.success)
            : (lang.syncPendingItems(status.pending), Tone.warning);

        final details = [
          if (hasFailed) lang.syncFailedHint,
          if (!done && !hasFailed && status.lastFailure != null)
            status.lastFailure!.message(context),
          if (!done && status.nextAttemptAt != null)
            lang.syncNextRetryAt(_time(context, status.nextAttemptAt!)),
          if (done && status.lastSyncedAt != null)
            lang.syncLastSynced(_time(context, status.lastSyncedAt!)),
        ];

        return AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [
              Row(
                spacing: AppSpacing.sm,
                children: [
                  AppIcon(AppIcons.sync, size: 20, color: colors.primary),
                  Expanded(
                    child: Text(
                      lang.settingsDataSync,
                      style: textTheme.titleMedium,
                    ),
                  ),
                  StatusChip(label: chipLabel, tone: chipTone),
                ],
              ),
              if (details.isNotEmpty)
                Text(
                  details.join(' · '),
                  style: textTheme.bodySmall?.copyWith(
                    color: hasFailed ? colors.error : colors.textMuted,
                  ),
                ),
              if (!done)
                SizedBox(
                  height: 44,
                  child: OutlinedButton(
                    onPressed: status.running
                        ? null
                        : () => unawaited(
                            hasFailed ? cubit.retryFailed() : cubit.syncNow(),
                          ),
                    child: Text(hasFailed ? lang.commonRetry : lang.syncNow),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  static String _time(BuildContext context, DateTime t) =>
      MaterialLocalizations.of(context).formatTimeOfDay(
        TimeOfDay.fromDateTime(t.toLocal()),
        alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
      );
}
