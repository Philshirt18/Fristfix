import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../models/deadline.dart';
import '../../models/deadline_category.dart';
import '../../models/recurrence.dart';
import '../../models/reminder.dart';
import '../../providers/deadline_provider.dart';
import '../../utils/date_utils.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/recurrence_selector.dart';
import '../../widgets/reminder_selector.dart';
import '../../l10n/l10n_extensions.dart';

class EditDeadlineScreen extends StatefulWidget {
  final Deadline deadline;
  final VoidCallback onSaved;
  final VoidCallback onCancel;

  const EditDeadlineScreen({
    super.key,
    required this.deadline,
    required this.onSaved,
    required this.onCancel,
  });

  @override
  State<EditDeadlineScreen> createState() => _EditDeadlineScreenState();
}

class _EditDeadlineScreenState extends State<EditDeadlineScreen> {
  late TextEditingController _nameController;
  late TextEditingController _providerController;
  late TextEditingController _notesController;
  late DateTime _dueDate;
  late DeadlineCategory _category;
  late RecurrenceType _recurrence;
  late CustomRecurrence? _customRecurrence;
  late List<Reminder> _flexibleReminders;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.deadline.title);
    _providerController =
        TextEditingController(text: widget.deadline.provider ?? '');
    _notesController =
        TextEditingController(text: widget.deadline.notes ?? '');
    _dueDate = widget.deadline.dueDate;
    _category = widget.deadline.category;
    _recurrence = widget.deadline.recurrence;
    _customRecurrence = widget.deadline.customRecurrence;

    // Initialize flexible reminders from the deadline
    if (widget.deadline.flexibleReminders.isNotEmpty) {
      _flexibleReminders = List.from(widget.deadline.flexibleReminders);
    } else {
      // Convert legacy reminders
      _flexibleReminders = widget.deadline.reminders
          .map((days) => Reminder.fromDaysBefore(days))
          .toList();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _providerController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_nameController.text.isEmpty) return;

    // Convert flexible reminders to legacy format for backward compat
    final legacyReminders = _flexibleReminders
        .where((r) => r.daysBefore != null)
        .map((r) => r.daysBefore!)
        .toList()
      ..sort((a, b) => b.compareTo(a));

    final updated = widget.deadline.copyWith(
      title: _nameController.text,
      provider: _providerController.text.isEmpty
          ? null
          : _providerController.text,
      category: _category,
      dueDate: _dueDate,
      notes: _notesController.text.isEmpty ? null : _notesController.text,
      reminders: legacyReminders.isNotEmpty ? legacyReminders : const [30, 7],
      flexibleReminders: _flexibleReminders,
      recurrence: _recurrence,
      customRecurrence: _customRecurrence,
    );

    await context.read<DeadlineProvider>().updateDeadline(updated);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.editDeadlineSaved),
          behavior: SnackBarBehavior.floating,
        ),
      );
      widget.onSaved();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: widget.onCancel,
        ),
        title: Text(l10n.editDeadlineTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Name
          Text(
            l10n.addDeadlineNameLabelDefault,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textOf(context),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _nameController,
            decoration: InputDecoration(
              hintText: l10n.editDeadlineNameHint,
            ),
          ),
          const SizedBox(height: 20),

          // Kategorie
          Text(
            l10n.editDeadlineCategoryLabel,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textOf(context),
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: DeadlineCategory.values.map((cat) {
              final isSelected = _category == cat;
              return GestureDetector(
                onTap: () => setState(() => _category = cat),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? cat.color.withValues(alpha: 0.14)
                        : AppColors.cardOf(context),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: isSelected
                          ? cat.color
                          : AppColors.dividerOf(context),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(cat.icon,
                          size: 16,
                          color: isSelected
                              ? cat.color
                              : AppColors.mutedOf(context)),
                      const SizedBox(width: 6),
                      Text(
                        cat.label(l10n),
                        style: TextStyle(
                          fontSize: 13,
                          color: isSelected
                              ? cat.color
                              : AppColors.textOf(context),
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),

          // Datum
          Text(
            l10n.editDeadlineDateLabel,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textOf(context),
            ),
          ),
          const SizedBox(height: 8),
          InkWell(
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: _dueDate,
                firstDate: DateTime(2020),
                lastDate: DateTime(2040),
                locale: Localizations.localeOf(context),
              );
              if (picked != null) setState(() => _dueDate = picked);
            },
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                color: AppColors.cardOf(context),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.dividerOf(context)),
              ),
              child: Row(
                children: [
                  Text(
                    AppDateUtils.formatDate(_dueDate),
                    style: TextStyle(
                      fontSize: 15,
                      color: AppColors.textOf(context),
                    ),
                  ),
                  const Spacer(),
                  Icon(Icons.calendar_today_outlined,
                      size: 20, color: AppColors.mutedOf(context)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Anbieter
          Text(
            l10n.editDeadlineProviderLabel,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textOf(context),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _providerController,
            decoration: InputDecoration(
              hintText: l10n.editDeadlineProviderHint,
            ),
          ),
          const SizedBox(height: 24),

          // Wiederholung
          const Divider(),
          const SizedBox(height: 16),
          RecurrenceSelector(
            selected: _recurrence,
            customRecurrence: _customRecurrence,
            onChanged: (type) => setState(() => _recurrence = type),
            onCustomChanged: (custom) =>
                setState(() => _customRecurrence = custom),
          ),

          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 16),

          // Erinnerungen
          ReminderSelector(
            selectedReminders: _flexibleReminders,
            onChanged: (reminders) =>
                setState(() => _flexibleReminders = reminders),
          ),

          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 16),

          // Notiz
          Text(
            l10n.editDeadlineNotesLabel,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textOf(context),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _notesController,
            decoration: InputDecoration(
              hintText: l10n.editDeadlineNotesHint,
            ),
            maxLines: 3,
          ),
          const SizedBox(height: 32),

          PrimaryButton(
            label: l10n.editDeadlineSave,
            onPressed: _save,
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: OutlinedButton(
              onPressed: widget.onCancel,
              child: Text(l10n.commonCancel),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
