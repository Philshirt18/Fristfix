import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:flutter_timezone/flutter_timezone.dart';
import '../models/deadline.dart';
import '../models/deadline_type.dart';
import '../models/reminder.dart';
import '../services/recurrence_service.dart';
import '../l10n/app_localizations.dart';
import '../utils/locale_utils.dart';

/// Handles local notifications for deadline reminders.
/// Supports both legacy (days-before) and new flexible reminders.
class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  final RecurrenceService _recurrenceService = const RecurrenceService();

  bool _initialized = false;
  bool _permissionGranted = false;

  bool get permissionGranted => _permissionGranted;
  bool get isInitialized => _initialized;

  /// Initialize the notification plugin and timezone data.
  /// Call once at app startup.
  Future<void> initialize() async {
    if (kIsWeb) {
      // Local notifications not supported on web
      _initialized = false;
      return;
    }

    // Initialize timezone
    tz_data.initializeTimeZones();
    try {
      final timezoneName = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(timezoneName));
    } catch (_) {
      tz.setLocalLocation(tz.getLocation('Europe/Berlin'));
    }

    // Initialize plugin
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _plugin.initialize(
      settings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    _initialized = true;
  }

  /// Request notification permission from the user.
  Future<bool> requestPermission() async {
    if (!_initialized) return false;

    // Android 13+ requires explicit permission
    final androidPlugin =
        _plugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin != null) {
      final granted = await androidPlugin.requestNotificationsPermission();
      _permissionGranted = granted ?? true;
    }

    // iOS
    final iosPlugin =
        _plugin.resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>();
    if (iosPlugin != null) {
      final granted = await iosPlugin.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
      _permissionGranted = granted ?? false;
    }

    // If neither platform-specific check ran, assume granted
    if (androidPlugin == null && iosPlugin == null) {
      _permissionGranted = true;
    }

    return _permissionGranted;
  }

  /// Schedule reminders for a deadline using the new flexible reminder system.
  /// Falls back to legacy days-before if no flexible reminders are set.
  Future<void> scheduleDeadlineReminders(Deadline deadline) async {
    if (!_initialized || !_permissionGranted) return;
    if (deadline.isCompleted || deadline.isArchived) return;

    final locale = await resolvePersistedOrSystemLocale();
    final l10n = lookupAppLocalizations(locale);

    final reminderDates = _recurrenceService.calculateReminderDates(deadline);

    for (int i = 0; i < reminderDates.length; i++) {
      final scheduledDate = reminderDates[i];
      if (scheduledDate.isBefore(DateTime.now())) continue;

      final id = _notificationIdForIndex(deadline.id, i);
      final title = deadline.title;
      final body = _buildBodyFromReminder(
        l10n,
        deadline,
        deadline.effectiveReminders[i],
      );

      await _scheduleNotification(
        id: id,
        title: title,
        body: body,
        scheduledDate: scheduledDate,
        l10n: l10n,
      );
    }

    // Also schedule a notification on the due date itself.
    // For recurring deadlines, use the next future due date.
    final effectiveDueDate = deadline.isRecurring
        ? _recurrenceService.calculateNextFutureOccurrence(deadline)
        : deadline.dueDate;
    final dueDateTime = DateTime(
      effectiveDueDate.year,
      effectiveDueDate.month,
      effectiveDueDate.day,
      9,
      0,
    );
    if (dueDateTime.isAfter(DateTime.now())) {
      await _scheduleNotification(
        id: _notificationIdForIndex(deadline.id, 999),
        title: deadline.title,
        body: _dueDateBody(l10n, deadline),
        scheduledDate: dueDateTime,
        l10n: l10n,
      );
    }
  }

  /// Cancel all reminders for a specific deadline.
  Future<void> cancelAllRemindersForDeadline(Deadline deadline) async {
    if (!_initialized) return;

    // Cancel flexible reminders (indices 0..max)
    for (int i = 0; i < 20; i++) {
      await _plugin.cancel(_notificationIdForIndex(deadline.id, i));
    }
    // Cancel due-date notification
    await _plugin.cancel(_notificationIdForIndex(deadline.id, 999));

    // Also cancel legacy format notifications
    for (final daysBefore in deadline.reminders) {
      await _plugin.cancel(_legacyNotificationId(deadline.id, daysBefore));
    }
    await _plugin.cancel(_legacyNotificationId(deadline.id, 0));
  }

  /// Cancel a single reminder.
  Future<void> cancelReminder(int notificationId) async {
    if (!_initialized) return;
    await _plugin.cancel(notificationId);
  }

  /// Cancel all notifications.
  Future<void> cancelAll() async {
    if (!_initialized) return;
    await _plugin.cancelAll();
  }

  /// Get count of pending notifications (for debugging).
  Future<int> pendingCount() async {
    if (!_initialized) return 0;
    final pending = await _plugin.pendingNotificationRequests();
    return pending.length;
  }

  /// Send a test notification immediately (for debugging).
  Future<void> sendTestNotification() async {
    if (!_initialized) return;

    final locale = await resolvePersistedOrSystemLocale();
    final l10n = lookupAppLocalizations(locale);

    final androidDetails = AndroidNotificationDetails(
      'deadline_reminders',
      l10n.notificationChannelName,
      channelDescription: l10n.notificationChannelDescription,
      importance: Importance.high,
      priority: Priority.high,
    );
    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );
    final details =
        NotificationDetails(android: androidDetails, iOS: iosDetails);

    await _plugin.show(
      99999,
      l10n.notificationTestTitle,
      l10n.notificationTestBody,
      details,
    );
  }

  // --- Private helpers ---

  int _notificationIdForIndex(String deadlineId, int index) {
    return '${deadlineId}_idx_$index'.hashCode.abs() % 2147483647;
  }

  int _legacyNotificationId(String deadlineId, int daysBefore) {
    return '${deadlineId}_$daysBefore'.hashCode.abs() % 2147483647;
  }

  String _buildBodyFromReminder(AppLocalizations l10n, Deadline deadline, Reminder reminder) {
    final typeLabel = deadline.type.label(l10n);
    final label = reminder.label(l10n);

    if (deadline.isRecurring) {
      return l10n.notificationBodyWithRecurrence(typeLabel, label, deadline.recurrenceLabel(l10n));
    }
    return l10n.notificationBody(typeLabel, label);
  }

  String _dueDateBody(AppLocalizations l10n, Deadline deadline) {
    final typeLabel = deadline.type.label(l10n);
    if (deadline.isRecurring) {
      return l10n.notificationDueTodayWithRecurrence(typeLabel, deadline.recurrenceLabel(l10n));
    }
    return l10n.notificationDueToday(typeLabel);
  }

  Future<void> _scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    required AppLocalizations l10n,
  }) async {
    final tzScheduledDate = tz.TZDateTime.from(scheduledDate, tz.local);

    final androidDetails = AndroidNotificationDetails(
      'deadline_reminders',
      l10n.notificationChannelName,
      channelDescription: l10n.notificationChannelDescription,
      importance: Importance.high,
      priority: Priority.high,
      styleInformation: const BigTextStyleInformation(''),
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    final details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _plugin.zonedSchedule(
      id,
      title,
      body,
      tzScheduledDate,
      details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  void _onNotificationTapped(NotificationResponse response) {
    // TODO: Navigate to deadline details when notification is tapped
  }
}
