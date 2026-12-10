import 'dart:async';

import 'package:fleet_companion/app/config/app_config.dart';
import 'package:fleet_companion/app/di/injection.dart';
import 'package:fleet_companion/features/alerts/pages/alerts_page.dart';
import 'package:fleet_companion/features/connection/bloc/connection_cubit.dart';
import 'package:fleet_companion/features/connection/pages/connection_page.dart';
import 'package:fleet_companion/features/dashboard/bloc/dashboard_cubit.dart';
import 'package:fleet_companion/features/dashboard/pages/dashboard_page.dart';
import 'package:fleet_companion/features/history/pages/history_page.dart';
import 'package:fleet_companion/features/incident/bloc/incident_report_cubit.dart';
import 'package:fleet_companion/features/incident/bloc/upload_indicator_cubit.dart';
import 'package:fleet_companion/features/incident/pages/incident_report_page.dart';
import 'package:fleet_companion/features/incident/widgets/upload_indicator.dart';
import 'package:fleet_companion/features/login/bloc/login_cubit.dart';
import 'package:fleet_companion/features/login/pages/login_page.dart';
import 'package:fleet_companion/features/onboarding/bloc/location_permission_cubit.dart';
import 'package:fleet_companion/features/onboarding/pages/location_permission_page.dart';
import 'package:fleet_companion/features/settings/bloc/settings_cubit.dart';
import 'package:fleet_companion/features/settings/bloc/sync_status_cubit.dart';
import 'package:fleet_companion/features/settings/pages/settings_page.dart';
import 'package:fleet_companion/features/splash/bloc/splash_cubit.dart';
import 'package:fleet_companion/features/splash/pages/splash_page.dart';
import 'package:fleet_companion/features/trip/bloc/trip_cubit.dart';
import 'package:fleet_companion/features/trip/pages/trip_page.dart';
import 'package:fleet_companion/features/trip/pages/trip_recording_page.dart';
import 'package:fleet_companion/modules/auth/auth.dart';
import 'package:fleet_companion/shared/navigation/route_paths.dart';
import 'package:fleet_companion/shared/ui/adaptive_scaffold.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// [auth] quyết định vào app hay về màn đăng nhập; [refresh] báo router chạy
/// lại `redirect` khi phiên đổi (đăng nhập, đăng xuất, phiên hết hạn).
GoRouter createRouter(AuthRepository auth, Listenable refresh) => GoRouter(
  initialLocation: RoutePaths.splash,
  refreshListenable: refresh,
  redirect: (context, state) {
    // Splash tự đi tiếp khi đọc xong phiên; trong lúc đó không chuyển hướng.
    if (state.matchedLocation == RoutePaths.splash) return null;
    final atLogin = state.matchedLocation == RoutePaths.login;
    if (auth.session is! AuthSignedIn) return atLogin ? null : RoutePaths.login;
    return atLogin ? RoutePaths.dashboard : null;
  },
  routes: [
    GoRoute(
      path: RoutePaths.splash,
      builder: (context, state) => BlocProvider(
        create: (_) {
          final cubit = getIt<SplashCubit>();
          unawaited(cubit.start());
          return cubit;
        },
        child: const SplashPage(),
      ),
    ),
    GoRoute(
      path: RoutePaths.login,
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<LoginCubit>(),
        child: const LoginPage(),
      ),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => AdaptiveScaffold(
        shell: shell,
        // Nút nổi đang tải bằng chứng – trên mọi tab, không ở màn toàn màn.
        overlay: BlocProvider(
          create: (_) => getIt<UploadIndicatorCubit>(),
          child: const UploadIndicator(),
        ),
      ),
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
        _branch(
          RoutePaths.trip,
          BlocProvider(
            create: (_) => getIt<TripCubit>(),
            child: const TripPage(),
          ),
        ),
        _branch(RoutePaths.alerts, const AlertsPage()),
        _branch(RoutePaths.history, const HistoryPage()),
        _branch(
          RoutePaths.settings,
          MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => getIt<SettingsCubit>()),
              BlocProvider(create: (_) => getIt<SyncStatusCubit>()),
            ],
            // Ghép ở app/ → feature không phụ thuộc plugin / AppConfig.
            child: SettingsPage(version: _versionLabel()),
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
    GoRoute(
      path: RoutePaths.locationPermission,
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<LocationPermissionCubit>(),
        child: const LocationPermissionPage(),
      ),
    ),
    // Màn 12: tạo sự cố mới (từ màn đang ghi) – khai báo trước `/incident/:id`.
    GoRoute(
      path: RoutePaths.incidentNew,
      builder: (context, state) {
        final q = state.uri.queryParameters;
        return BlocProvider(
          create: (_) {
            final cubit = getIt<IncidentReportCubit>();
            unawaited(
              cubit.create(
                tripId: q['tripId'],
                lat: double.tryParse(q['lat'] ?? ''),
                lng: double.tryParse(q['lng'] ?? ''),
              ),
            );
            return cubit;
          },
          child: const IncidentReportPage(),
        );
      },
    ),
    GoRoute(
      path: RoutePaths.incidentPattern,
      builder: (context, state) => BlocProvider(
        create: (_) =>
            getIt<IncidentReportCubit>()..open(state.pathParameters['id']!),
        child: const IncidentReportPage(),
      ),
    ),
    // Cubit riêng của màn (trạng thái chuyến nằm ở TripRepository, dùng chung).
    GoRoute(
      path: RoutePaths.tripRecording,
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<TripCubit>(),
        child: const TripRecordingPage(),
      ),
    ),
  ],
);

StatefulShellBranch _branch(String path, Widget page) => StatefulShellBranch(
  routes: [GoRoute(path: path, builder: (context, state) => page)],
);

/// "1.0.0 (dev)" – phiên bản từ pubspec + flavor.
String _versionLabel() =>
    '${getIt<PackageInfo>().version} (${getIt<AppConfig>().flavor.name})';
