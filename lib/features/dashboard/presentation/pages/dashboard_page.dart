import 'package:fleet_companion/core/extensions/lang_extension.dart';
import 'package:fleet_companion/core/ui/base/app_assets.dart';
import 'package:fleet_companion/core/ui/coming_soon_page.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ComingSoonPage(
      icon: AppIcons.gauge,
      title: context.lang.navDashboard,
    );
  }
}
