import 'dart:ui' as ui;
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Language codes FristFix ships translations for.
const List<String> kSupportedLocaleCodes = ['de', 'en', 'es'];

/// SharedPreferences key the user's chosen app language is stored under.
/// Shared between [LocaleProvider] (foreground) and background isolates
/// (notification scheduling), so both agree on the same language.
const String kLocalePrefsKey = 'app_locale';

/// Resolves the language to use for text generated outside the widget tree
/// (scheduled notifications, background isolate tasks): the user's explicit
/// choice if one was saved, otherwise the device's system language, falling
/// back to German if neither is one FristFix supports.
Future<Locale> resolvePersistedOrSystemLocale() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(kLocalePrefsKey);
    if (saved != null && kSupportedLocaleCodes.contains(saved)) {
      return Locale(saved);
    }
  } catch (_) {
    // SharedPreferences unavailable – fall through to system/default.
  }

  try {
    final systemCode =
        ui.PlatformDispatcher.instance.locale.languageCode.toLowerCase();
    if (kSupportedLocaleCodes.contains(systemCode)) {
      return Locale(systemCode);
    }
  } catch (_) {
    // System locale unavailable – fall through to default.
  }

  return const Locale('de');
}

/// Maps a language code to the full locale tag some packages (table_calendar,
/// intl's DateFormat) expect, e.g. 'de' -> 'de_DE'.
String fullLocaleTag(String languageCode) {
  switch (languageCode) {
    case 'en':
      return 'en_US';
    case 'es':
      return 'es_ES';
    default:
      return 'de_DE';
  }
}
