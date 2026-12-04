import 'package:fleet_companion/app/router/app_routes.dart';
import 'package:fleet_companion/core/ui/adaptive_scaffold.dart';
import 'package:fleet_companion/features/alerts/presentation/pages/alerts_page.dart';
import 'package:fleet_companion/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:fleet_companion/features/history/presentation/pages/history_page.dart';
import 'package:fleet_companion/features/settings/presentation/pages/settings_page.dart';
import 'package:fleet_companion/features/trip/presentation/pages/trip_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

GoRouter createRouter() => GoRouter(
  initialLocation: AppRoutes.dashboard,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => AdaptiveScaffold(shell: shell),
      branches: [
        _branch(AppRoutes.dashboard, const DashboardPage()),
        _branch(AppRoutes.trip, const TripPage()),
        _branch(AppRoutes.alerts, const AlertsPage()),
        _branch(AppRoutes.history, const HistoryPage()),
        _branch(AppRoutes.settings, const SettingsPage()),
      ],
    ),
  ],
);

StatefulShellBranch _branch(String path, Widget page) => StatefulShellBranch(
  routes: [GoRoute(path: path, builder: (context, state) => page)],
);
