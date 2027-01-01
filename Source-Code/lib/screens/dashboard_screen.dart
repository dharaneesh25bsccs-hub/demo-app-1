import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/session_provider.dart';
import '../widgets/summary_card.dart';

/// Main overview screen displaying today's mindfulness progress.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, this.onStartSession});

  final VoidCallback? onStartSession;

  @override
  Widget build(BuildContext context) {
    final sessionProvider = context.watch<SessionProvider>();
    final dailyGoal = sessionProvider.preferences.dailyGoalMinutes;

    return Scaffold(
      appBar: AppBar(
        title: const Text('MindfulMinutes'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Take a calm breath today.',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: SummaryCard(
                  icon: Icons.today_outlined,
                  label: 'Today',
                  value: '${sessionProvider.todayMinutes} min',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SummaryCard(
                  icon: Icons.flag_outlined,
                  label: 'Daily Goal',
                  value: '$dailyGoal min',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SummaryCard(
            icon: Icons.self_improvement_outlined,
            label: 'Total Mindfulness',
            value: '${sessionProvider.totalMinutes} min',
          ),
          const SizedBox(height: 24),
          if (onStartSession != null)
            FilledButton.icon(
              onPressed: onStartSession,
              icon: const Icon(Icons.play_arrow_rounded),
              label: const Text('Start a Session'),
            ),
        ],
      ),
    );
  }
}
