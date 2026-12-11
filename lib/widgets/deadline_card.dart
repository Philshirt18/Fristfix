import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/deadline.dart';
import '../models/deadline_status.dart';
import '../models/deadline_type.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../utils/date_utils.dart';
import '../l10n/l10n_extensions.dart';
import 'status_badge.dart';
import 'app_card.dart';

class DeadlineCard extends StatelessWidget {
  final Deadline deadline;
  final VoidCallback? onTap;

  /// When set, the card can be swiped to mark the deadline as completed.
  final VoidCallback? onComplete;

  const DeadlineCard({
    super.key,
    required this.deadline,
    this.onTap,
    this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    final card = _buildCard(context);

    if (onComplete == null || deadline.isCompleted) return card;

    return Dismissible(
      // Include the due date so a recurring deadline that advances to its
      // next occurrence is treated as a fresh item, not a re-appearing one.
      key: ValueKey('${deadline.id}_${deadline.dueDate.toIso8601String()}'),
      direction: DismissDirection.startToEnd,
      background: _buildSwipeBackground(context),
      confirmDismiss: (_) async {
        HapticFeedback.mediumImpact();
        return true;
      },
      onDismissed: (_) => onComplete!(),
      child: card,
    );
  }

  Widget _buildSwipeBackground(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: AppColors.successOf(context).withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle, color: AppColors.successOf(context)),
          const SizedBox(width: 8),
          Text(
            context.l10n.statusErledigt,
            style: TextStyle(
              color: AppColors.successOf(context),
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(BuildContext context) {
    final isCritical = deadline.status == DeadlineStatus.kritisch ||
        deadline.status == DeadlineStatus.bittePruefen;

    return AppCard(
      onTap: onTap,
      accentColor: isCritical ? AppColors.criticalOf(context) : null,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Type icon
          Container(
            width: 40,
            height: 40,
            margin: const EdgeInsets.only(right: 12, top: 2),
            decoration: BoxDecoration(
              color: deadline.category.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Image.asset(
                deadline.type.imagePath,
                width: 28,
                height: 28,
              ),
            ),
          ),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        deadline.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textOf(context),
                          height: 1.3,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    StatusBadge(status: deadline.status),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '${deadline.type.label(context.l10n)}: ${AppDateUtils.formatDate(deadline.dueDate)}',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.mutedOf(context),
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      deadline.daysRemainingText(context.l10n),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: _statusColor(context),
                      ),
                    ),
                    if (deadline.isRecurring) ...[
                      const SizedBox(width: 8),
                      Icon(
                        Icons.repeat,
                        size: 14,
                        color: AppColors.primaryOf(context),
                      ),
                      const SizedBox(width: 3),
                      Text(
                        deadline.recurrenceLabel(context.l10n),
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.primaryOf(context),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _statusColor(BuildContext context) {
    switch (deadline.status) {
      case DeadlineStatus.imBlick:
        return AppColors.successOf(context);
      case DeadlineStatus.baldWichtig:
        return AppColors.warningOf(context);
      case DeadlineStatus.kritisch:
      case DeadlineStatus.bittePruefen:
        return AppColors.criticalOf(context);
      case DeadlineStatus.erledigt:
        return AppColors.mutedOf(context);
    }
  }
}
