import 'package:flutter/material.dart';
import 'deadline_type.dart';
import 'deadline_category.dart';
import '../l10n/app_localizations.dart';

enum SuggestionKey {
  handyvertrag,
  ausweis,
  tuev,
  versicherung,
  steuer,
  stromvertrag,
  reisepass,
  fuehrerschein,
  mietvertrag,
  fitnessstudio,
  streamingAbo,
  kitaAnmeldung,
  vorsorgetermin,
  garantie,
}

extension SuggestionKeyL10n on SuggestionKey {
  String label(AppLocalizations l10n) {
    switch (this) {
      case SuggestionKey.handyvertrag:
        return l10n.suggestionHandyvertrag;
      case SuggestionKey.ausweis:
        return l10n.suggestionAusweis;
      case SuggestionKey.tuev:
        return l10n.suggestionTuev;
      case SuggestionKey.versicherung:
        return l10n.suggestionVersicherung;
      case SuggestionKey.steuer:
        return l10n.suggestionSteuer;
      case SuggestionKey.stromvertrag:
        return l10n.suggestionStromvertrag;
      case SuggestionKey.reisepass:
        return l10n.suggestionReisepass;
      case SuggestionKey.fuehrerschein:
        return l10n.suggestionFuehrerschein;
      case SuggestionKey.mietvertrag:
        return l10n.suggestionMietvertrag;
      case SuggestionKey.fitnessstudio:
        return l10n.suggestionFitnessstudio;
      case SuggestionKey.streamingAbo:
        return l10n.suggestionStreamingAbo;
      case SuggestionKey.kitaAnmeldung:
        return l10n.suggestionKitaAnmeldung;
      case SuggestionKey.vorsorgetermin:
        return l10n.suggestionVorsorgetermin;
      case SuggestionKey.garantie:
        return l10n.suggestionGarantie;
    }
  }
}

class DeadlineSuggestion {
  final SuggestionKey key;
  final DeadlineType type;
  final DeadlineCategory category;
  final IconData icon;

  const DeadlineSuggestion({
    required this.key,
    required this.type,
    required this.category,
    required this.icon,
  });

  static const List<DeadlineSuggestion> defaults = [
    DeadlineSuggestion(
      key: SuggestionKey.handyvertrag,
      type: DeadlineType.kuendigungsfrist,
      category: DeadlineCategory.handyInternet,
      icon: Icons.smartphone,
    ),
    DeadlineSuggestion(
      key: SuggestionKey.ausweis,
      type: DeadlineType.ablaufdatum,
      category: DeadlineCategory.ausweisPass,
      icon: Icons.badge_outlined,
    ),
    DeadlineSuggestion(
      key: SuggestionKey.tuev,
      type: DeadlineType.ablaufdatum,
      category: DeadlineCategory.autoTuev,
      icon: Icons.directions_car_outlined,
    ),
    DeadlineSuggestion(
      key: SuggestionKey.versicherung,
      type: DeadlineType.kuendigungsfrist,
      category: DeadlineCategory.versicherung,
      icon: Icons.shield_outlined,
    ),
    DeadlineSuggestion(
      key: SuggestionKey.steuer,
      type: DeadlineType.termin,
      category: DeadlineCategory.steuer,
      icon: Icons.receipt_long_outlined,
    ),
    DeadlineSuggestion(
      key: SuggestionKey.stromvertrag,
      type: DeadlineType.kuendigungsfrist,
      category: DeadlineCategory.stromGas,
      icon: Icons.bolt,
    ),
    DeadlineSuggestion(
      key: SuggestionKey.reisepass,
      type: DeadlineType.ablaufdatum,
      category: DeadlineCategory.ausweisPass,
      icon: Icons.card_travel_outlined,
    ),
    DeadlineSuggestion(
      key: SuggestionKey.fuehrerschein,
      type: DeadlineType.ablaufdatum,
      category: DeadlineCategory.ausweisPass,
      icon: Icons.directions_car_filled_outlined,
    ),
    DeadlineSuggestion(
      key: SuggestionKey.mietvertrag,
      type: DeadlineType.kuendigungsfrist,
      category: DeadlineCategory.wohnungMiete,
      icon: Icons.home_outlined,
    ),
    DeadlineSuggestion(
      key: SuggestionKey.fitnessstudio,
      type: DeadlineType.kuendigungsfrist,
      category: DeadlineCategory.fitnessWellness,
      icon: Icons.fitness_center_outlined,
    ),
    DeadlineSuggestion(
      key: SuggestionKey.streamingAbo,
      type: DeadlineType.kuendigungsfrist,
      category: DeadlineCategory.sonstiges,
      icon: Icons.play_circle_outline,
    ),
    DeadlineSuggestion(
      key: SuggestionKey.kitaAnmeldung,
      type: DeadlineType.termin,
      category: DeadlineCategory.schuleKita,
      icon: Icons.child_care_outlined,
    ),
    DeadlineSuggestion(
      key: SuggestionKey.vorsorgetermin,
      type: DeadlineType.termin,
      category: DeadlineCategory.gesundheit,
      icon: Icons.medical_services_outlined,
    ),
    DeadlineSuggestion(
      key: SuggestionKey.garantie,
      type: DeadlineType.ablaufdatum,
      category: DeadlineCategory.sonstiges,
      icon: Icons.verified_outlined,
    ),
  ];
}
