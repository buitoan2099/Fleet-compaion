import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Icon SVG tự lấy màu và cỡ từ [IconTheme] giống widget [Icon],
/// nên đổi light/dark không cần sửa gì.
///
/// ```dart
/// AppIcon(AppIcons.gauge)
/// AppIcon(AppIcons.harshBrake, color: Theme.of(context).colorScheme.error)
/// ```
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.asset, {
    super.key,
    this.size,
    this.color,
    this.semanticLabel,
  });

  final String asset;
  final double? size;
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    final s = size ?? iconTheme.size ?? 24;
    return SvgPicture.asset(
      asset,
      width: s,
      height: s,
      semanticsLabel: semanticLabel,
      excludeFromSemantics: semanticLabel == null,
      colorFilter: ColorFilter.mode(
        color ?? iconTheme.color ?? Theme.of(context).colorScheme.onSurface,
        BlendMode.srcIn,
      ),
    );
  }
}
