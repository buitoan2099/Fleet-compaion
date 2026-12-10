import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:flutter/material.dart';

/// Nền chung cho RadioCard, AlertTile, TripTile: leading · title + subtitle · trailing.
class ListItemCard extends StatelessWidget {
  const ListItemCard({
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.highlighted = false,
    this.dimmed = false,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.subtitleMaxLines,
    super.key,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  /// Viền `primary` (vd mục đang chọn).
  final bool highlighted;

  /// Mờ 0.6 (đã đọc / không khả dụng).
  final bool dimmed;

  /// `start` khi subtitle nhiều dòng (Alert), `center` khi 1–2 dòng.
  final CrossAxisAlignment crossAxisAlignment;

  /// Có → cắt bớt bằng `…` (AlertTile: 2 dòng).
  final int? subtitleMaxLines;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = context.textTheme;
    return Opacity(
      opacity: dimmed ? 0.6 : 1,
      child: Material(
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.all(Radius.circular(AppRadius.md)),
          side: BorderSide(
            color: highlighted ? colors.primary : colors.outline,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: crossAxisAlignment,
              spacing: AppSpacing.md,
              children: [
                ?leading,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 3,
                    children: [
                      Text(title, style: text.titleMedium),
                      if (subtitle case final subtitle?)
                        Text(
                          subtitle,
                          maxLines: subtitleMaxLines,
                          overflow: subtitleMaxLines == null
                              ? null
                              : TextOverflow.ellipsis,
                          style: text.bodySmall?.copyWith(
                            color: colors.textMuted,
                          ),
                        ),
                    ],
                  ),
                ),
                ?trailing,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
