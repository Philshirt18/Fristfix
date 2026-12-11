import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../models/deadline.dart';
import '../../models/deadline_type.dart';
import '../../models/deadline_category.dart';
import '../../providers/deadline_provider.dart';
import '../../utils/date_utils.dart';
import '../../widgets/status_badge.dart';
import '../../widgets/app_card.dart';
import '../../widgets/primary_button.dart';
import '../../utils/calendar_export_utils.dart';
import '../../l10n/l10n_extensions.dart';

class DeadlineDetailsScreen extends StatelessWidget {
  final String deadlineId;
  final VoidCallback onBack;
  final void Function(Deadline) onEdit;

  const DeadlineDetailsScreen({
    super.key,
    required this.deadlineId,
    required this.onBack,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<DeadlineProvider>(
      builder: (context, provider, _) {
        final l10n = context.l10n;
        final deadline = provider.deadlines
            .where((d) => d.id == deadlineId)
            .firstOrNull;

        if (deadline == null) {
          return Scaffold(
            appBar: AppBar(
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: onBack,
              ),
            ),
            body: Center(
              child: Text(l10n.deadlineDetailsNotFound),
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: onBack,
            ),
            title: Text(l10n.deadlineDetailsTitle),
          ),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // Title & Status
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      deadline.title,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textOf(context),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  StatusBadge(status: deadline.status),
                ],
              ),
              const SizedBox(height: 24),

              // Main Card
              AppCard(
                borderColor: deadline.status.color.withValues(alpha: 0.3),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      deadline.type.label(l10n),
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.mutedOf(context),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      AppDateUtils.formatDate(deadline.dueDate),
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textOf(context),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      deadline.daysRemainingText(l10n),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: deadline.status.color,
                      ),
                    ),
                    if (deadline.reminders.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Icon(
                            Icons.notifications_outlined,
                            size: 16,
                            color: AppColors.mutedOf(context),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              l10n.deadlineDetailsRemindersIntro(
                                  AppDateUtils.reminderText(deadline.reminders, l10n)),
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.mutedOf(context),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Info Cards
              if (deadline.provider != null &&
                  deadline.provider!.isNotEmpty) ...[
                _buildInfoCard(
                  context,
                  icon: Icons.business_outlined,
                  label: l10n.deadlineDetailsProvider,
                  value: deadline.provider!,
                ),
                const SizedBox(height: 12),
              ],

              if (deadline.contractEndDate != null) ...[
                _buildInfoCard(
                  context,
                  icon: Icons.event_outlined,
                  label: l10n.deadlineDetailsContractEnd,
                  value: AppDateUtils.formatDate(deadline.contractEndDate!),
                ),
                const SizedBox(height: 12),
              ],

              _buildInfoCard(
                context,
                icon: deadline.category.icon,
                label: l10n.deadlineDetailsCategory,
                value: deadline.category.label(l10n),
                iconColor: deadline.category.color,
              ),
              const SizedBox(height: 12),

              if (deadline.notes != null &&
                  deadline.notes!.isNotEmpty) ...[
                _buildInfoCard(
                  context,
                  icon: Icons.note_outlined,
                  label: l10n.deadlineDetailsNotes,
                  value: deadline.notes!,
                ),
                const SizedBox(height: 12),
              ],

              _buildInfoCard(
                context,
                icon: Icons.notifications_outlined,
                label: l10n.deadlineDetailsReminders,
                value: deadline.reminders.isEmpty
                    ? l10n.deadlineDetailsRemindersNone
                    : l10n.deadlineDetailsRemindersActive(
                        deadline.reminders.length,
                        AppDateUtils.reminderText(deadline.reminders, l10n)),
              ),

              // Recurrence info
              if (deadline.isRecurring) ...[
                const SizedBox(height: 12),
                _buildInfoCard(
                  context,
                  icon: Icons.repeat,
                  label: l10n.deadlineDetailsRecurrence,
                  value: deadline.recurrenceLabel(l10n),
                ),
              ],

              const SizedBox(height: 32),

              // Actions
              if (!deadline.isCompleted)
                PrimaryButton(
                  label: deadline.isRecurring
                      ? l10n.deadlineDetailsMarkDoneRecurring
                      : l10n.deadlineDetailsMarkDone,
                  onPressed: () {
                    provider.markAsCompleted(deadline.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          deadline.isRecurring
                              ? l10n.snackbarCompletedRecurring
                              : l10n.snackbarCompletedArchived,
                        ),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                    if (!deadline.isRecurring) onBack();
                  },
                ),

              if (!deadline.isCompleted && deadline.isRecurring) ...[
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: OutlinedButton(
                    onPressed: () {
                      provider.stopRecurrence(deadline.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.deadlineDetailsStopRecurrenceSnackbar),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    child: Text(l10n.deadlineDetailsStopRecurrence),
                  ),
                ),
              ],

              if (!deadline.isCompleted) const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: OutlinedButton(
                  onPressed: () => onEdit(deadline),
                  child: Text(l10n.deadlineDetailsEdit),
                ),
              ),
              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: OutlinedButton.icon(
                  onPressed: () => _addToCalendar(context, deadline),
                  icon: const Icon(Icons.calendar_month_outlined, size: 20),
                  label: Text(l10n.deadlineDetailsAddToCalendar),
                ),
              ),
              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {
                    provider.archiveDeadline(deadline.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(l10n.deadlineDetailsArchivedSnackbar),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                    onBack();
                  },
                  child: Text(l10n.deadlineDetailsArchive),
                ),
              ),

              const SizedBox(height: 8),
              Center(
                child: TextButton(
                  onPressed: () => _showDeleteDialog(context, provider, deadline),
                  child: Text(
                    l10n.deadlineDetailsDelete,
                    style: TextStyle(
                      color: AppColors.criticalOf(context),
                      fontSize: 14,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primaryLightOf(context).withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline,
                        size: 18, color: AppColors.primaryOf(context)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        l10n.deadlineDetailsDisclaimer,
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.primaryOf(context),
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInfoCard(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    Color? iconColor,
  }) {
    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: iconColor ?? AppColors.mutedOf(context)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.mutedOf(context),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textOf(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _addToCalendar(BuildContext context, Deadline deadline) async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final added = await CalendarExportUtils.addToDeviceCalendar(deadline, l10n);
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            added
                ? l10n.calendarExportAdded
                : l10n.calendarExportCancelled,
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.calendarExportUnsupported),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _showDeleteDialog(
      BuildContext context, DeadlineProvider provider, Deadline deadline) {
    final l10n = context.l10n;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deadlineDetailsDeleteDialogTitle),
        content: Text(l10n.deadlineDetailsDeleteDialogBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () {
              provider.deleteDeadline(deadline.id);
              Navigator.of(ctx).pop();
              onBack();
            },
            child: Text(
              l10n.deadlineDetailsDelete,
              style: TextStyle(color: AppColors.criticalOf(ctx)),
            ),
          ),
        ],
      ),
    );
  }
}
