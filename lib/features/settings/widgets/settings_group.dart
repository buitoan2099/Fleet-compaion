import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/ui/widgets/app_card.dart';
import 'package:fleet_companion/shared/ui/widgets/section_title.dart';
import 'package:flutter/material.dart';

/// Nhóm cài đặt: `SectionTitle` + `AppCard` (padding 4 dọc × 16 ngang), các
/// dòng cách nhau bằng đường kẻ 1 `outline`.
class SettingsGroup extends StatelessWidget {
  const SettingsGroup({required this.title, required this.rows, super.key});

  final String title;
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    final divider = Divider(height: 1, color: context.appColors.outline);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(title),
        AppCard(
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.xs,
            horizontal: AppSpacing.lg,
          ),
          child: Column(
            children: [
              for (final (i, row) in rows.indexed) ...[if (i > 0) divider, row],
            ],
          ),
        ),
      ],
    );
  }
}
