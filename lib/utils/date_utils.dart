import 'package:intl/intl.dart';
import '../l10n/app_localizations.dart';
import 'locale_utils.dart';

class AppDateUtils {
  AppDateUtils._();

  static final DateFormat _dateFormat = DateFormat('dd.MM.yyyy');

  static String formatDate(DateTime date) => _dateFormat.format(date);

  static String formatMonthYear(DateTime date, String languageCode) =>
      DateFormat('MMMM yyyy', fullLocaleTag(languageCode)).format(date);

  static int daysUntil(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(date.year, date.month, date.day);
    return target.difference(today).inDays;
  }

  static String daysRemainingText(DateTime date, AppLocalizations l10n) {
    final days = daysUntil(date);
    if (days < 0) return l10n.daysRemainingOverdue(-days);
    if (days == 0) return l10n.daysRemainingToday;
    return l10n.daysRemainingFuture(days);
  }

  static String reminderText(List<int> reminders, AppLocalizations l10n) {
    if (reminders.isEmpty) return l10n.remindersNone;
    final sorted = [...reminders]..sort((a, b) => b.compareTo(a));
    final parts = sorted.map((d) {
      if (d >= 30 && d % 30 == 0) {
        final months = d ~/ 30;
        return '$months ${l10n.recurrenceUnitMonths(months)}';
      }
      return '$d ${l10n.recurrenceUnitDays(d)}';
    });
    return l10n.remindersSummary(parts.join(' / '));
  }
}
