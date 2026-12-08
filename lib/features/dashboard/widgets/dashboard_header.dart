import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:flutter/material.dart';

/// Đầu Bảng ĐK: "Xin chào, [name]" (13, muted) + [title] (`headlineSmall`,
/// 1 dòng). [title] = "Xe · biển số" khi có xe, tên màn khi chưa kết nối.
///
/// Nút đồng bộ bên phải (theo design) chưa có – chờ hàng đợi đồng bộ.
class DashboardHeader extends StatelessWidget {
  const DashboardHeader({required this.title, this.name, super.key});

  final String title;

  /// `null` → không hiện dòng chào.
  final String? name;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = context.textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (name case final name?)
          Text(
            context.lang.dashboardGreeting(name),
            style: text.bodyMedium?.copyWith(
              fontSize: 13,
              color: colors.textMuted,
            ),
          ),
        Text(
          title,
          style: text.headlineSmall?.copyWith(color: colors.text),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
