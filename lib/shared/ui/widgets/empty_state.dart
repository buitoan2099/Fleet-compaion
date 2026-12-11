import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/ui/responsive/window_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Màn trống: hình minh hoạ 240 × 180 + tiêu đề + mô tả (rộng tối đa 280) + nút tuỳ chọn.
class EmptyState extends StatelessWidget {
  const EmptyState({
    required this.illustration,
    required this.title,
    this.description,
    this.action,
    super.key,
  });

  /// Đường dẫn trong `AppIllustrations`.
  final String illustration;
  final String title;
  final String? description;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = context.textTheme;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: ContentWidth.message),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                illustration,
                width: 240,
                height: 180,
                excludeFromSemantics: true,
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(title, style: text.titleMedium, textAlign: TextAlign.center),
              if (description case final description?) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: text.bodySmall?.copyWith(color: colors.textMuted),
                ),
              ],
              if (action case final action?) ...[
                const SizedBox(height: AppSpacing.xl),
                action,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
