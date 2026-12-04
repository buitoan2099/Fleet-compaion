import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:fleet_companion/shared/ui/widgets/list_item_card.dart';
import 'package:flutter/material.dart';

/// Một lựa chọn trong nhóm chọn-một (kịch bản lái, ngôn ngữ…). Cả thẻ là vùng bấm.
class RadioCard extends StatelessWidget {
  const RadioCard({
    required this.title,
    required this.selected,
    required this.onTap,
    this.subtitle,
    super.key,
  });

  final String title;
  final String? subtitle;
  final bool selected;

  /// `null` → không bấm được (vd đang kết nối).
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    // inMutuallyExclusiveGroup: trình đọc màn hình đọc như radio thật.
    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: ListItemCard(
        title: title,
        subtitle: subtitle,
        highlighted: selected,
        onTap: onTap,
        leading: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: selected ? colors.primary : colors.outline,
              width: selected ? 6 : 2,
            ),
          ),
        ),
        trailing: selected
            ? AppIcon(AppIcons.check, size: 20, color: colors.primary)
            : null,
      ),
    );
  }
}
