import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/session_provider.dart';
import '../theme/app_spacing.dart';
import '../widgets/app_card.dart';
import '../widgets/section_header.dart';
import '../widgets/summary_card.dart';

/// Main overview screen displaying today's mindfulness progress.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, this.onStartSession});

  final VoidCallback? onStartSession;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sessionProvider = context.watch<SessionProvider>();
    final dailyGoal = sessionProvider.preferences.dailyGoalMinutes;

    return Scaffold(
      appBar: AppBar(
        title: const Text('MindfulMinutes'),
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
                Text(
                  'Daily Stillness',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Take a calm breath today.',
                  style: theme.textTheme.headlineSmall,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Small consistent pauses build lasting clarity.',
                  style: theme.textTheme.bodyMedium,
                ),
                if (onStartSession != null) ...[
                  const SizedBox(height: AppSpacing.lg),
                  FilledButton.icon(
                    onPressed: onStartSession,
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text('Start a Session'),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          const SectionHeader(title: 'OVERVIEW'),
          Row(
            children: [
              Expanded(
                child: SummaryCard(
                  icon: Icons.today_outlined,
                  label: 'Today',
                  value: '${sessionProvider.todayMinutes} min',
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: SummaryCard(
                  icon: Icons.flag_outlined,
                  label: 'Daily Goal',
                  value: '$dailyGoal min',
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          SummaryCard(
            icon: Icons.self_improvement_outlined,
            label: 'Total Mindfulness',
            value: '${sessionProvider.totalMinutes} min',
          ),
        ],
      ),
    );
  }
}
