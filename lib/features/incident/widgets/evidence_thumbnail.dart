import 'dart:io';

import 'package:fleet_companion/modules/evidence/evidence.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:flutter/material.dart';

/// Ảnh thu nhỏ vuông [size], bo 12. Video (chưa có thư viện tạo khung hình)
/// và ảnh không đọc được → ô `surfaceHigh` + icon.
class EvidenceThumbnail extends StatelessWidget {
  const EvidenceThumbnail({required this.evidence, this.size = 52, super.key});

  final Evidence evidence;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final path = evidence.localPath;
    final placeholder = ColoredBox(
      color: colors.surfaceHigh,
      child: Center(
        child: AppIcon(
          evidence.kind == EvidenceKind.video
              ? AppIcons.video
              : AppIcons.camera,
          size: 22,
          color: colors.textMuted,
        ),
      ),
    );
    final dpr = MediaQuery.devicePixelRatioOf(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox.square(
        dimension: size,
        child: evidence.kind == EvidenceKind.photo && path != null
            ? Image.file(
                File(path),
                fit: BoxFit.cover,
                // Giải mã đúng cỡ hiển thị – ảnh 12 MP không nằm nguyên trong RAM.
                cacheWidth: (size * dpr).round(),
                errorBuilder: (_, _, _) => placeholder,
              )
            : placeholder,
      ),
    );
  }
}
