import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../models/deadline_type.dart';
import '../../models/deadline_category.dart';
import '../../models/deadline_suggestion.dart';
import '../../models/recurrence.dart';
import '../../models/reminder.dart';
import '../../providers/deadline_provider.dart';
import '../../providers/app_state_provider.dart';
import '../../widgets/app_card.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/signup_prompt_card.dart';
import '../../widgets/recurrence_selector.dart';
import '../../widgets/reminder_selector.dart';
import '../../utils/date_utils.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/l10n_extensions.dart';

class AddDeadlineScreen extends StatefulWidget {
  final VoidCallback onComplete;
  final VoidCallback onCancel;
  final VoidCallback onOpenSignup;
  final DeadlineSuggestion? initialSuggestion;

  const AddDeadlineScreen({
    super.key,
    required this.onComplete,
    required this.onCancel,
    required this.onOpenSignup,
    this.initialSuggestion,
  });

  @override
  State<AddDeadlineScreen> createState() => _AddDeadlineScreenState();
}

class _AddDeadlineScreenState extends State<AddDeadlineScreen> {
  int _step = 0;
  DeadlineType? _selectedType;
  DeadlineCategory? _selectedCategory;

  final _nameController = TextEditingController();
  final _providerController = TextEditingController();
  final _notesController = TextEditingController();
  DateTime? _dueDate;
  DateTime? _contractEndDate;
  bool _showConfirmation = false;

  // Recurrence state
  RecurrenceType _recurrence = RecurrenceType.none;
  CustomRecurrence? _customRecurrence;

  // Reminder state (new flexible system)
  List<Reminder> _selectedFlexibleReminders = [
    Reminder.fromDaysBefore(90),
    Reminder.fromDaysBefore(30),
    Reminder.fromDaysBefore(7),
  ];

  // Post-save prompt state
  bool _showSignupAfterSave = false;

  @override
  void initState() {
    super.initState();
    // Apply preselection from suggestion chip
    if (widget.initialSuggestion != null) {
      _selectedType = widget.initialSuggestion!.type;
      _selectedCategory = widget.initialSuggestion!.category;
      _step = 1; // Skip to form, type & category already set
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _providerController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_step < 3) {
      setState(() => _step++);
    }
  }

  void _prevStep() {
    if (_step > 0) {
      setState(() => _step--);
    } else {
      widget.onCancel();
    }
  }

  Future<void> _saveDeadline() async {
    if (_nameController.text.isEmpty || _dueDate == null) return;

    final provider = context.read<DeadlineProvider>();
    final appState = context.read<AppStateProvider>();

    // Convert flexible reminders to legacy format for backward compat
    final legacyReminders = _selectedFlexibleReminders
        .where((r) => r.daysBefore != null)
        .map((r) => r.daysBefore!)
        .toList()
      ..sort((a, b) => b.compareTo(a));

    await provider.addDeadline(
      title: _nameController.text,
      provider: _providerController.text.isEmpty
          ? null
          : _providerController.text,
      category: _selectedCategory ?? DeadlineCategory.sonstiges,
      type: _selectedType ?? DeadlineType.eigeneErinnerung,
      dueDate: _dueDate!,
      contractEndDate: _contractEndDate,
      notes: _notesController.text.isEmpty ? null : _notesController.text,
      reminders: legacyReminders.isNotEmpty ? legacyReminders : const [30, 7],
      flexibleReminders: _selectedFlexibleReminders,
      recurrence: _recurrence,
      customRecurrence: _customRecurrence,
    );

    // Check post-save prompts
    final newActiveCount = provider.activeDeadlineCount;

    if (appState.shouldShowSignupPrompt(newActiveCount)) {
      _showSignupAfterSave = true;
    }

    setState(() => _showConfirmation = true);
  }

  void _resetForm() {
    setState(() {
      _step = 0;
      _selectedType = null;
      _selectedCategory = null;
      _nameController.clear();
      _providerController.clear();
      _notesController.clear();
      _dueDate = null;
      _contractEndDate = null;
      _recurrence = RecurrenceType.none;
      _customRecurrence = null;
      _selectedFlexibleReminders = [
        Reminder.fromDaysBefore(90),
        Reminder.fromDaysBefore(30),
        Reminder.fromDaysBefore(7),
      ];
      _showConfirmation = false;
      _showSignupAfterSave = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: _showConfirmation ? widget.onComplete : _prevStep,
        ),
        title: Text(
            _showConfirmation ? context.l10n.addDeadlineTitleSaved : context.l10n.addDeadlineTitleNew),
      ),
      body: _showConfirmation ? _buildConfirmation() : _buildStep(),
    );
  }

  Widget _buildStep() {
    switch (_step) {
      case 0:
        return _buildTypeSelection();
      case 1:
        return _buildForm();
      case 2:
        return _buildRecurrenceAndReminders();
      case 3:
        return _buildSummary();
      default:
        return const SizedBox();
    }
  }

  Widget _buildTypeSelection() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          context.l10n.addDeadlineStep1Headline,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: AppColors.textOf(context),
          ),
        ),
        const SizedBox(height: 24),
        ...DeadlineType.values.map((type) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _buildTypeCard(type),
            )),
      ],
    );
  }

  Widget _buildTypeCard(DeadlineType type) {
    final isSelected = _selectedType == type;
    return AppCard(
      borderColor: isSelected ? AppColors.primaryOf(context) : null,
      onTap: () {
        setState(() => _selectedType = type);
        _nextStep();
      },
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primaryLightOf(context)
                  : AppColors.backgroundOf(context),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Image.asset(type.imagePath, width: 36, height: 36),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  type.label(context.l10n),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textOf(context),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  type.description(context.l10n),
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.mutedOf(context),
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: AppColors.mutedOf(context)),
        ],
      ),
    );
  }

  // --- Type-specific form customization ---

  String _nameLabel(AppLocalizations l10n) {
    switch (_selectedType) {
      case DeadlineType.geburtstag:
        return l10n.addDeadlineNameLabelBirthday;
      default:
        return l10n.addDeadlineNameLabelDefault;
    }
  }

  String _nameHint(AppLocalizations l10n) {
    switch (_selectedType) {
      case DeadlineType.kuendigungsfrist:
        return l10n.addDeadlineNameHintCancellation;
      case DeadlineType.ablaufdatum:
        return l10n.addDeadlineNameHintExpiry;
      case DeadlineType.termin:
        return l10n.addDeadlineNameHintAppointment;
      case DeadlineType.geburtstag:
        return l10n.addDeadlineNameHintBirthday;
      case DeadlineType.eigeneErinnerung:
        return l10n.addDeadlineNameHintCustom;
      default:
        return l10n.addDeadlineNameHintDefault;
    }
  }

  bool get _showProviderField {
    switch (_selectedType) {
      case DeadlineType.kuendigungsfrist:
      case DeadlineType.ablaufdatum:
        return true;
      default:
        return false;
    }
  }

  String _providerLabel(AppLocalizations l10n) {
    switch (_selectedType) {
      case DeadlineType.ablaufdatum:
        return l10n.addDeadlineProviderLabelExpiry;
      default:
        return l10n.addDeadlineProviderLabelDefault;
    }
  }

  String _providerHint(AppLocalizations l10n) {
    switch (_selectedType) {
      case DeadlineType.kuendigungsfrist:
        return l10n.addDeadlineProviderHintCancellation;
      case DeadlineType.ablaufdatum:
        return l10n.addDeadlineProviderHintExpiry;
      default:
        return l10n.addDeadlineProviderHintDefault;
    }
  }

  bool get _showContractEndField {
    return _selectedType == DeadlineType.kuendigungsfrist;
  }

  String _dateLabel(AppLocalizations l10n) {
    switch (_selectedType) {
      case DeadlineType.kuendigungsfrist:
        return l10n.addDeadlineDateLabelCancellation;
      case DeadlineType.ablaufdatum:
        return l10n.addDeadlineDateLabelExpiry;
      case DeadlineType.termin:
        return l10n.addDeadlineDateLabelAppointment;
      case DeadlineType.geburtstag:
        return l10n.addDeadlineDateLabelBirthday;
      case DeadlineType.eigeneErinnerung:
        return l10n.addDeadlineDateLabelCustom;
      default:
        return l10n.addDeadlineDateLabelDefault;
    }
  }

  String _notesHint(AppLocalizations l10n) {
    switch (_selectedType) {
      case DeadlineType.kuendigungsfrist:
        return l10n.addDeadlineNotesHintCancellation;
      case DeadlineType.ablaufdatum:
        return l10n.addDeadlineNotesHintExpiry;
      case DeadlineType.termin:
        return l10n.addDeadlineNotesHintAppointment;
      case DeadlineType.geburtstag:
        return l10n.addDeadlineNotesHintBirthday;
      case DeadlineType.eigeneErinnerung:
        return l10n.addDeadlineNotesHintCustom;
      default:
        return l10n.addDeadlineNotesHintDefault;
    }
  }

  Widget _buildForm() {
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          l10n.addDeadlineFormHeadline,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: AppColors.textOf(context),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          _nameLabel(l10n),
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
            hintText: _nameHint(l10n),
          ),
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 20),
        if (_showProviderField) ...[
          Text(
            _providerLabel(l10n),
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
              hintText: _providerHint(l10n),
            ),
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 20),
        ],
        if (_showContractEndField) ...[
          Text(
            l10n.addDeadlineContractEndLabel,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textOf(context),
            ),
          ),
          const SizedBox(height: 8),
          _buildDatePicker(
            date: _contractEndDate,
            hint: l10n.addDeadlineDatePickHint,
            onPicked: (d) => setState(() => _contractEndDate = d),
          ),
          const SizedBox(height: 20),
        ],
        Text(
          _dateLabel(l10n),
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textOf(context),
          ),
        ),
        const SizedBox(height: 8),
        _buildDatePicker(
          date: _dueDate,
          hint: l10n.addDeadlineDatePickHint,
          onPicked: (d) => setState(() => _dueDate = d),
          isRequired: true,
        ),
        const SizedBox(height: 20),
        Text(
          l10n.addDeadlineNotesLabel,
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
            hintText: _notesHint(l10n),
          ),
          maxLines: 3,
          textInputAction: TextInputAction.done,
        ),
        const SizedBox(height: 32),
        PrimaryButton(
          label: l10n.commonNext,
          onPressed: () {
            if (_nameController.text.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n.addDeadlineNameMissing),
                  behavior: SnackBarBehavior.floating,
                ),
              );
              return;
            }
            if (_dueDate == null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n.addDeadlineDateMissing),
                  behavior: SnackBarBehavior.floating,
                ),
              );
              return;
            }
            _nextStep();
          },
        ),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildDatePicker({
    required DateTime? date,
    required String hint,
    required ValueChanged<DateTime> onPicked,
    bool isRequired = false,
  }) {
    return InkWell(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: date ?? DateTime.now(),
          firstDate: DateTime(2020),
          lastDate: DateTime(2040),
          locale: Localizations.localeOf(context),
        );
        if (picked != null) onPicked(picked);
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.cardOf(context),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.dividerOf(context)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                date != null ? AppDateUtils.formatDate(date) : hint,
                style: TextStyle(
                  fontSize: 15,
                  color: date != null
                      ? AppColors.textOf(context)
                      : AppColors.mutedOf(context),
                ),
              ),
            ),
            Icon(
              Icons.calendar_today_outlined,
              size: 20,
              color: AppColors.mutedOf(context),
            ),
          ],
        ),
      ),
    );
  }

  /// Step 2: Recurrence + Reminders combined on one screen.
  Widget _buildRecurrenceAndReminders() {
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          l10n.addDeadlineRecurrenceHeadline,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: AppColors.textOf(context),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.addDeadlineRecurrenceSubtitle,
          style: TextStyle(
            fontSize: 15,
            color: AppColors.mutedOf(context),
          ),
        ),
        const SizedBox(height: 24),

        // Recurrence section
        RecurrenceSelector(
          selected: _recurrence,
          customRecurrence: _customRecurrence,
          onChanged: (type) => setState(() => _recurrence = type),
          onCustomChanged: (custom) =>
              setState(() => _customRecurrence = custom),
        ),

        const SizedBox(height: 28),
        const Divider(),
        const SizedBox(height: 20),

        // Reminder section
        ReminderSelector(
          selectedReminders: _selectedFlexibleReminders,
          onChanged: (reminders) =>
              setState(() => _selectedFlexibleReminders = reminders),
        ),

        const SizedBox(height: 32),
        PrimaryButton(
          label: l10n.addDeadlineNextToSummary,
          onPressed: _nextStep,
        ),
        const SizedBox(height: 40),
      ],
    );
  }

  /// Step 3: Summary before saving.
  Widget _buildSummary() {
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          l10n.addDeadlineSummaryHeadline,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: AppColors.textOf(context),
          ),
        ),
        const SizedBox(height: 24),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _summaryRow(l10n.addDeadlineSummaryName, _nameController.text),
              if (_providerController.text.isNotEmpty)
                _summaryRow(l10n.addDeadlineSummaryProvider, _providerController.text),
              if (_dueDate != null)
                _summaryRow(l10n.addDeadlineSummaryDate, AppDateUtils.formatDate(_dueDate!)),
              if (_selectedType != null)
                _summaryRow(l10n.addDeadlineSummaryType, _selectedType!.label(l10n)),
              _summaryRow(l10n.addDeadlineSummaryRecurrence, _recurrenceLabel(l10n)),
              _summaryRow(
                l10n.addDeadlineSummaryReminders,
                _selectedFlexibleReminders.isEmpty
                    ? l10n.commonNone
                    : _selectedFlexibleReminders
                        .map((r) => r.label(l10n))
                        .join(', '),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        PrimaryButton(
          label: l10n.addDeadlineSave,
          onPressed: _saveDeadline,
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 56,
          child: OutlinedButton(
            onPressed: _prevStep,
            child: Text(l10n.commonBack),
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }

  String _recurrenceLabel(AppLocalizations l10n) {
    if (_recurrence == RecurrenceType.none) return l10n.recurrenceOnce;
    if (_recurrence == RecurrenceType.custom && _customRecurrence != null) {
      return _customRecurrence!.label(l10n);
    }
    return _recurrence.label(l10n);
  }

  Widget _summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: AppColors.mutedOf(context),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.textOf(context),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmation() {
    final appState = context.watch<AppStateProvider>();
    final l10n = context.l10n;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 20),
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: AppColors.successOf(context).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            Icons.check_circle_outline,
            size: 32,
            color: AppColors.successOf(context),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          l10n.addDeadlineTitleSaved,
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w800,
            color: AppColors.textOf(context),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _recurrence != RecurrenceType.none
              ? l10n.addDeadlineSavedRecurringSubtitle
              : l10n.addDeadlineSavedSubtitle,
          style: TextStyle(
            fontSize: 15,
            color: AppColors.mutedOf(context),
          ),
        ),
        const SizedBox(height: 32),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _nameController.text,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textOf(context),
                ),
              ),
              if (_dueDate != null) ...[
                const SizedBox(height: 8),
                Text(
                  '${l10n.addDeadlineSummaryDate}: ${AppDateUtils.formatDate(_dueDate!)}',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.mutedOf(context),
                  ),
                ),
              ],
              if (_recurrence != RecurrenceType.none) ...[
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.repeat, size: 14, color: AppColors.primaryOf(context)),
                    const SizedBox(width: 4),
                    Text(
                      _recurrenceLabel(l10n),
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.primaryOf(context),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
              if (_selectedFlexibleReminders.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  '${l10n.addDeadlineSummaryReminders}: ${_selectedFlexibleReminders.map((r) => r.label(l10n)).join(', ')}',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.mutedOf(context),
                  ),
                ),
              ],
            ],
          ),
        ),

        // --- Signup prompt after 3rd active deadline ---
        if (_showSignupAfterSave) ...[
          const SizedBox(height: 20),
          SignupPromptCard(
            onSignup: widget.onOpenSignup,
            onDismiss: () {
              appState.dismissSignupPrompt();
              setState(() => _showSignupAfterSave = false);
            },
          ),
        ],

        const SizedBox(height: 32),
        PrimaryButton(
          label: l10n.addDeadlineAddAnother,
          onPressed: _resetForm,
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 56,
          child: OutlinedButton(
            onPressed: widget.onComplete,
            child: Text(l10n.onboardingTrustToOverview),
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
