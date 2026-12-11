import 'package:flutter/material.dart';
import 'deadline_type.dart';
import 'deadline_category.dart';

class DeadlineSuggestion {
  final String label;
  final DeadlineType type;
  final DeadlineCategory category;
  final IconData icon;

  const DeadlineSuggestion({
    required this.label,
    required this.type,
    required this.category,
    required this.icon,
  });

  static const List<DeadlineSuggestion> defaults = [
    DeadlineSuggestion(
      label: 'Handyvertrag',
      type: DeadlineType.kuendigungsfrist,
      category: DeadlineCategory.handyInternet,
      icon: Icons.smartphone,
    ),
    DeadlineSuggestion(
      label: 'Ausweis',
      type: DeadlineType.ablaufdatum,
      category: DeadlineCategory.ausweisPass,
      icon: Icons.badge_outlined,
    ),
    DeadlineSuggestion(
      label: 'TÜV',
      type: DeadlineType.ablaufdatum,
      category: DeadlineCategory.autoTuev,
      icon: Icons.directions_car_outlined,
    ),
    DeadlineSuggestion(
      label: 'Versicherung',
      type: DeadlineType.kuendigungsfrist,
      category: DeadlineCategory.versicherung,
      icon: Icons.shield_outlined,
    ),
    DeadlineSuggestion(
      label: 'Steuer',
      type: DeadlineType.termin,
      category: DeadlineCategory.steuer,
      icon: Icons.receipt_long_outlined,
    ),
    DeadlineSuggestion(
      label: 'Stromvertrag',
      type: DeadlineType.kuendigungsfrist,
      category: DeadlineCategory.stromGas,
      icon: Icons.bolt,
    ),
    DeadlineSuggestion(
      label: 'Reisepass',
      type: DeadlineType.ablaufdatum,
      category: DeadlineCategory.ausweisPass,
      icon: Icons.card_travel_outlined,
    ),
    DeadlineSuggestion(
      label: 'Führerschein',
      type: DeadlineType.ablaufdatum,
      category: DeadlineCategory.ausweisPass,
      icon: Icons.directions_car_filled_outlined,
    ),
    DeadlineSuggestion(
      label: 'Mietvertrag',
      type: DeadlineType.kuendigungsfrist,
      category: DeadlineCategory.wohnungMiete,
      icon: Icons.home_outlined,
    ),
    DeadlineSuggestion(
      label: 'Fitnessstudio',
      type: DeadlineType.kuendigungsfrist,
      category: DeadlineCategory.fitnessWellness,
      icon: Icons.fitness_center_outlined,
    ),
    DeadlineSuggestion(
      label: 'Streaming-Abo',
      type: DeadlineType.kuendigungsfrist,
      category: DeadlineCategory.sonstiges,
      icon: Icons.play_circle_outline,
    ),
    DeadlineSuggestion(
      label: 'Kita-Anmeldung',
      type: DeadlineType.termin,
      category: DeadlineCategory.schuleKita,
      icon: Icons.child_care_outlined,
    ),
    DeadlineSuggestion(
      label: 'Vorsorgetermin',
      type: DeadlineType.termin,
      category: DeadlineCategory.gesundheit,
      icon: Icons.medical_services_outlined,
    ),
    DeadlineSuggestion(
      label: 'Garantie',
      type: DeadlineType.ablaufdatum,
      category: DeadlineCategory.sonstiges,
      icon: Icons.verified_outlined,
    ),
  ];
}
