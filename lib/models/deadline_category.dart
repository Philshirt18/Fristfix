import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

enum DeadlineCategory {
  handyInternet(Icons.smartphone, Color(0xFF6366F1)),
  stromGas(Icons.bolt, Color(0xFFF97316)),
  versicherung(Icons.shield_outlined, Color(0xFF3B82F6)),
  ausweisPass(Icons.badge_outlined, Color(0xFF8B5CF6)),
  autoTuev(Icons.directions_car_outlined, Color(0xFF06B6D4)),
  wohnungMiete(Icons.home_outlined, Color(0xFFF43F5E)),
  steuer(Icons.receipt_long_outlined, Color(0xFF10B981)),
  schuleKita(Icons.school_outlined, Color(0xFFEAB308)),
  gesundheit(Icons.favorite_outline, Color(0xFFEC4899)),
  fitnessWellness(Icons.fitness_center_outlined, Color(0xFF84CC16)),
  sonstiges(Icons.more_horiz, Color(0xFF64748B));

  final IconData icon;

  /// Accent color used to visually distinguish categories in chips and lists.
  final Color color;

  const DeadlineCategory(this.icon, this.color);

  static DeadlineCategory fromString(String value) {
    return DeadlineCategory.values.firstWhere(
      (e) => e.name == value,
      orElse: () => DeadlineCategory.sonstiges,
    );
  }
}

extension DeadlineCategoryL10n on DeadlineCategory {
  String label(AppLocalizations l10n) {
    switch (this) {
      case DeadlineCategory.handyInternet:
        return l10n.categoryHandyInternet;
      case DeadlineCategory.stromGas:
        return l10n.categoryStromGas;
      case DeadlineCategory.versicherung:
        return l10n.categoryVersicherung;
      case DeadlineCategory.ausweisPass:
        return l10n.categoryAusweisPass;
      case DeadlineCategory.autoTuev:
        return l10n.categoryAutoTuev;
      case DeadlineCategory.wohnungMiete:
        return l10n.categoryWohnungMiete;
      case DeadlineCategory.steuer:
        return l10n.categorySteuer;
      case DeadlineCategory.schuleKita:
        return l10n.categorySchuleKita;
      case DeadlineCategory.gesundheit:
        return l10n.categoryGesundheit;
      case DeadlineCategory.fitnessWellness:
        return l10n.categoryFitnessWellness;
      case DeadlineCategory.sonstiges:
        return l10n.categorySonstiges;
    }
  }
}
