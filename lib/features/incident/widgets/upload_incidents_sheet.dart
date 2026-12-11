import 'package:fleet_companion/features/incident/bloc/upload_indicator_cubit.dart';
import 'package:fleet_companion/features/incident/widgets/incident_header.dart';
import 'package:fleet_companion/modules/evidence/evidence.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:fleet_companion/shared/ui/widgets/app_bottom_sheet.dart';
import 'package:fleet_companion/shared/ui/widgets/list_item_card.dart';
import 'package:fleet_companion/shared/ui/widgets/tone_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

/// Bấm nút tròn nổi khi có ≥ 2 sự cố đang tải, hoặc khi đã tải xong: liệt kê
/// từng sự cố + tiến độ (cập nhật trực tiếp), chọn → trả id để mở màn Ghi
/// nhận sự cố. Đã xong → thêm nút "Ẩn" (ẩn nút nổi, sheet tự đóng).
class UploadIncidentsSheet extends StatelessWidget {
  const UploadIncidentsSheet({super.key});

  /// `null` = đóng sheet không chọn.
  static Future<String?> show(BuildContext context) {
    final cubit = context.read<UploadIndicatorCubit>();
    return AppBottomSheet.show<String>(
      context,
      builder: (_) =>
          BlocProvider.value(value: cubit, child: const UploadIncidentsSheet()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    return BlocConsumer<UploadIndicatorCubit, UploadIndicatorState>(
      // Nút ẩn trong lúc sheet mở → không còn gì để chọn.
      listenWhen: (_, next) => next is UploadIndicatorHidden,
      listener: (context, _) => Navigator.of(context).pop(),
      builder: (context, state) {
        final (done, incidents) = switch (state) {
          UploadIndicatorActive(:final incidents) => (false, incidents),
          UploadIndicatorDone(:final incidents) => (true, incidents),
          UploadIndicatorHidden() => (false, const <IncidentUpload>[]),
        };
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: [
            Text(
              done ? lang.uploadSheetDoneTitle : lang.uploadSheetTitle,
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            for (final i in incidents)
              _IncidentRow(key: ValueKey(i.incidentId), upload: i, done: done),
            if (done)
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                onPressed: context.read<UploadIndicatorCubit>().hide,
                child: Text(lang.uploadSheetHide),
              ),
          ],
        );
      },
    );
  }
}

class _IncidentRow extends StatelessWidget {
  const _IncidentRow({required this.upload, required this.done, super.key});

  final IncidentUpload upload;
  final bool done;

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final colors = context.appColors;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final look = IncidentHeader.lookOf(lang, upload.type);
    final time = DateFormat.Hm(locale).format(upload.occurredAt.toLocal());
    final finished =
        done || (upload.activeCount == 0 && upload.errorCount == 0);
    final status = finished
        ? lang.uploadSheetIncidentDone
        : upload.activeCount > 0
        ? lang.uploadSheetIncidentActive(
            upload.activeCount,
            (upload.progress * 100).floor(),
          )
        : lang.uploadIndicatorErrors(upload.errorCount);
    return ListItemCard(
      leading: ToneAvatar(icon: look.icon, tone: look.tone),
      title: '${look.label} · $time',
      subtitle: status,
      trailing: AppIcon(
        AppIcons.chevronRight,
        size: 20,
        color: colors.textMuted,
      ),
      onTap: () => Navigator.of(context).pop(upload.incidentId),
    );
  }
}
