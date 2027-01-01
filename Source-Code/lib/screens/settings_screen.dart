import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/app_constants.dart';
import '../providers/auth_provider.dart';
import '../providers/session_provider.dart';
import '../providers/theme_provider.dart';
import '../routes/app_routes.dart';
import '../theme/app_spacing.dart';
import '../widgets/app_card.dart';
import '../widgets/section_header.dart';
import '../widgets/theme_mode_selector.dart';

/// User preferences screen for theme mode and session defaults.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeProvider = context.watch<ThemeProvider>();
    final sessionProvider = context.watch<SessionProvider>();
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          const SectionHeader(title: 'APPEARANCE'),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Theme Mode',
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Choose Light, Dark, or follow your device setting.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.md),
                ThemeModeSelector(
                  selectedMode: themeProvider.themeMode,
                  onChanged: themeProvider.setThemeMode,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          const SectionHeader(title: 'SESSION DEFAULTS'),
          AppCard(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.sm,
            ),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.timer_outlined),
              title: const Text('Default Duration'),
              subtitle: const Text('Used when opening the timer'),
              trailing: DropdownButton<int>(
                value: sessionProvider.preferences.defaultDurationMinutes,
                underline: const SizedBox.shrink(),
                borderRadius: AppSpacing.roundedMd,
                onChanged: (minutes) {
                  if (minutes != null) {
                    sessionProvider.updateDefaultDurationMinutes(minutes);
                  }
                },
                items: AppConstants.quickDurationPresets
                    .map(
                      (m) => DropdownMenuItem(
                        value: m,
                        child: Text('$m min'),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          AppCard(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.sm,
            ),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.flag_outlined),
              title: const Text('Daily Goal'),
              subtitle: const Text('Target mindfulness minutes per day'),
              trailing: DropdownButton<int>(
                value: sessionProvider.preferences.dailyGoalMinutes,
                underline: const SizedBox.shrink(),
                borderRadius: AppSpacing.roundedMd,
                onChanged: (minutes) {
                  if (minutes != null) {
                    sessionProvider.updateDailyGoalMinutes(minutes);
                  }
                },
                items: AppConstants.dailyGoalPresets
                    .map(
                      (m) => DropdownMenuItem(
                        value: m,
                        child: Text('$m min'),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          const SectionHeader(title: 'ACCOUNT'),
          AppCard(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.sm,
            ),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                authProvider.isLoggedIn
                    ? Icons.account_circle_rounded
                    : Icons.login_rounded,
              ),
              title: Text(
                authProvider.isLoggedIn
                    ? authProvider.userName
                    : 'Sign In to MindfulMinutes',
              ),
              subtitle: Text(
                authProvider.isLoggedIn
                    ? authProvider.userEmail
                    : 'Optional local profile & preferences',
              ),
              trailing: authProvider.isLoggedIn
                  ? TextButton(
                      onPressed: authProvider.logout,
                      child: const Text('Sign Out'),
                    )
                  : const Icon(Icons.chevron_right_rounded),
              onTap: authProvider.isLoggedIn
                  ? null
                  : () => Navigator.of(context).pushNamed(AppRoutes.login),
            ),
          ),
        ],
      ),
    );
  }
}
