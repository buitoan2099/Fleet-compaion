import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/coming_soon_page.dart';
import 'package:flutter/material.dart';

class TripPage extends StatelessWidget {
  const TripPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ComingSoonPage(icon: AppIcons.route, title: context.lang.navTrips);
  }
}
