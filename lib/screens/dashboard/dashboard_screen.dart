import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../providers/deadline_provider.dart';
import '../../providers/app_state_provider.dart';
import '../../models/deadline.dart';
import '../../models/deadline_suggestion.dart';
import '../../widgets/deadline_card.dart';
import '../../widgets/app_card.dart';
import '../../widgets/signup_prompt_card.dart';
import '../../widgets/fade_slide_in.dart';
import '../../l10n/l10n_extensions.dart';

class DashboardScreen extends StatelessWidget {
  final VoidCallback onAddDeadline;
  final void Function(String id) onOpenDetail;
  final VoidCallback onOpenSettings;
  final VoidCallback onOpenSignup;
  final void Function(DeadlineSuggestion suggestion) onAddFromSuggestion;

  const DashboardScreen({
    super.key,
    required this.onAddDeadline,
    required this.onOpenDetail,
    required this.onOpenSettings,
    required this.onOpenSignup,
    required this.onAddFromSuggestion,
  });

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DeadlineProvider>();
    final appState = context.watch<AppStateProvider>();
    final active = provider.activeDeadlines;
    final activeCount = provider.activeDeadlineCount;
    final critical = provider.criticalDeadlines;
    final soonImportant = provider.soonImportantDeadlines;

    return Scaffold(
      appBar: AppBar(
        title: Image.asset('assets/images/logo_v2.png', height: 28, fit: BoxFit.contain),
        actions: [
          IconButton(icon: const Icon(Icons.settings_outlined), onPressed: onOpenSettings),
        ],
      ),
      body: active.isEmpty
          ? _buildEmptyState(context)
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildHeroHeader(context, critical),
                const SizedBox(height: 20),
                if (critical.isEmpty) _buildAllGoodCard(context),
                if (critical.isNotEmpty)
                  ...critical.asMap().entries.map((e) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: FadeSlideIn(
                          index: e.key,
                          child: DeadlineCard(
                            deadline: e.value,
                            onTap: () => onOpenDetail(e.value.id),
                            onComplete: () => _completeDeadline(context, e.value),
                          ),
                        ),
                      )),
                if (appState.shouldShowSignupPrompt(activeCount)) ...[
                  const SizedBox(height: 20),
                  SignupPromptCard(onSignup: onOpenSignup, onDismiss: () => appState.dismissSignupPrompt()),
                ],
                if (soonImportant.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Text(context.l10n.dashboardSoonImportant, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textOf(context))),
                  const SizedBox(height: 12),
                  ...soonImportant.asMap().entries.map((e) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: FadeSlideIn(
                          index: e.key,
                          child: DeadlineCard(
                            deadline: e.value,
                            onTap: () => onOpenDetail(e.value.id),
                            onComplete: () => _completeDeadline(context, e.value),
                          ),
                        ),
                      )),
                ],
                if (active.length > (critical.length + soonImportant.length)) ...[
                  const SizedBox(height: 24),
                  Text(context.l10n.dashboardInSight, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textOf(context))),
                  const SizedBox(height: 12),
                  ...active
                      .where((d) => !critical.contains(d) && !soonImportant.contains(d))
                      .toList()
                      .asMap()
                      .entries
                      .map((e) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: FadeSlideIn(
                              index: e.key,
                              child: DeadlineCard(
                                deadline: e.value,
                                onTap: () => onOpenDetail(e.value.id),
                                onComplete: () => _completeDeadline(context, e.value),
                              ),
                            ),
                          )),
                ],
                const SizedBox(height: 80),
              ],
            ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmall = constraints.maxHeight < 600;
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: isSmall ? 16 : 32),
                Image.asset('assets/images/logo_v2.png', width: isSmall ? 100 : 120, fit: BoxFit.contain),
                SizedBox(height: isSmall ? 20 : 28),
                Text(context.l10n.emptyStateNoDeadlinesTitle,
                  style: TextStyle(fontSize: isSmall ? 20 : 22, fontWeight: FontWeight.w700, color: AppColors.textOf(context)),
                  textAlign: TextAlign.center),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(context.l10n.emptyStateNoDeadlinesSubtitle,
                    style: TextStyle(fontSize: 15, color: AppColors.mutedOf(context), height: 1.5),
                    textAlign: TextAlign.center),
                ),
                const SizedBox(height: 24),
                SizedBox(width: double.infinity, child: ElevatedButton(onPressed: onAddDeadline, child: Text(context.l10n.commonAddFirstDeadline))),
                const SizedBox(height: 32),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(context.l10n.commonFrequentDeadlines, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.mutedOf(context))),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: DeadlineSuggestion.defaults.map((s) => _SuggestionChip(
                    label: s.key.label(context.l10n), icon: s.icon, onTap: () => onAddFromSuggestion(s),
                  )).toList(),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeroHeader(BuildContext context, List critical) {
    final isCritical = critical.isNotEmpty;
    final accent = isCritical ? AppColors.criticalOf(context) : AppColors.successOf(context);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            accent.withValues(alpha: 0.14),
            AppColors.primaryOf(context).withValues(alpha: 0.05),
          ],
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isCritical ? context.l10n.dashboardTitleBadWeek : context.l10n.dashboardTitleGoodWeek,
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.textOf(context)),
                ),
                const SizedBox(height: 4),
                Text(
                  isCritical
                      ? context.l10n.dashboardCriticalCount(critical.length)
                      : context.l10n.dashboardNoCritical,
                  style: TextStyle(fontSize: 15, color: AppColors.mutedOf(context)),
                ),
              ],
            ),
          ),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.16),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isCritical ? Icons.notifications_active_outlined : Icons.check_circle_outline,
              color: accent,
            ),
          ),
        ],
      ),
    );
  }

  void _completeDeadline(BuildContext context, Deadline deadline) {
    final provider = context.read<DeadlineProvider>();
    provider.markAsCompleted(deadline.id);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          deadline.isRecurring
              ? context.l10n.snackbarCompletedRecurring
              : context.l10n.snackbarCompletedArchived,
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Widget _buildAllGoodCard(BuildContext context) {
    return AppCard(
      borderColor: AppColors.successOf(context).withValues(alpha: 0.3),
      child: Row(
        children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              color: AppColors.successOf(context).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.check_circle_outline, color: AppColors.successOf(context)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.dashboardAllGoodTitle, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textOf(context))),
                const SizedBox(height: 4),
                Text(context.l10n.dashboardAllGoodSubtitle,
                  style: TextStyle(fontSize: 13, color: AppColors.mutedOf(context), height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SuggestionChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _SuggestionChip({required this.label, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.cardOf(context),
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: AppColors.dividerOf(context)),
          ),
          child: Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textOf(context))),
        ),
      ),
    );
  }
}
