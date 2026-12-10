import 'package:fleet_companion/app/di/injection.dart';
import 'package:fleet_companion/app/router/app_router.dart';
import 'package:fleet_companion/app/router/stream_listenable.dart';
import 'package:fleet_companion/app/router/trip_notification_opener.dart';
import 'package:fleet_companion/l10n/gen/app_localizations.dart';
import 'package:fleet_companion/modules/auth/auth.dart';
import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/loading/bloc/loading_cubit.dart';
import 'package:fleet_companion/shared/loading/loading_controller.dart';
import 'package:fleet_companion/shared/loading/loading_overlay.dart';
import 'package:fleet_companion/shared/preferences/bloc/app_cubit.dart';
import 'package:fleet_companion/shared/preferences/bloc/app_state.dart';
import 'package:fleet_companion/shared/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<StatefulWidget> createState() => _AppWidgetState();
}

class _AppWidgetState extends State<App> {
  final AuthRepository _auth = getIt<AuthRepository>();
  late final _refresh = StreamListenable(_auth.watchSession());
  late final GoRouter _router = createRouter(_auth, _refresh);
  late final _tripOpener = TripNotificationOpener(
    _router,
    getIt<TripRepository>(),
  );

  @override
  void initState() {
    super.initState();
    _tripOpener.start();
  }

  @override
  void dispose() {
    _tripOpener.dispose();
    _router.dispose();
    _refresh.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: getIt<AppCubit>()),
        // Loading toàn app: LoadingOverlay nghe cubit, màn gọi qua controller
        // (context.showLoading / withLoading).
        BlocProvider.value(value: getIt<LoadingCubit>()),
        RepositoryProvider.value(value: getIt<LoadingController>()),
      ],
      child: BlocBuilder<AppCubit, AppState>(
        builder: (context, state) => MaterialApp.router(
          debugShowCheckedModeBanner: false,
          onGenerateTitle: (context) => context.lang.appTitle,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: state.themeMode,
          locale: state.locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: _router,
          // Nằm trên Navigator → phủ cả dialog, sống qua mọi lần chuyển màn.
          builder: (context, child) => LoadingOverlay(child: child!),
        ),
      ),
    );
  }
}
