import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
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
          spacing: 12,
          children: [
            if (icon != null) AppIcon(icon!, size: 48, color: colors.primary),
            Text(context.lang.comingSoon, style: TextStyle(color: colors.text)),
          ],
        ),
      ),
    );
  }
}
