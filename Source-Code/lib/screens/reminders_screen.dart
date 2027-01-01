import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/reminder_provider.dart';
import '../theme/app_spacing.dart';
import '../widgets/app_card.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/section_header.dart';

/// Offline-first reminders management screen (create, toggle, delete).
class RemindersScreen extends StatelessWidget {
  const RemindersScreen({super.key});

  Future<void> _showAddReminderDialog(BuildContext context) async {
    final labelController = TextEditingController(text: 'Morning Breathing');
    var selectedTime = const TimeOfDay(hour: 8, minute: 0);

    final created = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('New Reminder'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: labelController,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Label',
                      hintText: 'e.g., Afternoon Reset',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppCard(
                    tone: AppCardTone.muted,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.md,
                    ),
                    onTap: () async {
                      final picked = await showTimePicker(
                        context: context,
                        initialTime: selectedTime,
                      );
                      if (picked != null) {
                        setDialogState(() => selectedTime = picked);
                      }
                    },
                    child: Row(
                      children: [
                        Icon(
                          Icons.schedule_outlined,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Text(
                            selectedTime.format(context),
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        Text(
                          'Change',
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.primary,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () => Navigator.of(dialogContext).pop(true),
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );

    if (created == true && context.mounted) {
      await context.read<ReminderProvider>().addReminder(
            label: labelController.text,
            hour: selectedTime.hour,
            minute: selectedTime.minute,
          );
    }
    labelController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final reminderProvider = context.watch<ReminderProvider>();
    final reminders = reminderProvider.reminders;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reminders'),
      ),
      body: reminders.isEmpty
          ? const EmptyStateView(
              icon: Icons.notifications_none_rounded,
              title: 'No reminders yet',
              subtitle:
                  'Add a gentle daily reminder to pause and breathe mindfully.',
            )
          : ListView(
              padding: AppSpacing.screenPadding,
              children: [
                const SectionHeader(title: 'DAILY SCHEDULE'),
                for (final reminder in reminders) ...[
                  AppCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.sm,
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.sm),
                          decoration: BoxDecoration(
                            color: reminder.isEnabled
                                ? theme.colorScheme.primaryContainer
                                : theme.colorScheme.surfaceContainer,
                            borderRadius: AppSpacing.roundedSm,
                          ),
                          child: Icon(
                            reminder.isEnabled
                                ? Icons.notifications_active_outlined
                                : Icons.notifications_off_outlined,
                            size: 20,
                            color: reminder.isEnabled
                                ? theme.colorScheme.onPrimaryContainer
                                : theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                reminder.formattedTime,
                                style: theme.textTheme.titleMedium,
                              ),
                              const SizedBox(height: AppSpacing.xxs),
                              Text(
                                reminder.label,
                                style: theme.textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                        Switch(
                          value: reminder.isEnabled,
                          onChanged: (value) =>
                              reminderProvider.toggleReminder(
                            reminder.id,
                            value,
                          ),
                        ),
                        IconButton(
                          tooltip: 'Delete reminder',
                          icon: const Icon(Icons.delete_outline_rounded),
                          onPressed: () =>
                              reminderProvider.removeReminder(reminder.id),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
              ],
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddReminderDialog(context),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Reminder'),
      ),
    );
  }
}
