import 'package:fleet_companion/app/di/injection.dart';
import 'package:fleet_companion/features/alerts/presentation/pages/alerts_page.dart';
import 'package:fleet_companion/features/connection/presentation/bloc/connection_cubit.dart';
import 'package:fleet_companion/features/connection/presentation/pages/connection_page.dart';
import 'package:fleet_companion/features/dashboard/presentation/bloc/dashboard_cubit.dart';
import 'package:fleet_companion/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:fleet_companion/features/history/presentation/pages/history_page.dart';
import 'package:fleet_companion/features/login/presentation/bloc/login_cubit.dart';
import 'package:fleet_companion/features/login/presentation/pages/login_page.dart';
import 'package:fleet_companion/features/settings/presentation/bloc/security_cubit.dart';
import 'package:fleet_companion/features/settings/presentation/pages/settings_page.dart';
import 'package:fleet_companion/features/trip/presentation/pages/trip_page.dart';
import 'package:fleet_companion/modules/auth/auth.dart';
import 'package:fleet_companion/shared/navigation/route_paths.dart';
import 'package:fleet_companion/shared/ui/adaptive_scaffold.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// [auth] quyết định vào app hay về màn đăng nhập; [refresh] báo router chạy
/// lại `redirect` khi phiên đổi (đăng nhập, đăng xuất, phiên hết hạn).
GoRouter createRouter(AuthRepository auth, Listenable refresh) => GoRouter(
  initialLocation: RoutePaths.dashboard,
  refreshListenable: refresh,
  redirect: (context, state) {
    final atLogin = state.matchedLocation == RoutePaths.login;
    if (auth.session is! AuthSignedIn) return atLogin ? null : RoutePaths.login;
    return atLogin ? RoutePaths.dashboard : null;
  },
  routes: [
    GoRoute(
      path: RoutePaths.login,
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<LoginCubit>(),
        child: const LoginPage(),
      ),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => AdaptiveScaffold(shell: shell),
      branches: [
        // Cubit tạo ở lớp app (biết DI); feature chỉ đọc qua context.
        // indexedStack giữ nhánh sống → Cubit và kết nối xe không mất khi đổi tab.
        _branch(
          RoutePaths.dashboard,
          BlocProvider(
            create: (_) => getIt<DashboardCubit>(),
            child: const DashboardPage(),
          ),
        ),
        _branch(RoutePaths.trip, const TripPage()),
        _branch(RoutePaths.alerts, const AlertsPage()),
        _branch(RoutePaths.history, const HistoryPage()),
        _branch(
          RoutePaths.settings,
          BlocProvider(
            create: (_) => getIt<SecurityCubit>(),
            child: const SettingsPage(),
          ),
        ),
      ],
    ),
    // Ngoài khung tab: màn tác vụ (làm xong rồi quay về), nằm trên navigator
    // gốc → push che cả thanh điều hướng.
    GoRoute(
      path: RoutePaths.connection,
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<ConnectionCubit>(),
        child: const ConnectionPage(),
      ),
    ),
  ],
);

StatefulShellBranch _branch(String path, Widget page) => StatefulShellBranch(
  routes: [GoRoute(path: path, builder: (context, state) => page)],
);
