import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/session_provider.dart';
import '../theme/app_spacing.dart';
import '../utils/app_date_utils.dart';
import '../utils/duration_formatter.dart';
import '../widgets/app_card.dart';
import '../widgets/empty_state_view.dart';

/// Displays previously completed mindfulness sessions stored locally.
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sessions = context.watch<SessionProvider>().sessions;

    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
      ),
      body: sessions.isEmpty
          ? const EmptyStateView(
              icon: Icons.history_rounded,
              title: 'No sessions yet',
              subtitle: 'Completed mindfulness sessions will appear here.',
            )
          : ListView.separated(
              padding: AppSpacing.screenPadding,
              itemCount: sessions.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
              itemBuilder: (context, index) {
                final session = sessions[index];
                return AppCard(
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
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
