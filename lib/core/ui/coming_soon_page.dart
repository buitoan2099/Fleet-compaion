import 'package:fleet_companion/core/extensions/lang_extension.dart';
import 'package:fleet_companion/core/extensions/ui_extensions.dart';
import 'package:fleet_companion/core/theme/app_theme.dart';
import 'package:fleet_companion/core/ui/base/app_icon.dart';
import 'package:flutter/material.dart';

class ComingSoonPage extends StatelessWidget {
  const ComingSoonPage({required this.title, this.icon, super.key});

  final String? icon;
  final String title;
  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Visibility(
              visible: icon != null,
              child: AppIcon(
                icon ?? '',
                size: 48,
                color: colors.primary,
              ).marginOnly(bottom: 12),
            ),

            Text(context.lang.comingSoon, style: TextStyle(color: colors.text)),
          ],
        ),
      ),
    );
  }
}
