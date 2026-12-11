import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../l10n/app_localizations.dart';

enum DeadlineStatus {
  imBlick(AppColors.success),
  baldWichtig(AppColors.warning),
  kritisch(AppColors.critical),
  bittePruefen(AppColors.critical),
  erledigt(AppColors.completed);

  final Color color;

  const DeadlineStatus(this.color);
}

extension DeadlineStatusL10n on DeadlineStatus {
  String label(AppLocalizations l10n) {
    switch (this) {
      case DeadlineStatus.imBlick:
        return l10n.statusImBlick;
      case DeadlineStatus.baldWichtig:
        return l10n.statusBaldWichtig;
      case DeadlineStatus.kritisch:
        return l10n.statusKritisch;
      case DeadlineStatus.bittePruefen:
        return l10n.statusBittePruefen;
      case DeadlineStatus.erledigt:
        return l10n.statusErledigt;
    }
  }
}
