import '../l10n/app_localizations.dart';

/// Recurrence types for deadlines.
enum RecurrenceType {
  none,
  weekly,
  monthly,
  halfYearly,
  yearly,
  custom;

  static RecurrenceType fromString(String value) {
    return RecurrenceType.values.firstWhere(
      (e) => e.name == value,
      orElse: () => RecurrenceType.none,
    );
  }
}

extension RecurrenceTypeL10n on RecurrenceType {
  String label(AppLocalizations l10n) {
    switch (this) {
      case RecurrenceType.none:
        return l10n.recurrenceNone;
      case RecurrenceType.weekly:
        return l10n.recurrenceWeekly;
      case RecurrenceType.monthly:
        return l10n.recurrenceMonthly;
      case RecurrenceType.halfYearly:
        return l10n.recurrenceHalfYearly;
      case RecurrenceType.yearly:
        return l10n.recurrenceYearly;
      case RecurrenceType.custom:
        return l10n.recurrenceCustom;
    }
  }
}

/// Unit for custom recurrence intervals.
enum RecurrenceUnit {
  days,
  weeks,
  months,
  years;

  static RecurrenceUnit fromString(String value) {
    return RecurrenceUnit.values.firstWhere(
      (e) => e.name == value,
      orElse: () => RecurrenceUnit.days,
    );
  }
}

extension RecurrenceUnitL10n on RecurrenceUnit {
  String label(AppLocalizations l10n, int count) {
    switch (this) {
      case RecurrenceUnit.days:
        return l10n.recurrenceUnitDays(count);
      case RecurrenceUnit.weeks:
        return l10n.recurrenceUnitWeeks(count);
      case RecurrenceUnit.months:
        return l10n.recurrenceUnitMonths(count);
      case RecurrenceUnit.years:
        return l10n.recurrenceUnitYears(count);
    }
  }
}

/// Custom recurrence rule (e.g. every 3 months).
class CustomRecurrence {
  final int interval;
  final RecurrenceUnit unit;

  const CustomRecurrence({
    required this.interval,
    required this.unit,
  });

  String label(AppLocalizations l10n) =>
      l10n.recurrenceCustomLabel(interval, unit.label(l10n, interval));

  Map<String, dynamic> toJson() => {
        'interval': interval,
        'unit': unit.name,
      };

  factory CustomRecurrence.fromJson(Map<String, dynamic> json) {
    return CustomRecurrence(
      interval: json['interval'] as int,
      unit: RecurrenceUnit.fromString(json['unit'] as String),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CustomRecurrence &&
          interval == other.interval &&
          unit == other.unit;

  @override
  int get hashCode => Object.hash(interval, unit);
}
