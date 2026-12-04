import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/theme/tone.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:flutter/material.dart';

/// Ô icon 40 × 40 bo 12, nền tone 18%, icon 20 màu tone.
class ToneAvatar extends StatelessWidget {
  const ToneAvatar({required this.icon, this.tone = Tone.neutral, super.key});

  /// Đường dẫn trong `AppIcons`.
  final String icon;
  final Tone tone;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: tone.background(context),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: AppIcon(icon, size: 20, color: tone.foreground(context)),
    );
  }
}
