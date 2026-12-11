import 'package:flutter/material.dart';

enum DeadlineCategory {
  handyInternet('Handy & Internet', Icons.smartphone, Color(0xFF6366F1)),
  stromGas('Strom & Gas', Icons.bolt, Color(0xFFF97316)),
  versicherung('Versicherung', Icons.shield_outlined, Color(0xFF3B82F6)),
  ausweisPass('Ausweis & Pass', Icons.badge_outlined, Color(0xFF8B5CF6)),
  autoTuev('Auto & TÜV', Icons.directions_car_outlined, Color(0xFF06B6D4)),
  wohnungMiete('Wohnung & Miete', Icons.home_outlined, Color(0xFFF43F5E)),
  steuer('Steuer', Icons.receipt_long_outlined, Color(0xFF10B981)),
  schuleKita('Schule & Kita', Icons.school_outlined, Color(0xFFEAB308)),
  gesundheit('Gesundheit', Icons.favorite_outline, Color(0xFFEC4899)),
  fitnessWellness('Fitness & Wellness', Icons.fitness_center_outlined, Color(0xFF84CC16)),
  sonstiges('Sonstiges', Icons.more_horiz, Color(0xFF64748B));

  final String label;
  final IconData icon;

  /// Accent color used to visually distinguish categories in chips and lists.
  final Color color;

  const DeadlineCategory(this.label, this.icon, this.color);

  static DeadlineCategory fromString(String value) {
    return DeadlineCategory.values.firstWhere(
      (e) => e.name == value,
      orElse: () => DeadlineCategory.sonstiges,
    );
  }
}
