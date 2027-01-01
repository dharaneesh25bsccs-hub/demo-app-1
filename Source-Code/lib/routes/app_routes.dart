import 'package:material_ui/material_ui.dart';

import '../screens/forgot_password_screen.dart';
import '../screens/history_screen.dart';
import '../screens/home_shell.dart';
import '../screens/login_screen.dart';
import '../screens/progress_screen.dart';
import '../screens/register_screen.dart';
import '../screens/reminders_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/splash_screen.dart';
import '../screens/timer_screen.dart';

/// Centralized route names and route generation for MindfulMinutes.
abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String home = '/';
  static const String progress = '/progress';
  static const String reminders = '/reminders';
  static const String settings = '/settings';
  static const String timer = '/timer';
  static const String history = '/history';

  static Route<dynamic> onGenerateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case splash:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const SplashScreen(),
        );
      case login:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const LoginScreen(),
        );
      case register:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const RegisterScreen(),
        );
      case forgotPassword:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const ForgotPasswordScreen(),
        );
      case home:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const HomeShell(),
        );
      case progress:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const ProgressScreen(),
        );
      case reminders:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const RemindersScreen(),
        );
      case settings:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const SettingsScreen(),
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
      default:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const HomeShell(),
        );
    }
  }
}
