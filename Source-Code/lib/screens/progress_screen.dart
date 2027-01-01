import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/session_provider.dart';
import '../theme/app_spacing.dart';
import '../utils/app_date_utils.dart';
import '../utils/duration_formatter.dart';
import '../widgets/app_card.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/section_header.dart';
import '../widgets/summary_card.dart';

/// Displays daily goal progress, cumulative stats, and recent sessions.
class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final sessionProvider = context.watch<SessionProvider>();
    final sessions = sessionProvider.sessions;
    final todayMinutes = sessionProvider.todayMinutes;
    final dailyGoal = sessionProvider.preferences.dailyGoalMinutes;
    final progress =
        dailyGoal > 0 ? (todayMinutes / dailyGoal).clamp(0.0, 1.0) : 0.0;
    final percentLabel = '${(progress * 100).round()}%';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Progress'),
      ),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          AppCard(
            tone: AppCardTone.accent,
            padding: AppSpacing.cardPaddingLarge,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Today's Goal",
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                    Text(
                      percentLabel,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 10,
                    backgroundColor: colorScheme.surfaceContainerLow,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      colorScheme.primary,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  '$todayMinutes of $dailyGoal minutes completed today',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          const SectionHeader(title: 'SUMMARY'),
          Row(
            children: [
              Expanded(
                child: SummaryCard(
                  icon: Icons.check_circle_outline_rounded,
                  label: 'Sessions',
                  value: '${sessions.length}',
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: SummaryCard(
                  icon: Icons.spa_outlined,
                  label: 'Total Minutes',
                  value: '${sessionProvider.totalMinutes} min',
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          const SectionHeader(title: 'RECENT SESSIONS'),
          if (sessions.isEmpty)
            const AppCard(
              tone: AppCardTone.muted,
              child: EmptyStateView(
                icon: Icons.insights_outlined,
                title: 'No sessions logged yet',
                subtitle:
                    'Complete your first mindful pause to see your progress grow.',
              ),
            )
          else
            for (final session in sessions) ...[
              AppCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.xs,
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.spa_outlined),
                  title: Text(session.category),
                  subtitle: Text(
                    AppDateUtils.formatShortDate(session.completedAt),
                  ),
                  trailing: Text(
                    DurationFormatter.formatReadable(session.durationSeconds),
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: colorScheme.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
        ],
      ),
    );
  }
}
