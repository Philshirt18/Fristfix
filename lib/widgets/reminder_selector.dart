import 'package:flutter/material.dart';
import '../models/reminder.dart';
import '../theme/app_colors.dart';

/// Preset reminder options for the UI.
class _ReminderPreset {
  final Reminder reminder;
  final String label;

  const _ReminderPreset({
    required this.reminder,
    required this.label,
  });
}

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

  static final List<_ReminderPreset> _presets = [
    _ReminderPreset(
      reminder: Reminder.fromDaysBefore(90),
      label: '3 Monate vorher',
    ),
    _ReminderPreset(
      reminder: Reminder.fromDaysBefore(30),
      label: '1 Monat vorher',
    ),
    _ReminderPreset(
      reminder: Reminder.fromDaysBefore(7),
      label: '7 Tage vorher',
    ),
    _ReminderPreset(
      reminder: Reminder.fromDaysBefore(3),
      label: '3 Tage vorher',
    ),
    _ReminderPreset(
      reminder: Reminder.fromDaysBefore(1),
      label: '1 Tag vorher',
    ),
    _ReminderPreset(
      reminder: const Reminder.relative(120), // 2 hours
      label: '2 Stunden vorher',
    ),
    _ReminderPreset(
      reminder: const Reminder.relative(60), // 1 hour
      label: '1 Stunde vorher',
    ),
    _ReminderPreset(
      reminder: const Reminder.relative(30), // 30 minutes
      label: '30 Minuten vorher',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Erinnerungen',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textOf(context),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Wähle beliebig viele Erinnerungen.',
          style: TextStyle(
            fontSize: 13,
            color: AppColors.mutedOf(context),
          ),
        ),
        const SizedBox(height: 12),
        ..._presets.map((preset) => _buildPresetOption(context, preset)),
      ],
    );
  }

  Widget _buildPresetOption(BuildContext context, _ReminderPreset preset) {
    final isSelected = selectedReminders.contains(preset.reminder);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: () => _toggleReminder(preset.reminder),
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
                  preset.label,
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
