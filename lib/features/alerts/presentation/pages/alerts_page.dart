import 'package:fleet_companion/core/extensions/lang_extension.dart';
import 'package:fleet_companion/core/ui/base/app_assets.dart';
import 'package:fleet_companion/core/ui/coming_soon_page.dart';
import 'package:flutter/material.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ComingSoonPage(
      icon: AppIcons.bell,
      title: context.lang.navAlerts,
    );
  }
}
