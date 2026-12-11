import 'package:add_2_calendar/add_2_calendar.dart';
import '../models/deadline.dart';
import '../models/deadline_type.dart';
import '../l10n/app_localizations.dart';

/// Exports a [Deadline] to the device's native calendar app.
class CalendarExportUtils {
  static Future<bool> addToDeviceCalendar(
      Deadline deadline, AppLocalizations l10n) {
    final dueDate = deadline.effectiveDueDate;
    final startDate = DateTime(dueDate.year, dueDate.month, dueDate.day);

    final descriptionParts = <String>[
      deadline.type.label(l10n),
      if (deadline.provider != null && deadline.provider!.isNotEmpty)
        l10n.calendarExportDescriptionProvider(deadline.provider!),
      if (deadline.notes != null && deadline.notes!.isNotEmpty)
        deadline.notes!,
      l10n.calendarExportDescriptionFooter,
    ];

    final event = Event(
      title: deadline.title,
      description: descriptionParts.join('\n'),
      location: deadline.provider ?? '',
      startDate: startDate,
      endDate: startDate.add(const Duration(days: 1)),
      allDay: true,
      iosParams: const IOSParams(reminder: Duration(hours: 9)),
    );

    return Add2Calendar.addEvent2Cal(event);
  }
}
