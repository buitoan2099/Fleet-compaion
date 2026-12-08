import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:flutter/material.dart';

/// Một dòng cài đặt: cao tối thiểu 44, padding dọc 11,
/// `label · Spacer · value ›`.
///
/// - [onTap] có → cả dòng bấm được và có dấu `›`.
/// - [trailing] (vd `Switch`) thay cho [value] + `›`.
/// - [destructive] → chữ / icon màu `error` (Đăng xuất).
class SettingsRow extends StatelessWidget {
  const SettingsRow({
    required this.label,
    this.value,
    this.icon,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.destructive = false,
    super.key,
  });

  final String label;
  final String? value;
  final String? icon;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = context.textTheme;
    final fg = destructive ? colors.error : colors.text;
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 44),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 11),
          child: Row(
            spacing: AppSpacing.md,
            children: [
              if (icon case final icon?) AppIcon(icon, size: 20, color: fg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    Text(label, style: text.bodyMedium?.copyWith(color: fg)),
                    if (subtitle case final subtitle?)
                      Text(subtitle, style: text.bodySmall),
                  ],
                ),
              ),
              ?trailing,
              if (trailing == null && value != null)
                Text(
                  value!,
                  style: text.bodyMedium?.copyWith(color: colors.textMuted),
                ),
              if (trailing == null && onTap != null)
                AppIcon(
                  AppIcons.chevronRight,
                  size: 16,
                  color: colors.textMuted,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
