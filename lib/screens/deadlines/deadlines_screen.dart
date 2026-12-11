import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../providers/deadline_provider.dart';
import '../../models/deadline.dart';
import '../../models/deadline_category.dart';
import '../../models/deadline_suggestion.dart';
import '../../widgets/deadline_card.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/fade_slide_in.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/l10n_extensions.dart';

enum _FilterKey {
  all,
  soonImportant,
  critical,
  contracts,
  ids,
  car,
  housing,
  tax,
  done,
}

extension _FilterKeyL10n on _FilterKey {
  String label(AppLocalizations l10n) {
    switch (this) {
      case _FilterKey.all:
        return l10n.deadlinesFilterAll;
      case _FilterKey.soonImportant:
        return l10n.deadlinesFilterSoonImportant;
      case _FilterKey.critical:
        return l10n.deadlinesFilterCritical;
      case _FilterKey.contracts:
        return l10n.deadlinesFilterContracts;
      case _FilterKey.ids:
        return l10n.deadlinesFilterIds;
      case _FilterKey.car:
        return l10n.deadlinesFilterCar;
      case _FilterKey.housing:
        return l10n.deadlinesFilterHousing;
      case _FilterKey.tax:
        return l10n.deadlinesFilterTax;
      case _FilterKey.done:
        return l10n.deadlinesFilterDone;
    }
  }
}

class DeadlinesScreen extends StatefulWidget {
  final void Function(String id) onOpenDetail;
  final VoidCallback onOpenSettings;
  final VoidCallback onAddDeadline;
  final void Function(DeadlineSuggestion suggestion) onAddFromSuggestion;

  const DeadlinesScreen({
    super.key,
    required this.onOpenDetail,
    required this.onOpenSettings,
    required this.onAddDeadline,
    required this.onAddFromSuggestion,
  });

  @override
  State<DeadlinesScreen> createState() => _DeadlinesScreenState();
}

class _DeadlinesScreenState extends State<DeadlinesScreen> {
  _FilterKey _selectedFilter = _FilterKey.all;

  static const List<_FilterKey> _filters = _FilterKey.values;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Consumer<DeadlineProvider>(
      builder: (context, provider, _) {
        final hasAnyDeadlines =
            provider.activeDeadlines.isNotEmpty ||
            provider.completedDeadlines.isNotEmpty;

        // Global empty state: no deadlines at all
        if (!hasAnyDeadlines) {
          return Scaffold(
            appBar: AppBar(
              title: Text(l10n.deadlinesTitle),
              actions: [
                IconButton(
                  icon: const Icon(Icons.settings_outlined),
                  onPressed: widget.onOpenSettings,
                ),
              ],
            ),
            body: _buildGlobalEmptyState(context),
          );
        }

        final deadlines = _getFilteredDeadlines(provider);

        return Scaffold(
          appBar: AppBar(
            title: Text(l10n.deadlinesTitle),
            actions: [
              IconButton(
                icon: const Icon(Icons.settings_outlined),
                onPressed: widget.onOpenSettings,
              ),
            ],
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  l10n.deadlinesSubtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.mutedOf(context),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _filters.length,
                  separatorBuilder: (_, a) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final filter = _filters[index];
                    final isSelected = filter == _selectedFilter;
                    return FilterChip(
                      label: Text(filter.label(l10n)),
                      selected: isSelected,
                      onSelected: (_) =>
                          setState(() => _selectedFilter = filter),
                      backgroundColor: AppColors.cardOf(context),
                      selectedColor: AppColors.primaryLightOf(context),
                      checkmarkColor: AppColors.primaryOf(context),
                      labelStyle: TextStyle(
                        color: isSelected
                            ? AppColors.primaryOf(context)
                            : AppColors.mutedOf(context),
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w400,
                        fontSize: 13,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: isSelected
                              ? AppColors.primaryOf(context)
                              : AppColors.dividerOf(context),
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      showCheckmark: false,
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: deadlines.isEmpty
                    ? EmptyState(
                        icon: Icons.check_circle_outline,
                        headline: _selectedFilter == _FilterKey.done
                            ? l10n.deadlinesEmptyDoneTitle
                            : l10n.deadlinesEmptyCategoryTitle,
                        subline: _selectedFilter == _FilterKey.done
                            ? l10n.deadlinesEmptyDoneSubtitle
                            : l10n.deadlinesEmptyCategorySubtitle,
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: deadlines.length + 1,
                        separatorBuilder: (_, a) =>
                            const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          if (index == deadlines.length) {
                            return const SizedBox(height: 80);
                          }
                          final deadline = deadlines[index];
                          return FadeSlideIn(
                            index: index,
                            child: DeadlineCard(
                              deadline: deadline,
                              onTap: () => widget.onOpenDetail(deadline.id),
                              onComplete: () => _completeDeadline(context, deadline),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGlobalEmptyState(BuildContext context) {
    final l10n = context.l10n;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          const SizedBox(height: 24),
          Icon(
            Icons.list_alt_outlined,
            size: 64,
            color: AppColors.mutedOf(context).withValues(alpha: 0.4),
          ),
          const SizedBox(height: 24),
          Text(
            l10n.emptyStateNoDeadlinesTitle,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.textOf(context),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            l10n.emptyStateNoDeadlinesSubtitle,
            style: TextStyle(
              fontSize: 15,
              color: AppColors.mutedOf(context),
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: widget.onAddDeadline,
              child: Text(l10n.commonAddFirstDeadline),
            ),
          ),
          const SizedBox(height: 32),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              l10n.commonFrequentDeadlines,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.textOf(context),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: DeadlineSuggestion.defaults.map((s) {
              return Material(
                color: AppColors.cardOf(context),
                borderRadius: BorderRadius.circular(24),
                child: InkWell(
                  onTap: () => widget.onAddFromSuggestion(s),
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppColors.dividerOf(context)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(s.icon, size: 16, color: AppColors.primaryOf(context)),
                        const SizedBox(width: 6),
                        Text(
                          s.key.label(l10n),
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textOf(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 80),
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

  List _getFilteredDeadlines(DeadlineProvider provider) {
    switch (_selectedFilter) {
      case _FilterKey.soonImportant:
        return provider.soonImportantDeadlines;
      case _FilterKey.critical:
        return provider.criticalDeadlines;
      case _FilterKey.contracts:
        return provider.activeDeadlines
            .where((d) =>
                d.category == DeadlineCategory.handyInternet ||
                d.category == DeadlineCategory.stromGas ||
                d.category == DeadlineCategory.versicherung)
            .toList();
      case _FilterKey.ids:
        return provider.filterByCategory(DeadlineCategory.ausweisPass);
      case _FilterKey.car:
        return provider.filterByCategory(DeadlineCategory.autoTuev);
      case _FilterKey.housing:
        return provider.filterByCategory(DeadlineCategory.wohnungMiete);
      case _FilterKey.tax:
        return provider.filterByCategory(DeadlineCategory.steuer);
      case _FilterKey.done:
        return provider.completedDeadlines;
      case _FilterKey.all:
        return provider.activeDeadlines;
    }
  }
}
