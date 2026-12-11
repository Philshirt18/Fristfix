import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

enum DeadlineType {
  kuendigungsfrist(Icons.cancel_outlined, 'assets/images/icons/kuendigungsfrist.png'),
  ablaufdatum(Icons.event_outlined, 'assets/images/icons/ablaufdatum.png'),
  termin(Icons.schedule_outlined, 'assets/images/icons/termin.png'),
  gesundheitFitness(Icons.fitness_center_outlined, 'assets/images/icons/gesundheit_fitness.png'),
  geburtstag(Icons.cake_outlined, 'assets/images/icons/geburtstag.png'),
  eigeneErinnerung(Icons.notifications_outlined, 'assets/images/icons/eigene_erinnerung.png');

  final IconData icon; // Fallback
  final String imagePath;

  const DeadlineType(this.icon, this.imagePath);

  static DeadlineType fromString(String value) {
    if (value == 'wichtigerTermin') return DeadlineType.termin;
    return DeadlineType.values.firstWhere(
      (e) => e.name == value,
      orElse: () => DeadlineType.eigeneErinnerung,
    );
  }
}

extension DeadlineTypeL10n on DeadlineType {
  String label(AppLocalizations l10n) {
    switch (this) {
      case DeadlineType.kuendigungsfrist:
        return l10n.typeKuendigungsfristLabel;
      case DeadlineType.ablaufdatum:
        return l10n.typeAblaufdatumLabel;
      case DeadlineType.termin:
        return l10n.typeTerminLabel;
      case DeadlineType.gesundheitFitness:
        return l10n.typeGesundheitFitnessLabel;
      case DeadlineType.geburtstag:
        return l10n.typeGeburtstagLabel;
      case DeadlineType.eigeneErinnerung:
        return l10n.typeEigeneErinnerungLabel;
    }
  }

  String description(AppLocalizations l10n) {
    switch (this) {
      case DeadlineType.kuendigungsfrist:
        return l10n.typeKuendigungsfristDescription;
      case DeadlineType.ablaufdatum:
        return l10n.typeAblaufdatumDescription;
      case DeadlineType.termin:
        return l10n.typeTerminDescription;
      case DeadlineType.gesundheitFitness:
        return l10n.typeGesundheitFitnessDescription;
      case DeadlineType.geburtstag:
        return l10n.typeGeburtstagDescription;
      case DeadlineType.eigeneErinnerung:
        return l10n.typeEigeneErinnerungDescription;
    }
  }
}
