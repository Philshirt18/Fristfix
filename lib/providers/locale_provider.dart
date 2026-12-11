import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/app_localizations.dart';
import '../utils/locale_utils.dart';

/// Manages the app's display language (German/English/Spanish, or "follow
/// system") with persistence, shared with background notification code via
/// the same SharedPreferences key ([kLocalePrefsKey]).
class LocaleProvider extends ChangeNotifier {
  /// Null means "follow the system language" (falling back to German if the
  /// system language isn't one FristFix supports).
  Locale? _locale;

  LocaleProvider();

  Locale? get locale => _locale;

  Future<void> loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(kLocalePrefsKey);
    _locale = (saved != null && kSupportedLocaleCodes.contains(saved))
        ? Locale(saved)
        : null;
    notifyListeners();
  }

  Future<void> setLocale(Locale? locale) async {
    _locale = locale;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    if (locale == null) {
      await prefs.remove(kLocalePrefsKey);
    } else {
      await prefs.setString(kLocalePrefsKey, locale.languageCode);
    }
  }

  String languageLabel(AppLocalizations l10n) {
    switch (_locale?.languageCode) {
      case 'de':
        return l10n.settingsLanguageDe;
      case 'en':
        return l10n.settingsLanguageEn;
      case 'es':
        return l10n.settingsLanguageEs;
      default:
        return l10n.settingsLanguageSystem;
    }
  }
}
