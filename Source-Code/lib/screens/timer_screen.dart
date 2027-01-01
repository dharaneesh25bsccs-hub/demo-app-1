import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/session_provider.dart';
import '../utils/duration_formatter.dart';

/// Placeholder screen for the mindfulness session timer module.
class TimerScreen extends StatelessWidget {
  const TimerScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                DurationFormatter.formatTimer(defaultMinutes * 60),
                style: Theme.of(context).textTheme.displayLarge,
              ),
              const SizedBox(height: 12),
              Text(
                'Default session duration ready to wire in the timer feature.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
