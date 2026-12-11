import 'package:flutter/material.dart';
import '../models/reminder.dart';
import '../theme/app_colors.dart';
import '../l10n/l10n_extensions.dart';

/// Preset reminder options for the UI.
final List<Reminder> _presets = [
  Reminder.fromDaysBefore(90),
  Reminder.fromDaysBefore(30),
  Reminder.fromDaysBefore(7),
  Reminder.fromDaysBefore(3),
  Reminder.fromDaysBefore(1),
  const Reminder.relative(120), // 2 hours
  const Reminder.relative(60), // 1 hour
  const Reminder.relative(30), // 30 minutes
];

/// Widget for selecting reminders for a deadline.
/// Users can select any number of reminders from the presets.
class ReminderSelector extends StatelessWidget {
  final List<Reminder> selectedReminders;
  final ValueChanged<List<Reminder>> onChanged;

  const ReminderSelector({
    super.key,
    required this.selectedReminders,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.deadlineDetailsReminders,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textOf(context),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          context.l10n.remindersSelectAny,
          style: TextStyle(
            fontSize: 13,
            color: AppColors.mutedOf(context),
          ),
        ),
        const SizedBox(height: 12),
        ..._presets.map((reminder) => _buildPresetOption(context, reminder)),
      ],
    );
  }

  Widget _buildPresetOption(BuildContext context, Reminder reminder) {
    final isSelected = selectedReminders.contains(reminder);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: () => _toggleReminder(reminder),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primaryLightOf(context)
                : AppColors.cardOf(context),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected
                  ? AppColors.primaryOf(context)
                  : AppColors.dividerOf(context),
            ),
          ),
          child: Row(
            children: [
              Icon(
                isSelected
                    ? Icons.check_box
                    : Icons.check_box_outline_blank,
                color: isSelected
                    ? AppColors.primaryOf(context)
                    : AppColors.mutedOf(context),
                size: 22,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  reminder.label(context.l10n),
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: AppColors.textOf(context),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _toggleReminder(Reminder reminder) {
    final updatedList = List<Reminder>.from(selectedReminders);

    if (updatedList.contains(reminder)) {
      updatedList.remove(reminder);
    } else {
      updatedList.add(reminder);
    }

    onChanged(updatedList);
  }
}
