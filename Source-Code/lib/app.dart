import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/app_constants.dart';
import 'providers/auth_provider.dart';
import 'providers/reminder_provider.dart';
import 'providers/session_provider.dart';
import 'providers/theme_provider.dart';
import 'routes/app_routes.dart';
import 'services/storage_service.dart';
import 'theme/app_theme.dart';

/// Root widget configuring providers, themes, and navigation routes.
class MindfulMinutesApp extends StatelessWidget {
  const MindfulMinutesApp({
    super.key,
    required this.storageService,
  });

  final StorageService storageService;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<StorageService>.value(value: storageService),
        ChangeNotifierProvider<ThemeProvider>(
          create: (_) => ThemeProvider(storageService),
        ),
        ChangeNotifierProvider<SessionProvider>(
          create: (_) => SessionProvider(storageService),
        ),
        ChangeNotifierProvider<ReminderProvider>(
          create: (_) => ReminderProvider(storageService),
        ),
        ChangeNotifierProvider<AuthProvider>(
          create: (_) => AuthProvider(storageService),
        ),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: themeProvider.themeMode,
            initialRoute: AppRoutes.splash,
            onGenerateRoute: AppRoutes.onGenerateRoute,
          );
        },
      ),
    );
  }
}
