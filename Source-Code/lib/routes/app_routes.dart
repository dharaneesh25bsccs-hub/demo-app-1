import 'package:material_ui/material_ui.dart';

import '../screens/history_screen.dart';
import '../screens/home_shell.dart';
import '../screens/settings_screen.dart';
import '../screens/timer_screen.dart';

/// Centralized route names and route generation for MindfulMinutes.
abstract final class AppRoutes {
  static const String home = '/';
  static const String timer = '/timer';
  static const String history = '/history';
  static const String settings = '/settings';

  static Route<dynamic> onGenerateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case home:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const HomeShell(),
        );
      case timer:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const TimerScreen(),
        );
      case history:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const HistoryScreen(),
        );
      case settings:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const SettingsScreen(),
        );
      default:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const HomeShell(),
        );
    }
  }
}
