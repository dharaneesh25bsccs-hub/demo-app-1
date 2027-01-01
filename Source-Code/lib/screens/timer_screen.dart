import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/session_provider.dart';
import '../theme/app_spacing.dart';
import '../utils/duration_formatter.dart';
import '../widgets/app_card.dart';

/// Placeholder screen for the mindfulness session timer module.
class TimerScreen extends StatelessWidget {
  const TimerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final defaultMinutes = context
        .watch<SessionProvider>()
        .preferences
        .defaultDurationMinutes;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Timer'),
      ),
      body: Center(
        child: Padding(
          padding: AppSpacing.screenPadding,
          child: AppCard(
            tone: AppCardTone.accent,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xxl,
              vertical: AppSpacing.xxl,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'FOCUS DURATION',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                    letterSpacing: 0.9,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  DurationFormatter.formatTimer(defaultMinutes * 60),
                  style: theme.textTheme.displayLarge,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Default session duration ready to wire in the timer feature.',
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
