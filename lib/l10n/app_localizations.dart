import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In de, this message translates to:
  /// **'FristFix'**
  String get appTitle;

  /// No description provided for @commonCancel.
  ///
  /// In de, this message translates to:
  /// **'Abbrechen'**
  String get commonCancel;

  /// No description provided for @commonLater.
  ///
  /// In de, this message translates to:
  /// **'Später'**
  String get commonLater;

  /// No description provided for @commonBack.
  ///
  /// In de, this message translates to:
  /// **'Zurück'**
  String get commonBack;

  /// No description provided for @commonNext.
  ///
  /// In de, this message translates to:
  /// **'Weiter'**
  String get commonNext;

  /// No description provided for @commonDelete.
  ///
  /// In de, this message translates to:
  /// **'Löschen'**
  String get commonDelete;

  /// No description provided for @commonNone.
  ///
  /// In de, this message translates to:
  /// **'Keine'**
  String get commonNone;

  /// No description provided for @emptyStateNoDeadlinesTitle.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Fristen gespeichert'**
  String get emptyStateNoDeadlinesTitle;

  /// No description provided for @emptyStateNoDeadlinesSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Speichere deine erste Frist und FristFix erinnert dich rechtzeitig.'**
  String get emptyStateNoDeadlinesSubtitle;

  /// No description provided for @commonAddFirstDeadline.
  ///
  /// In de, this message translates to:
  /// **'Erste Frist hinzufügen'**
  String get commonAddFirstDeadline;

  /// No description provided for @commonFrequentDeadlines.
  ///
  /// In de, this message translates to:
  /// **'Häufige Fristen'**
  String get commonFrequentDeadlines;

  /// No description provided for @snackbarCompletedArchived.
  ///
  /// In de, this message translates to:
  /// **'Erledigt. Diese Frist wurde archiviert.'**
  String get snackbarCompletedArchived;

  /// No description provided for @snackbarCompletedRecurring.
  ///
  /// In de, this message translates to:
  /// **'Erledigt. Nächste Frist wurde erstellt.'**
  String get snackbarCompletedRecurring;

  /// No description provided for @categoryHandyInternet.
  ///
  /// In de, this message translates to:
  /// **'Handy & Internet'**
  String get categoryHandyInternet;

  /// No description provided for @categoryStromGas.
  ///
  /// In de, this message translates to:
  /// **'Strom & Gas'**
  String get categoryStromGas;

  /// No description provided for @categoryVersicherung.
  ///
  /// In de, this message translates to:
  /// **'Versicherung'**
  String get categoryVersicherung;

  /// No description provided for @categoryAusweisPass.
  ///
  /// In de, this message translates to:
  /// **'Ausweis & Pass'**
  String get categoryAusweisPass;

  /// No description provided for @categoryAutoTuev.
  ///
  /// In de, this message translates to:
  /// **'Auto & TÜV'**
  String get categoryAutoTuev;

  /// No description provided for @categoryWohnungMiete.
  ///
  /// In de, this message translates to:
  /// **'Wohnung & Miete'**
  String get categoryWohnungMiete;

  /// No description provided for @categorySteuer.
  ///
  /// In de, this message translates to:
  /// **'Steuer'**
  String get categorySteuer;

  /// No description provided for @categorySchuleKita.
  ///
  /// In de, this message translates to:
  /// **'Schule & Kita'**
  String get categorySchuleKita;

  /// No description provided for @categoryGesundheit.
  ///
  /// In de, this message translates to:
  /// **'Gesundheit'**
  String get categoryGesundheit;

  /// No description provided for @categoryFitnessWellness.
  ///
  /// In de, this message translates to:
  /// **'Fitness & Wellness'**
  String get categoryFitnessWellness;

  /// No description provided for @categorySonstiges.
  ///
  /// In de, this message translates to:
  /// **'Sonstiges'**
  String get categorySonstiges;

  /// No description provided for @typeKuendigungsfristLabel.
  ///
  /// In de, this message translates to:
  /// **'Kündigungsfrist'**
  String get typeKuendigungsfristLabel;

  /// No description provided for @typeKuendigungsfristDescription.
  ///
  /// In de, this message translates to:
  /// **'Für Verträge, Abos, Versicherungen'**
  String get typeKuendigungsfristDescription;

  /// No description provided for @typeAblaufdatumLabel.
  ///
  /// In de, this message translates to:
  /// **'Ablaufdatum'**
  String get typeAblaufdatumLabel;

  /// No description provided for @typeAblaufdatumDescription.
  ///
  /// In de, this message translates to:
  /// **'Für Ausweis, Pass, TÜV, Dokumente'**
  String get typeAblaufdatumDescription;

  /// No description provided for @typeTerminLabel.
  ///
  /// In de, this message translates to:
  /// **'Termin'**
  String get typeTerminLabel;

  /// No description provided for @typeTerminDescription.
  ///
  /// In de, this message translates to:
  /// **'Für Arzt, Behörde, Steuer, Schule'**
  String get typeTerminDescription;

  /// No description provided for @typeGesundheitFitnessLabel.
  ///
  /// In de, this message translates to:
  /// **'Gesundheit & Fitness'**
  String get typeGesundheitFitnessLabel;

  /// No description provided for @typeGesundheitFitnessDescription.
  ///
  /// In de, this message translates to:
  /// **'Für Medizin, Gym, Vitamine'**
  String get typeGesundheitFitnessDescription;

  /// No description provided for @typeGeburtstagLabel.
  ///
  /// In de, this message translates to:
  /// **'Geburtstag'**
  String get typeGeburtstagLabel;

  /// No description provided for @typeGeburtstagDescription.
  ///
  /// In de, this message translates to:
  /// **'Für Familie, Freunde, Kollegen'**
  String get typeGeburtstagDescription;

  /// No description provided for @typeEigeneErinnerungLabel.
  ///
  /// In de, this message translates to:
  /// **'Eigene Erinnerung'**
  String get typeEigeneErinnerungLabel;

  /// No description provided for @typeEigeneErinnerungDescription.
  ///
  /// In de, this message translates to:
  /// **'Für alles andere'**
  String get typeEigeneErinnerungDescription;

  /// No description provided for @statusImBlick.
  ///
  /// In de, this message translates to:
  /// **'Im Blick'**
  String get statusImBlick;

  /// No description provided for @statusBaldWichtig.
  ///
  /// In de, this message translates to:
  /// **'Bald wichtig'**
  String get statusBaldWichtig;

  /// No description provided for @statusKritisch.
  ///
  /// In de, this message translates to:
  /// **'Kritisch'**
  String get statusKritisch;

  /// No description provided for @statusBittePruefen.
  ///
  /// In de, this message translates to:
  /// **'Bitte prüfen'**
  String get statusBittePruefen;

  /// No description provided for @statusErledigt.
  ///
  /// In de, this message translates to:
  /// **'Erledigt'**
  String get statusErledigt;

  /// No description provided for @recurrenceNone.
  ///
  /// In de, this message translates to:
  /// **'Keine Wiederholung'**
  String get recurrenceNone;

  /// No description provided for @recurrenceWeekly.
  ///
  /// In de, this message translates to:
  /// **'Wöchentlich'**
  String get recurrenceWeekly;

  /// No description provided for @recurrenceMonthly.
  ///
  /// In de, this message translates to:
  /// **'Monatlich'**
  String get recurrenceMonthly;

  /// No description provided for @recurrenceHalfYearly.
  ///
  /// In de, this message translates to:
  /// **'Halbjährlich'**
  String get recurrenceHalfYearly;

  /// No description provided for @recurrenceYearly.
  ///
  /// In de, this message translates to:
  /// **'Jährlich'**
  String get recurrenceYearly;

  /// No description provided for @recurrenceCustom.
  ///
  /// In de, this message translates to:
  /// **'Benutzerdefiniert'**
  String get recurrenceCustom;

  /// No description provided for @recurrenceUnitDays.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, one{Tag} other{Tage}}'**
  String recurrenceUnitDays(num count);

  /// No description provided for @recurrenceUnitWeeks.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, one{Woche} other{Wochen}}'**
  String recurrenceUnitWeeks(num count);

  /// No description provided for @recurrenceUnitMonths.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, one{Monat} other{Monate}}'**
  String recurrenceUnitMonths(num count);

  /// No description provided for @recurrenceUnitYears.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, one{Jahr} other{Jahre}}'**
  String recurrenceUnitYears(num count);

  /// No description provided for @recurrenceCustomLabel.
  ///
  /// In de, this message translates to:
  /// **'Alle {interval} {unit}'**
  String recurrenceCustomLabel(int interval, String unit);

  /// No description provided for @recurrenceOnce.
  ///
  /// In de, this message translates to:
  /// **'Einmalig'**
  String get recurrenceOnce;

  /// No description provided for @reminderDaysBefore.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, one{1 Tag vorher} other{{count} Tage vorher}}'**
  String reminderDaysBefore(num count);

  /// No description provided for @reminderWeeksBefore.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, one{1 Woche vorher} other{{count} Wochen vorher}}'**
  String reminderWeeksBefore(num count);

  /// No description provided for @reminderMonthsBefore.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, one{1 Monat vorher} other{{count} Monate vorher}}'**
  String reminderMonthsBefore(num count);

  /// No description provided for @reminderHoursBefore.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, one{1 Stunde vorher} other{{count} Stunden vorher}}'**
  String reminderHoursBefore(num count);

  /// No description provided for @reminderMinutesBefore.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, one{1 Minute vorher} other{{count} Minuten vorher}}'**
  String reminderMinutesBefore(num count);

  /// No description provided for @reminderAbsolute.
  ///
  /// In de, this message translates to:
  /// **'Am {day}.{month}. um {time} Uhr'**
  String reminderAbsolute(int day, int month, String time);

  /// No description provided for @reminderUnknown.
  ///
  /// In de, this message translates to:
  /// **'Unbekannt'**
  String get reminderUnknown;

  /// No description provided for @remindersNone.
  ///
  /// In de, this message translates to:
  /// **'Keine Erinnerungen'**
  String get remindersNone;

  /// No description provided for @remindersSummary.
  ///
  /// In de, this message translates to:
  /// **'{parts} vorher'**
  String remindersSummary(String parts);

  /// No description provided for @remindersSelectAny.
  ///
  /// In de, this message translates to:
  /// **'Wähle beliebig viele Erinnerungen.'**
  String get remindersSelectAny;

  /// No description provided for @recurrenceCustomIntervalLabel.
  ///
  /// In de, this message translates to:
  /// **'Benutzerdefiniertes Intervall'**
  String get recurrenceCustomIntervalLabel;

  /// No description provided for @recurrenceEvery.
  ///
  /// In de, this message translates to:
  /// **'Alle'**
  String get recurrenceEvery;

  /// No description provided for @daysRemainingOverdue.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, one{Vor 1 Tag fällig} other{Vor {count} Tagen fällig}}'**
  String daysRemainingOverdue(num count);

  /// No description provided for @daysRemainingToday.
  ///
  /// In de, this message translates to:
  /// **'Heute fällig'**
  String get daysRemainingToday;

  /// No description provided for @daysRemainingFuture.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, one{Noch 1 Tag} other{Noch {count} Tage}}'**
  String daysRemainingFuture(num count);

  /// No description provided for @suggestionHandyvertrag.
  ///
  /// In de, this message translates to:
  /// **'Handyvertrag'**
  String get suggestionHandyvertrag;

  /// No description provided for @suggestionAusweis.
  ///
  /// In de, this message translates to:
  /// **'Ausweis'**
  String get suggestionAusweis;

  /// No description provided for @suggestionTuev.
  ///
  /// In de, this message translates to:
  /// **'TÜV'**
  String get suggestionTuev;

  /// No description provided for @suggestionVersicherung.
  ///
  /// In de, this message translates to:
  /// **'Versicherung'**
  String get suggestionVersicherung;

  /// No description provided for @suggestionSteuer.
  ///
  /// In de, this message translates to:
  /// **'Steuer'**
  String get suggestionSteuer;

  /// No description provided for @suggestionStromvertrag.
  ///
  /// In de, this message translates to:
  /// **'Stromvertrag'**
  String get suggestionStromvertrag;

  /// No description provided for @suggestionReisepass.
  ///
  /// In de, this message translates to:
  /// **'Reisepass'**
  String get suggestionReisepass;

  /// No description provided for @suggestionFuehrerschein.
  ///
  /// In de, this message translates to:
  /// **'Führerschein'**
  String get suggestionFuehrerschein;

  /// No description provided for @suggestionMietvertrag.
  ///
  /// In de, this message translates to:
  /// **'Mietvertrag'**
  String get suggestionMietvertrag;

  /// No description provided for @suggestionFitnessstudio.
  ///
  /// In de, this message translates to:
  /// **'Fitnessstudio'**
  String get suggestionFitnessstudio;

  /// No description provided for @suggestionStreamingAbo.
  ///
  /// In de, this message translates to:
  /// **'Streaming-Abo'**
  String get suggestionStreamingAbo;

  /// No description provided for @suggestionKitaAnmeldung.
  ///
  /// In de, this message translates to:
  /// **'Kita-Anmeldung'**
  String get suggestionKitaAnmeldung;

  /// No description provided for @suggestionVorsorgetermin.
  ///
  /// In de, this message translates to:
  /// **'Vorsorgetermin'**
  String get suggestionVorsorgetermin;

  /// No description provided for @suggestionGarantie.
  ///
  /// In de, this message translates to:
  /// **'Garantie'**
  String get suggestionGarantie;

  /// No description provided for @calendarExportDescriptionProvider.
  ///
  /// In de, this message translates to:
  /// **'Anbieter: {provider}'**
  String calendarExportDescriptionProvider(String provider);

  /// No description provided for @calendarExportDescriptionFooter.
  ///
  /// In de, this message translates to:
  /// **'Erinnerung von FristFix'**
  String get calendarExportDescriptionFooter;

  /// No description provided for @calendarExportAdded.
  ///
  /// In de, this message translates to:
  /// **'Frist wurde zum Kalender hinzugefügt.'**
  String get calendarExportAdded;

  /// No description provided for @calendarExportCancelled.
  ///
  /// In de, this message translates to:
  /// **'Kalender-Export wurde abgebrochen.'**
  String get calendarExportCancelled;

  /// No description provided for @calendarExportUnsupported.
  ///
  /// In de, this message translates to:
  /// **'Kalender-Export wird auf diesem Gerät nicht unterstützt.'**
  String get calendarExportUnsupported;

  /// No description provided for @onboardingValueHeadline.
  ///
  /// In de, this message translates to:
  /// **'Nie wieder wichtige\nFristen verpassen.'**
  String get onboardingValueHeadline;

  /// No description provided for @onboardingValueSubtitle.
  ///
  /// In de, this message translates to:
  /// **'FristFix erinnert dich rechtzeitig an Verträge, Ausweise, Auto, Steuer und Papierkram.'**
  String get onboardingValueSubtitle;

  /// No description provided for @onboardingValueBadge.
  ///
  /// In de, this message translates to:
  /// **'Privat. Werbefrei. Ohne Anbieter-Provisionen.'**
  String get onboardingValueBadge;

  /// No description provided for @onboardingGetStarted.
  ///
  /// In de, this message translates to:
  /// **'Loslegen'**
  String get onboardingGetStarted;

  /// No description provided for @onboardingAhaHeadline.
  ///
  /// In de, this message translates to:
  /// **'Was möchtest du nicht\nmehr vergessen?'**
  String get onboardingAhaHeadline;

  /// No description provided for @onboardingAhaSubtitle.
  ///
  /// In de, this message translates to:
  /// **'FristFix hilft dir bei typischen Fristen im Alltag.'**
  String get onboardingAhaSubtitle;

  /// No description provided for @onboardingAhaPersonalausweis.
  ///
  /// In de, this message translates to:
  /// **'Personalausweis'**
  String get onboardingAhaPersonalausweis;

  /// No description provided for @onboardingAhaReisepass.
  ///
  /// In de, this message translates to:
  /// **'Reisepass'**
  String get onboardingAhaReisepass;

  /// No description provided for @onboardingAhaTuev.
  ///
  /// In de, this message translates to:
  /// **'TÜV'**
  String get onboardingAhaTuev;

  /// No description provided for @onboardingAhaHandyvertrag.
  ///
  /// In de, this message translates to:
  /// **'Handyvertrag'**
  String get onboardingAhaHandyvertrag;

  /// No description provided for @onboardingAhaVersicherung.
  ///
  /// In de, this message translates to:
  /// **'Versicherung'**
  String get onboardingAhaVersicherung;

  /// No description provided for @onboardingAhaSteuertermin.
  ///
  /// In de, this message translates to:
  /// **'Steuertermin'**
  String get onboardingAhaSteuertermin;

  /// No description provided for @onboardingAhaKitaSchule.
  ///
  /// In de, this message translates to:
  /// **'Kita/Schule'**
  String get onboardingAhaKitaSchule;

  /// No description provided for @onboardingAhaGeburtstag.
  ///
  /// In de, this message translates to:
  /// **'Geburtstag'**
  String get onboardingAhaGeburtstag;

  /// No description provided for @onboardingAhaEigeneErinnerung.
  ///
  /// In de, this message translates to:
  /// **'Eigene Erinnerung'**
  String get onboardingAhaEigeneErinnerung;

  /// No description provided for @onboardingAhaFootnote.
  ///
  /// In de, this message translates to:
  /// **'Du kannst später jede Frist selbst eintragen.'**
  String get onboardingAhaFootnote;

  /// No description provided for @onboardingTrustHeadline.
  ///
  /// In de, this message translates to:
  /// **'Deine Fristen bleiben\ndeine Sache.'**
  String get onboardingTrustHeadline;

  /// No description provided for @onboardingTrustSubtitle.
  ///
  /// In de, this message translates to:
  /// **'FristFix ist kein Vergleichsportal. Wir zeigen keine Werbung, vermitteln keine Verträge und verkaufen keine Daten.'**
  String get onboardingTrustSubtitle;

  /// No description provided for @onboardingTrustRow1Title.
  ///
  /// In de, this message translates to:
  /// **'Keine Vertragsabschlüsse'**
  String get onboardingTrustRow1Title;

  /// No description provided for @onboardingTrustRow1Text.
  ///
  /// In de, this message translates to:
  /// **'FristFix erinnert dich nur. Du entscheidest selbst.'**
  String get onboardingTrustRow1Text;

  /// No description provided for @onboardingTrustRow2Title.
  ///
  /// In de, this message translates to:
  /// **'Keine Anbieter-Provisionen'**
  String get onboardingTrustRow2Title;

  /// No description provided for @onboardingTrustRow2Text.
  ///
  /// In de, this message translates to:
  /// **'Wir verdienen nicht an Wechseln oder Kündigungen.'**
  String get onboardingTrustRow2Text;

  /// No description provided for @onboardingTrustRow3Title.
  ///
  /// In de, this message translates to:
  /// **'Ohne Konto nutzbar'**
  String get onboardingTrustRow3Title;

  /// No description provided for @onboardingTrustRow3Text.
  ///
  /// In de, this message translates to:
  /// **'Deine Fristen bleiben lokal auf deinem Gerät, solange du kein Backup aktivierst.'**
  String get onboardingTrustRow3Text;

  /// No description provided for @onboardingTrustFootnote.
  ///
  /// In de, this message translates to:
  /// **'Wir speichern nur, was du für deine Fristen einträgst.'**
  String get onboardingTrustFootnote;

  /// No description provided for @onboardingTrustToOverview.
  ///
  /// In de, this message translates to:
  /// **'Zur Übersicht'**
  String get onboardingTrustToOverview;

  /// No description provided for @navOverview.
  ///
  /// In de, this message translates to:
  /// **'Übersicht'**
  String get navOverview;

  /// No description provided for @navCalendar.
  ///
  /// In de, this message translates to:
  /// **'Kalender'**
  String get navCalendar;

  /// No description provided for @navDeadlines.
  ///
  /// In de, this message translates to:
  /// **'Fristen'**
  String get navDeadlines;

  /// No description provided for @navAdd.
  ///
  /// In de, this message translates to:
  /// **'Hinzufügen'**
  String get navAdd;

  /// No description provided for @dashboardTitleBadWeek.
  ///
  /// In de, this message translates to:
  /// **'Bitte prüfen'**
  String get dashboardTitleBadWeek;

  /// No description provided for @dashboardTitleGoodWeek.
  ///
  /// In de, this message translates to:
  /// **'Alles im Blick'**
  String get dashboardTitleGoodWeek;

  /// No description provided for @dashboardCriticalCount.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, one{Eine Frist ist bald erreicht.} other{{count} Fristen sind bald erreicht.}}'**
  String dashboardCriticalCount(num count);

  /// No description provided for @dashboardNoCritical.
  ///
  /// In de, this message translates to:
  /// **'Keine kritischen Fristen diese Woche.'**
  String get dashboardNoCritical;

  /// No description provided for @dashboardSoonImportant.
  ///
  /// In de, this message translates to:
  /// **'Bald wichtig'**
  String get dashboardSoonImportant;

  /// No description provided for @dashboardInSight.
  ///
  /// In de, this message translates to:
  /// **'Im Blick'**
  String get dashboardInSight;

  /// No description provided for @dashboardAllGoodTitle.
  ///
  /// In de, this message translates to:
  /// **'Du bist gut vorbereitet.'**
  String get dashboardAllGoodTitle;

  /// No description provided for @dashboardAllGoodSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Wir erinnern dich rechtzeitig, wenn eine Frist wichtig wird.'**
  String get dashboardAllGoodSubtitle;

  /// No description provided for @deadlinesTitle.
  ///
  /// In de, this message translates to:
  /// **'Meine Fristen'**
  String get deadlinesTitle;

  /// No description provided for @deadlinesSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Alles, was du nicht vergessen möchtest.'**
  String get deadlinesSubtitle;

  /// No description provided for @deadlinesFilterAll.
  ///
  /// In de, this message translates to:
  /// **'Alle'**
  String get deadlinesFilterAll;

  /// No description provided for @deadlinesFilterSoonImportant.
  ///
  /// In de, this message translates to:
  /// **'Bald wichtig'**
  String get deadlinesFilterSoonImportant;

  /// No description provided for @deadlinesFilterCritical.
  ///
  /// In de, this message translates to:
  /// **'Kritisch'**
  String get deadlinesFilterCritical;

  /// No description provided for @deadlinesFilterContracts.
  ///
  /// In de, this message translates to:
  /// **'Verträge'**
  String get deadlinesFilterContracts;

  /// No description provided for @deadlinesFilterIds.
  ///
  /// In de, this message translates to:
  /// **'Ausweise'**
  String get deadlinesFilterIds;

  /// No description provided for @deadlinesFilterCar.
  ///
  /// In de, this message translates to:
  /// **'Auto'**
  String get deadlinesFilterCar;

  /// No description provided for @deadlinesFilterHousing.
  ///
  /// In de, this message translates to:
  /// **'Wohnung'**
  String get deadlinesFilterHousing;

  /// No description provided for @deadlinesFilterTax.
  ///
  /// In de, this message translates to:
  /// **'Steuer'**
  String get deadlinesFilterTax;

  /// No description provided for @deadlinesFilterDone.
  ///
  /// In de, this message translates to:
  /// **'Erledigt'**
  String get deadlinesFilterDone;

  /// No description provided for @deadlinesEmptyDoneTitle.
  ///
  /// In de, this message translates to:
  /// **'Keine erledigten Fristen'**
  String get deadlinesEmptyDoneTitle;

  /// No description provided for @deadlinesEmptyDoneSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Erledigte Fristen erscheinen hier.'**
  String get deadlinesEmptyDoneSubtitle;

  /// No description provided for @deadlinesEmptyCategoryTitle.
  ///
  /// In de, this message translates to:
  /// **'Keine Fristen in dieser Kategorie'**
  String get deadlinesEmptyCategoryTitle;

  /// No description provided for @deadlinesEmptyCategorySubtitle.
  ///
  /// In de, this message translates to:
  /// **'Alles entspannt. Wir melden uns rechtzeitig.'**
  String get deadlinesEmptyCategorySubtitle;

  /// No description provided for @calendarTitle.
  ///
  /// In de, this message translates to:
  /// **'Fristenkalender'**
  String get calendarTitle;

  /// No description provided for @calendarSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Deine gespeicherten Fristen im Monatsüberblick.'**
  String get calendarSubtitle;

  /// No description provided for @calendarMonthEmpty.
  ///
  /// In de, this message translates to:
  /// **'Alles ruhig in diesem Monat.\nHier erscheinen deine gespeicherten Fristen.'**
  String get calendarMonthEmpty;

  /// No description provided for @calendarDayEmpty.
  ///
  /// In de, this message translates to:
  /// **'Keine Fristen an diesem Tag.'**
  String get calendarDayEmpty;

  /// No description provided for @calendarDayCount.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, one{1 Frist an diesem Tag} other{{count} Fristen an diesem Tag}}'**
  String calendarDayCount(num count);

  /// No description provided for @addDeadlineTitleNew.
  ///
  /// In de, this message translates to:
  /// **'Frist hinzufügen'**
  String get addDeadlineTitleNew;

  /// No description provided for @addDeadlineTitleSaved.
  ///
  /// In de, this message translates to:
  /// **'Frist gespeichert'**
  String get addDeadlineTitleSaved;

  /// No description provided for @addDeadlineStep1Headline.
  ///
  /// In de, this message translates to:
  /// **'Was möchtest du speichern?'**
  String get addDeadlineStep1Headline;

  /// No description provided for @addDeadlineFormHeadline.
  ///
  /// In de, this message translates to:
  /// **'Details eintragen'**
  String get addDeadlineFormHeadline;

  /// No description provided for @addDeadlineNameLabelDefault.
  ///
  /// In de, this message translates to:
  /// **'Name'**
  String get addDeadlineNameLabelDefault;

  /// No description provided for @addDeadlineNameLabelBirthday.
  ///
  /// In de, this message translates to:
  /// **'Name der Person'**
  String get addDeadlineNameLabelBirthday;

  /// No description provided for @addDeadlineNameHintCancellation.
  ///
  /// In de, this message translates to:
  /// **'z. B. Handyvertrag Vodafone'**
  String get addDeadlineNameHintCancellation;

  /// No description provided for @addDeadlineNameHintExpiry.
  ///
  /// In de, this message translates to:
  /// **'z. B. Personalausweis, Reisepass'**
  String get addDeadlineNameHintExpiry;

  /// No description provided for @addDeadlineNameHintAppointment.
  ///
  /// In de, this message translates to:
  /// **'z. B. Steuerberater, Bürgeramt'**
  String get addDeadlineNameHintAppointment;

  /// No description provided for @addDeadlineNameHintBirthday.
  ///
  /// In de, this message translates to:
  /// **'z. B. Mama, Max, Lisa'**
  String get addDeadlineNameHintBirthday;

  /// No description provided for @addDeadlineNameHintCustom.
  ///
  /// In de, this message translates to:
  /// **'z. B. Wohnung kündigen, Reifen wechseln'**
  String get addDeadlineNameHintCustom;

  /// No description provided for @addDeadlineNameHintDefault.
  ///
  /// In de, this message translates to:
  /// **'Name der Frist'**
  String get addDeadlineNameHintDefault;

  /// No description provided for @addDeadlineProviderLabelDefault.
  ///
  /// In de, this message translates to:
  /// **'Anbieter (optional)'**
  String get addDeadlineProviderLabelDefault;

  /// No description provided for @addDeadlineProviderLabelExpiry.
  ///
  /// In de, this message translates to:
  /// **'Ausstellende Behörde (optional)'**
  String get addDeadlineProviderLabelExpiry;

  /// No description provided for @addDeadlineProviderHintCancellation.
  ///
  /// In de, this message translates to:
  /// **'z. B. Vodafone, Allianz, E.ON'**
  String get addDeadlineProviderHintCancellation;

  /// No description provided for @addDeadlineProviderHintExpiry.
  ///
  /// In de, this message translates to:
  /// **'z. B. Bürgeramt, Landratsamt'**
  String get addDeadlineProviderHintExpiry;

  /// No description provided for @addDeadlineProviderHintDefault.
  ///
  /// In de, this message translates to:
  /// **'z. B. Anbieter'**
  String get addDeadlineProviderHintDefault;

  /// No description provided for @addDeadlineContractEndLabel.
  ///
  /// In de, this message translates to:
  /// **'Vertragsende (optional)'**
  String get addDeadlineContractEndLabel;

  /// No description provided for @addDeadlineDateLabelCancellation.
  ///
  /// In de, this message translates to:
  /// **'Spätestes Kündigungsdatum'**
  String get addDeadlineDateLabelCancellation;

  /// No description provided for @addDeadlineDateLabelExpiry.
  ///
  /// In de, this message translates to:
  /// **'Ablaufdatum'**
  String get addDeadlineDateLabelExpiry;

  /// No description provided for @addDeadlineDateLabelAppointment.
  ///
  /// In de, this message translates to:
  /// **'Datum des Termins'**
  String get addDeadlineDateLabelAppointment;

  /// No description provided for @addDeadlineDateLabelBirthday.
  ///
  /// In de, this message translates to:
  /// **'Geburtstag'**
  String get addDeadlineDateLabelBirthday;

  /// No description provided for @addDeadlineDateLabelCustom.
  ///
  /// In de, this message translates to:
  /// **'Datum'**
  String get addDeadlineDateLabelCustom;

  /// No description provided for @addDeadlineDateLabelDefault.
  ///
  /// In de, this message translates to:
  /// **'Relevantes Datum'**
  String get addDeadlineDateLabelDefault;

  /// No description provided for @addDeadlineDatePickHint.
  ///
  /// In de, this message translates to:
  /// **'Datum wählen'**
  String get addDeadlineDatePickHint;

  /// No description provided for @addDeadlineNotesLabel.
  ///
  /// In de, this message translates to:
  /// **'Notiz (optional)'**
  String get addDeadlineNotesLabel;

  /// No description provided for @addDeadlineNotesHintCancellation.
  ///
  /// In de, this message translates to:
  /// **'z. B. Kundennummer, Tarif, Vertragsnummer'**
  String get addDeadlineNotesHintCancellation;

  /// No description provided for @addDeadlineNotesHintExpiry.
  ///
  /// In de, this message translates to:
  /// **'z. B. Ausweisnummer, Ausstellungsdatum'**
  String get addDeadlineNotesHintExpiry;

  /// No description provided for @addDeadlineNotesHintAppointment.
  ///
  /// In de, this message translates to:
  /// **'z. B. Adresse, Unterlagen mitbringen'**
  String get addDeadlineNotesHintAppointment;

  /// No description provided for @addDeadlineNotesHintBirthday.
  ///
  /// In de, this message translates to:
  /// **'z. B. Geschenkidee, Alter'**
  String get addDeadlineNotesHintBirthday;

  /// No description provided for @addDeadlineNotesHintCustom.
  ///
  /// In de, this message translates to:
  /// **'z. B. Details, Hinweise'**
  String get addDeadlineNotesHintCustom;

  /// No description provided for @addDeadlineNotesHintDefault.
  ///
  /// In de, this message translates to:
  /// **'z. B. Notizen'**
  String get addDeadlineNotesHintDefault;

  /// No description provided for @addDeadlineNameMissing.
  ///
  /// In de, this message translates to:
  /// **'Bitte gib einen Namen ein.'**
  String get addDeadlineNameMissing;

  /// No description provided for @addDeadlineDateMissing.
  ///
  /// In de, this message translates to:
  /// **'Bitte wähle ein Datum aus.'**
  String get addDeadlineDateMissing;

  /// No description provided for @addDeadlineRecurrenceHeadline.
  ///
  /// In de, this message translates to:
  /// **'Wiederholung & Erinnerungen'**
  String get addDeadlineRecurrenceHeadline;

  /// No description provided for @addDeadlineRecurrenceSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Stelle ein, wie oft die Frist wiederkehrt und wann wir dich erinnern sollen.'**
  String get addDeadlineRecurrenceSubtitle;

  /// No description provided for @addDeadlineNextToSummary.
  ///
  /// In de, this message translates to:
  /// **'Weiter zur Übersicht'**
  String get addDeadlineNextToSummary;

  /// No description provided for @addDeadlineSummaryHeadline.
  ///
  /// In de, this message translates to:
  /// **'Zusammenfassung'**
  String get addDeadlineSummaryHeadline;

  /// No description provided for @addDeadlineSummaryName.
  ///
  /// In de, this message translates to:
  /// **'Name'**
  String get addDeadlineSummaryName;

  /// No description provided for @addDeadlineSummaryProvider.
  ///
  /// In de, this message translates to:
  /// **'Anbieter'**
  String get addDeadlineSummaryProvider;

  /// No description provided for @addDeadlineSummaryDate.
  ///
  /// In de, this message translates to:
  /// **'Datum'**
  String get addDeadlineSummaryDate;

  /// No description provided for @addDeadlineSummaryType.
  ///
  /// In de, this message translates to:
  /// **'Typ'**
  String get addDeadlineSummaryType;

  /// No description provided for @addDeadlineSummaryRecurrence.
  ///
  /// In de, this message translates to:
  /// **'Wiederholung'**
  String get addDeadlineSummaryRecurrence;

  /// No description provided for @addDeadlineSummaryReminders.
  ///
  /// In de, this message translates to:
  /// **'Erinnerungen'**
  String get addDeadlineSummaryReminders;

  /// No description provided for @addDeadlineSave.
  ///
  /// In de, this message translates to:
  /// **'Frist speichern'**
  String get addDeadlineSave;

  /// No description provided for @addDeadlineSavedRecurringSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Wiederkehrende Frist gespeichert. Wir erinnern dich rechtzeitig.'**
  String get addDeadlineSavedRecurringSubtitle;

  /// No description provided for @addDeadlineSavedSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Wir erinnern dich rechtzeitig.'**
  String get addDeadlineSavedSubtitle;

  /// No description provided for @addDeadlineAddAnother.
  ///
  /// In de, this message translates to:
  /// **'Weitere Frist hinzufügen'**
  String get addDeadlineAddAnother;

  /// No description provided for @editDeadlineTitle.
  ///
  /// In de, this message translates to:
  /// **'Bearbeiten'**
  String get editDeadlineTitle;

  /// No description provided for @editDeadlineNameHint.
  ///
  /// In de, this message translates to:
  /// **'z. B. Handyvertrag Vodafone'**
  String get editDeadlineNameHint;

  /// No description provided for @editDeadlineCategoryLabel.
  ///
  /// In de, this message translates to:
  /// **'Kategorie'**
  String get editDeadlineCategoryLabel;

  /// No description provided for @editDeadlineDateLabel.
  ///
  /// In de, this message translates to:
  /// **'Datum'**
  String get editDeadlineDateLabel;

  /// No description provided for @editDeadlineProviderLabel.
  ///
  /// In de, this message translates to:
  /// **'Anbieter (optional)'**
  String get editDeadlineProviderLabel;

  /// No description provided for @editDeadlineProviderHint.
  ///
  /// In de, this message translates to:
  /// **'z. B. Vodafone'**
  String get editDeadlineProviderHint;

  /// No description provided for @editDeadlineNotesLabel.
  ///
  /// In de, this message translates to:
  /// **'Notiz (optional)'**
  String get editDeadlineNotesLabel;

  /// No description provided for @editDeadlineNotesHint.
  ///
  /// In de, this message translates to:
  /// **'z. B. Kundennummer, Tarif'**
  String get editDeadlineNotesHint;

  /// No description provided for @editDeadlineSave.
  ///
  /// In de, this message translates to:
  /// **'Änderungen speichern'**
  String get editDeadlineSave;

  /// No description provided for @editDeadlineSaved.
  ///
  /// In de, this message translates to:
  /// **'Gespeichert. Wir erinnern dich rechtzeitig.'**
  String get editDeadlineSaved;

  /// No description provided for @deadlineDetailsTitle.
  ///
  /// In de, this message translates to:
  /// **'Fristdetails'**
  String get deadlineDetailsTitle;

  /// No description provided for @deadlineDetailsNotFound.
  ///
  /// In de, this message translates to:
  /// **'Frist nicht gefunden.'**
  String get deadlineDetailsNotFound;

  /// No description provided for @deadlineDetailsRemindersIntro.
  ///
  /// In de, this message translates to:
  /// **'Wir erinnern dich {parts}.'**
  String deadlineDetailsRemindersIntro(String parts);

  /// No description provided for @deadlineDetailsProvider.
  ///
  /// In de, this message translates to:
  /// **'Anbieter'**
  String get deadlineDetailsProvider;

  /// No description provided for @deadlineDetailsContractEnd.
  ///
  /// In de, this message translates to:
  /// **'Vertragsende'**
  String get deadlineDetailsContractEnd;

  /// No description provided for @deadlineDetailsCategory.
  ///
  /// In de, this message translates to:
  /// **'Kategorie'**
  String get deadlineDetailsCategory;

  /// No description provided for @deadlineDetailsNotes.
  ///
  /// In de, this message translates to:
  /// **'Notiz'**
  String get deadlineDetailsNotes;

  /// No description provided for @deadlineDetailsReminders.
  ///
  /// In de, this message translates to:
  /// **'Erinnerungen'**
  String get deadlineDetailsReminders;

  /// No description provided for @deadlineDetailsRemindersNone.
  ///
  /// In de, this message translates to:
  /// **'Keine Erinnerungen'**
  String get deadlineDetailsRemindersNone;

  /// No description provided for @deadlineDetailsRemindersActive.
  ///
  /// In de, this message translates to:
  /// **'{count} aktiv – {parts}'**
  String deadlineDetailsRemindersActive(int count, String parts);

  /// No description provided for @deadlineDetailsRecurrence.
  ///
  /// In de, this message translates to:
  /// **'Wiederholung'**
  String get deadlineDetailsRecurrence;

  /// No description provided for @deadlineDetailsMarkDoneRecurring.
  ///
  /// In de, this message translates to:
  /// **'Erledigt – nächste Frist erstellen'**
  String get deadlineDetailsMarkDoneRecurring;

  /// No description provided for @deadlineDetailsMarkDone.
  ///
  /// In de, this message translates to:
  /// **'Als erledigt markieren'**
  String get deadlineDetailsMarkDone;

  /// No description provided for @deadlineDetailsStopRecurrence.
  ///
  /// In de, this message translates to:
  /// **'Wiederholung beenden'**
  String get deadlineDetailsStopRecurrence;

  /// No description provided for @deadlineDetailsStopRecurrenceSnackbar.
  ///
  /// In de, this message translates to:
  /// **'Wiederholung beendet.'**
  String get deadlineDetailsStopRecurrenceSnackbar;

  /// No description provided for @deadlineDetailsEdit.
  ///
  /// In de, this message translates to:
  /// **'Bearbeiten'**
  String get deadlineDetailsEdit;

  /// No description provided for @deadlineDetailsAddToCalendar.
  ///
  /// In de, this message translates to:
  /// **'Zum Kalender hinzufügen'**
  String get deadlineDetailsAddToCalendar;

  /// No description provided for @deadlineDetailsArchive.
  ///
  /// In de, this message translates to:
  /// **'Archivieren'**
  String get deadlineDetailsArchive;

  /// No description provided for @deadlineDetailsArchivedSnackbar.
  ///
  /// In de, this message translates to:
  /// **'Frist archiviert.'**
  String get deadlineDetailsArchivedSnackbar;

  /// No description provided for @deadlineDetailsDelete.
  ///
  /// In de, this message translates to:
  /// **'Löschen'**
  String get deadlineDetailsDelete;

  /// No description provided for @deadlineDetailsDeleteDialogTitle.
  ///
  /// In de, this message translates to:
  /// **'Frist löschen?'**
  String get deadlineDetailsDeleteDialogTitle;

  /// No description provided for @deadlineDetailsDeleteDialogBody.
  ///
  /// In de, this message translates to:
  /// **'Diese Frist wird unwiderruflich gelöscht.'**
  String get deadlineDetailsDeleteDialogBody;

  /// No description provided for @deadlineDetailsDisclaimer.
  ///
  /// In de, this message translates to:
  /// **'Bitte prüfe wichtige Fristen immer anhand deiner Originalunterlagen. FristFix hilft dir beim Erinnern, ersetzt aber keine rechtliche oder vertragliche Prüfung.'**
  String get deadlineDetailsDisclaimer;

  /// No description provided for @signupTitle.
  ///
  /// In de, this message translates to:
  /// **'Fristen sichern'**
  String get signupTitle;

  /// No description provided for @signupMethodHeadline.
  ///
  /// In de, this message translates to:
  /// **'Fristen kostenlos sichern'**
  String get signupMethodHeadline;

  /// No description provided for @signupMethodSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Erstelle ein kostenloses Konto, damit deine Fristen beim Gerätewechsel erhalten bleiben.'**
  String get signupMethodSubtitle;

  /// No description provided for @signupGoogle.
  ///
  /// In de, this message translates to:
  /// **'Mit Google fortfahren'**
  String get signupGoogle;

  /// No description provided for @signupApple.
  ///
  /// In de, this message translates to:
  /// **'Mit Apple fortfahren'**
  String get signupApple;

  /// No description provided for @signupEmail.
  ///
  /// In de, this message translates to:
  /// **'Mit E-Mail sichern'**
  String get signupEmail;

  /// No description provided for @signupTrustHint.
  ///
  /// In de, this message translates to:
  /// **'Deine Daten bleiben privat. Wir nutzen dein Konto nur für Backup und Sync.'**
  String get signupTrustHint;

  /// No description provided for @signupLocalHint.
  ///
  /// In de, this message translates to:
  /// **'Ohne Konto bleiben deine Fristen nur auf diesem Gerät gespeichert.'**
  String get signupLocalHint;

  /// No description provided for @signupEmailFormHeadline.
  ///
  /// In de, this message translates to:
  /// **'Mit E-Mail sichern'**
  String get signupEmailFormHeadline;

  /// No description provided for @signupEmailFormSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Gib deine E-Mail-Adresse und ein Passwort ein. Falls du noch kein Konto hast, wird automatisch eines erstellt.'**
  String get signupEmailFormSubtitle;

  /// No description provided for @signupEmailLabel.
  ///
  /// In de, this message translates to:
  /// **'E-Mail'**
  String get signupEmailLabel;

  /// No description provided for @signupEmailHint.
  ///
  /// In de, this message translates to:
  /// **'deine@email.de'**
  String get signupEmailHint;

  /// No description provided for @signupPasswordLabel.
  ///
  /// In de, this message translates to:
  /// **'Passwort'**
  String get signupPasswordLabel;

  /// No description provided for @signupPasswordForgot.
  ///
  /// In de, this message translates to:
  /// **'Passwort vergessen?'**
  String get signupPasswordForgot;

  /// No description provided for @signupPasswordHint.
  ///
  /// In de, this message translates to:
  /// **'Mindestens 6 Zeichen'**
  String get signupPasswordHint;

  /// No description provided for @signupSaveFree.
  ///
  /// In de, this message translates to:
  /// **'Kostenlos sichern'**
  String get signupSaveFree;

  /// No description provided for @signupErrorGeneric.
  ///
  /// In de, this message translates to:
  /// **'Das hat leider nicht geklappt. Bitte versuche es später erneut.'**
  String get signupErrorGeneric;

  /// No description provided for @signupErrorEmailMissing.
  ///
  /// In de, this message translates to:
  /// **'Bitte gib deine E-Mail-Adresse ein.'**
  String get signupErrorEmailMissing;

  /// No description provided for @signupErrorPasswordTooShort.
  ///
  /// In de, this message translates to:
  /// **'Das Passwort muss mindestens 6 Zeichen haben.'**
  String get signupErrorPasswordTooShort;

  /// No description provided for @signupErrorEmailMissingForReset.
  ///
  /// In de, this message translates to:
  /// **'Bitte gib zuerst deine E-Mail-Adresse ein.'**
  String get signupErrorEmailMissingForReset;

  /// No description provided for @signupResetEmailSent.
  ///
  /// In de, this message translates to:
  /// **'E-Mail zum Zurücksetzen wurde an {email} gesendet.'**
  String signupResetEmailSent(String email);

  /// No description provided for @signupErrorUserNotFound.
  ///
  /// In de, this message translates to:
  /// **'Kein Konto mit dieser E-Mail-Adresse gefunden.'**
  String get signupErrorUserNotFound;

  /// No description provided for @signupVerificationHint.
  ///
  /// In de, this message translates to:
  /// **'Konto erstellt. Bitte bestätige deine E-Mail-Adresse über den Link in deinem Postfach.'**
  String get signupVerificationHint;

  /// No description provided for @signupBackupActivated.
  ///
  /// In de, this message translates to:
  /// **'Backup aktiviert. Deine Fristen wurden synchronisiert.'**
  String get signupBackupActivated;

  /// No description provided for @signupErrorEmailInUse.
  ///
  /// In de, this message translates to:
  /// **'Diese E-Mail wird bereits verwendet. Versuche dich anzumelden.'**
  String get signupErrorEmailInUse;

  /// No description provided for @signupErrorWrongPassword.
  ///
  /// In de, this message translates to:
  /// **'E-Mail oder Passwort ist nicht korrekt.'**
  String get signupErrorWrongPassword;

  /// No description provided for @signupErrorInvalidEmail.
  ///
  /// In de, this message translates to:
  /// **'Bitte gib eine gültige E-Mail-Adresse ein.'**
  String get signupErrorInvalidEmail;

  /// No description provided for @signupErrorTooManyRequests.
  ///
  /// In de, this message translates to:
  /// **'Zu viele Versuche. Bitte warte einen Moment.'**
  String get signupErrorTooManyRequests;

  /// No description provided for @signupErrorNetwork.
  ///
  /// In de, this message translates to:
  /// **'Keine Internetverbindung. Bitte prüfe dein Netzwerk.'**
  String get signupErrorNetwork;

  /// No description provided for @signupPromptTitle.
  ///
  /// In de, this message translates to:
  /// **'Fristen kostenlos sichern'**
  String get signupPromptTitle;

  /// No description provided for @signupPromptBody.
  ///
  /// In de, this message translates to:
  /// **'Du hast {count} wichtige Fristen gespeichert. Erstelle ein kostenloses Konto, damit deine Fristen beim Gerätewechsel erhalten bleiben.'**
  String signupPromptBody(int count);

  /// No description provided for @signupPromptButton.
  ///
  /// In de, this message translates to:
  /// **'Kostenlos sichern'**
  String get signupPromptButton;

  /// No description provided for @signupPromptLocalHint.
  ///
  /// In de, this message translates to:
  /// **'Ohne Konto bleiben deine Fristen nur auf diesem Gerät gespeichert.'**
  String get signupPromptLocalHint;

  /// No description provided for @notificationPrePromptHeadline.
  ///
  /// In de, this message translates to:
  /// **'Rechtzeitig erinnert werden'**
  String get notificationPrePromptHeadline;

  /// No description provided for @notificationPrePromptBody.
  ///
  /// In de, this message translates to:
  /// **'FristFix nutzt Benachrichtigungen, damit du wichtige Fristen nicht verpasst.'**
  String get notificationPrePromptBody;

  /// No description provided for @notificationPrePromptHint.
  ///
  /// In de, this message translates to:
  /// **'Du kannst Benachrichtigungen jederzeit in den Systemeinstellungen ändern.'**
  String get notificationPrePromptHint;

  /// No description provided for @notificationPrePromptAllow.
  ///
  /// In de, this message translates to:
  /// **'Benachrichtigungen erlauben'**
  String get notificationPrePromptAllow;

  /// No description provided for @settingsTitle.
  ///
  /// In de, this message translates to:
  /// **'Einstellungen'**
  String get settingsTitle;

  /// No description provided for @settingsSectionAppearance.
  ///
  /// In de, this message translates to:
  /// **'Darstellung'**
  String get settingsSectionAppearance;

  /// No description provided for @settingsAppearanceLabel.
  ///
  /// In de, this message translates to:
  /// **'Erscheinungsbild'**
  String get settingsAppearanceLabel;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In de, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In de, this message translates to:
  /// **'Hell'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In de, this message translates to:
  /// **'Dunkel'**
  String get settingsThemeDark;

  /// No description provided for @settingsSectionLanguage.
  ///
  /// In de, this message translates to:
  /// **'Sprache'**
  String get settingsSectionLanguage;

  /// No description provided for @settingsLanguageLabel.
  ///
  /// In de, this message translates to:
  /// **'Sprache'**
  String get settingsLanguageLabel;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In de, this message translates to:
  /// **'Systemsprache'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsLanguageDe.
  ///
  /// In de, this message translates to:
  /// **'Deutsch'**
  String get settingsLanguageDe;

  /// No description provided for @settingsLanguageEn.
  ///
  /// In de, this message translates to:
  /// **'Englisch'**
  String get settingsLanguageEn;

  /// No description provided for @settingsLanguageEs.
  ///
  /// In de, this message translates to:
  /// **'Spanisch'**
  String get settingsLanguageEs;

  /// No description provided for @settingsSectionNotifications.
  ///
  /// In de, this message translates to:
  /// **'Benachrichtigungen'**
  String get settingsSectionNotifications;

  /// No description provided for @settingsPushNotifications.
  ///
  /// In de, this message translates to:
  /// **'Push-Benachrichtigungen'**
  String get settingsPushNotifications;

  /// No description provided for @settingsDefaultReminders.
  ///
  /// In de, this message translates to:
  /// **'Standard-Erinnerungen'**
  String get settingsDefaultReminders;

  /// No description provided for @settingsSectionAccount.
  ///
  /// In de, this message translates to:
  /// **'Konto & Backup'**
  String get settingsSectionAccount;

  /// No description provided for @settingsBackupEnable.
  ///
  /// In de, this message translates to:
  /// **'Backup aktivieren'**
  String get settingsBackupEnable;

  /// No description provided for @settingsBackupEnableSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Fristen beim Gerätewechsel sichern'**
  String get settingsBackupEnableSubtitle;

  /// No description provided for @settingsBackupActive.
  ///
  /// In de, this message translates to:
  /// **'Backup aktiv'**
  String get settingsBackupActive;

  /// No description provided for @settingsBackupActiveSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Angemeldet'**
  String get settingsBackupActiveSubtitle;

  /// No description provided for @settingsSignOut.
  ///
  /// In de, this message translates to:
  /// **'Abmelden'**
  String get settingsSignOut;

  /// No description provided for @settingsDeleteAccount.
  ///
  /// In de, this message translates to:
  /// **'Konto löschen'**
  String get settingsDeleteAccount;

  /// No description provided for @settingsTrustHintLoggedIn.
  ///
  /// In de, this message translates to:
  /// **'Mit Backup kannst du deine Fristen beim Gerätewechsel wiederherstellen.'**
  String get settingsTrustHintLoggedIn;

  /// No description provided for @settingsTrustHintLoggedOut.
  ///
  /// In de, this message translates to:
  /// **'Ohne Konto bleiben deine Fristen nur auf diesem Gerät gespeichert.'**
  String get settingsTrustHintLoggedOut;

  /// No description provided for @settingsSectionLegal.
  ///
  /// In de, this message translates to:
  /// **'Rechtliches'**
  String get settingsSectionLegal;

  /// No description provided for @settingsLegal.
  ///
  /// In de, this message translates to:
  /// **'Rechtliches'**
  String get settingsLegal;

  /// No description provided for @settingsLegalSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Impressum, Datenschutz, AGB und Lizenzen'**
  String get settingsLegalSubtitle;

  /// No description provided for @settingsSectionHelp.
  ///
  /// In de, this message translates to:
  /// **'Hilfe & Kontakt'**
  String get settingsSectionHelp;

  /// No description provided for @settingsContact.
  ///
  /// In de, this message translates to:
  /// **'Kontakt'**
  String get settingsContact;

  /// No description provided for @settingsFeedback.
  ///
  /// In de, this message translates to:
  /// **'Feedback geben'**
  String get settingsFeedback;

  /// No description provided for @settingsDeleteData.
  ///
  /// In de, this message translates to:
  /// **'Daten löschen'**
  String get settingsDeleteData;

  /// No description provided for @settingsContactEmailSubject.
  ///
  /// In de, this message translates to:
  /// **'Kontakt über FristFix'**
  String get settingsContactEmailSubject;

  /// No description provided for @settingsFeedbackEmailSubject.
  ///
  /// In de, this message translates to:
  /// **'FristFix Feedback'**
  String get settingsFeedbackEmailSubject;

  /// No description provided for @settingsEmailFallback.
  ///
  /// In de, this message translates to:
  /// **'E-Mail: {email}'**
  String settingsEmailFallback(String email);

  /// No description provided for @settingsSignOutDialogTitle.
  ///
  /// In de, this message translates to:
  /// **'Abmelden?'**
  String get settingsSignOutDialogTitle;

  /// No description provided for @settingsSignOutDialogBody.
  ///
  /// In de, this message translates to:
  /// **'Deine lokalen Fristen bleiben auf diesem Gerät erhalten.'**
  String get settingsSignOutDialogBody;

  /// No description provided for @settingsSignOutConfirm.
  ///
  /// In de, this message translates to:
  /// **'Abmelden'**
  String get settingsSignOutConfirm;

  /// No description provided for @settingsSignOutSnackbar.
  ///
  /// In de, this message translates to:
  /// **'Abgemeldet. Deine lokalen Fristen bleiben erhalten.'**
  String get settingsSignOutSnackbar;

  /// No description provided for @settingsDeleteAccountDialogTitle.
  ///
  /// In de, this message translates to:
  /// **'Konto löschen?'**
  String get settingsDeleteAccountDialogTitle;

  /// No description provided for @settingsDeleteAccountDialogBody.
  ///
  /// In de, this message translates to:
  /// **'Dein Konto und alle Cloud-Daten werden unwiderruflich gelöscht. Lokale Fristen bleiben erhalten.'**
  String get settingsDeleteAccountDialogBody;

  /// No description provided for @settingsDeleteAccountSnackbar.
  ///
  /// In de, this message translates to:
  /// **'Konto gelöscht. Deine lokalen Fristen bleiben erhalten.'**
  String get settingsDeleteAccountSnackbar;

  /// No description provided for @settingsDeleteAccountError.
  ///
  /// In de, this message translates to:
  /// **'Bitte melde dich erneut an und versuche es dann nochmal.'**
  String get settingsDeleteAccountError;

  /// No description provided for @settingsDeleteDataDialogTitle.
  ///
  /// In de, this message translates to:
  /// **'Alle Daten löschen?'**
  String get settingsDeleteDataDialogTitle;

  /// No description provided for @settingsDeleteDataDialogBody.
  ///
  /// In de, this message translates to:
  /// **'Alle gespeicherten Fristen und Einstellungen werden unwiderruflich gelöscht.'**
  String get settingsDeleteDataDialogBody;

  /// No description provided for @settingsDeleteDataSnackbar.
  ///
  /// In de, this message translates to:
  /// **'Alle Fristen wurden gelöscht.'**
  String get settingsDeleteDataSnackbar;

  /// No description provided for @settingsVersion.
  ///
  /// In de, this message translates to:
  /// **'FristFix v1.0.0'**
  String get settingsVersion;

  /// No description provided for @legalOverviewTitle.
  ///
  /// In de, this message translates to:
  /// **'Rechtliches'**
  String get legalOverviewTitle;

  /// No description provided for @legalOverviewIntro.
  ///
  /// In de, this message translates to:
  /// **'Hier findest du alle rechtlichen Informationen zu FristFix.'**
  String get legalOverviewIntro;

  /// No description provided for @legalOverviewDisclaimer.
  ///
  /// In de, this message translates to:
  /// **'FristFix ist eine organisatorische Erinnerungs- und Planungshilfe. Die Verantwortung für die Richtigkeit, Prüfung und Einhaltung von Fristen liegt beim Nutzer.'**
  String get legalOverviewDisclaimer;

  /// No description provided for @legalOverviewImprint.
  ///
  /// In de, this message translates to:
  /// **'Impressum'**
  String get legalOverviewImprint;

  /// No description provided for @legalOverviewImprintSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Anbieterkennzeichnung'**
  String get legalOverviewImprintSubtitle;

  /// No description provided for @legalOverviewPrivacy.
  ///
  /// In de, this message translates to:
  /// **'Datenschutz'**
  String get legalOverviewPrivacy;

  /// No description provided for @legalOverviewPrivacySubtitle.
  ///
  /// In de, this message translates to:
  /// **'Wie FristFix mit deinen Daten umgeht'**
  String get legalOverviewPrivacySubtitle;

  /// No description provided for @legalOverviewTerms.
  ///
  /// In de, this message translates to:
  /// **'AGB'**
  String get legalOverviewTerms;

  /// No description provided for @legalOverviewTermsSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Nutzungsbedingungen'**
  String get legalOverviewTermsSubtitle;

  /// No description provided for @legalOverviewLicenses.
  ///
  /// In de, this message translates to:
  /// **'Lizenzen'**
  String get legalOverviewLicenses;

  /// No description provided for @legalOverviewLicensesSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Open-Source-Lizenzen'**
  String get legalOverviewLicensesSubtitle;

  /// No description provided for @imprintTitle.
  ///
  /// In de, this message translates to:
  /// **'Impressum'**
  String get imprintTitle;

  /// No description provided for @imprintHeadline.
  ///
  /// In de, this message translates to:
  /// **'Impressum'**
  String get imprintHeadline;

  /// No description provided for @imprintSection1Title.
  ///
  /// In de, this message translates to:
  /// **'Angaben gemäß § 5 DDG'**
  String get imprintSection1Title;

  /// No description provided for @imprintAddressBody.
  ///
  /// In de, this message translates to:
  /// **'Philipp Schaefer\nCortijo las padillas 2\n29749 Almayate\nSpanien'**
  String get imprintAddressBody;

  /// No description provided for @imprintEmailCopied.
  ///
  /// In de, this message translates to:
  /// **'E-Mail-Adresse kopiert.'**
  String get imprintEmailCopied;

  /// No description provided for @imprintSection2Title.
  ///
  /// In de, this message translates to:
  /// **'Verantwortlich für den Inhalt'**
  String get imprintSection2Title;

  /// No description provided for @imprintSection3Title.
  ///
  /// In de, this message translates to:
  /// **'Hinweis zur App'**
  String get imprintSection3Title;

  /// No description provided for @imprintSection3Body.
  ///
  /// In de, this message translates to:
  /// **'FristFix ist kein Vergleichsportal, vermittelt keine Verträge und bietet keine Rechts-, Steuer- oder Vertragsberatung.\n\nFristFix ist eine organisatorische Erinnerungs- und Planungshilfe. Die Verantwortung für die Richtigkeit, Prüfung und Einhaltung von Fristen liegt beim Nutzer.'**
  String get imprintSection3Body;

  /// No description provided for @privacyTitle.
  ///
  /// In de, this message translates to:
  /// **'Datenschutzerklärung'**
  String get privacyTitle;

  /// No description provided for @privacyHeadline.
  ///
  /// In de, this message translates to:
  /// **'Datenschutzerklärung\nfür FristFix'**
  String get privacyHeadline;

  /// No description provided for @privacyLastUpdated.
  ///
  /// In de, this message translates to:
  /// **'Stand: 30.04.2026'**
  String get privacyLastUpdated;

  /// No description provided for @privacyIntro.
  ///
  /// In de, this message translates to:
  /// **'Wir freuen uns über dein Interesse an FristFix. Der Schutz deiner Daten ist uns wichtig. FristFix ist eine App, mit der du wichtige Fristen wie Kündigungsfristen, Ausweise, TÜV, Versicherungen, Steuertermine, Wohnungsunterlagen, Schule/Kita und sonstigen Papierkram manuell speichern und dich rechtzeitig erinnern lassen kannst.\n\nFristFix ist vollständig kostenlos, kein Vergleichsportal, vermittelt keine Verträge, zeigt keine Werbung und verdient nicht an Anbieterwechseln oder Kündigungen.'**
  String get privacyIntro;

  /// No description provided for @privacyS1Title.
  ///
  /// In de, this message translates to:
  /// **'1. Verantwortlicher'**
  String get privacyS1Title;

  /// No description provided for @privacyS1Body.
  ///
  /// In de, this message translates to:
  /// **'Verantwortlich für die Datenverarbeitung ist:\n\nPhilipp Schaefer\nCortijo las padillas 2\n29749 Almayate\nSpanien\nE-Mail: appfactorymalaga@gmail.com\n\nE-Mail für Datenschutzanfragen: appfactorymalaga@gmail.com'**
  String get privacyS1Body;

  /// No description provided for @privacyS2Title.
  ///
  /// In de, this message translates to:
  /// **'2. Grundprinzipien von FristFix'**
  String get privacyS2Title;

  /// No description provided for @privacyS2Body.
  ///
  /// In de, this message translates to:
  /// **'FristFix ist grundsätzlich lokal nutzbar.\n\nDas bedeutet:\n\n• Du kannst FristFix ohne Konto verwenden.\n• Deine Fristen werden zunächst nur auf deinem Gerät gespeichert.\n• Ohne Konto findet kein automatischer Cloud-Sync statt.\n• Ein Konto ist nur erforderlich, wenn du Funktionen wie Backup, Wiederherstellung oder spätere Synchronisierung nutzen möchtest.\n• Wir verkaufen keine personenbezogenen Daten.\n• Wir zeigen keine Werbung.\n• Wir vermitteln keine Verträge.\n• Wir erhalten keine Anbieter-Provisionen.'**
  String get privacyS2Body;

  /// No description provided for @privacyS3Title.
  ///
  /// In de, this message translates to:
  /// **'3. Welche Daten verarbeitet FristFix?'**
  String get privacyS3Title;

  /// No description provided for @privacyS31Title.
  ///
  /// In de, this message translates to:
  /// **'3.1 Lokal gespeicherte Fristdaten'**
  String get privacyS31Title;

  /// No description provided for @privacyS31Body.
  ///
  /// In de, this message translates to:
  /// **'Wenn du FristFix ohne Konto nutzt, werden deine eingegebenen Fristen lokal auf deinem Gerät gespeichert.\n\nDazu können gehören:\n\n• Titel der Frist, z. B. „Handyvertrag\"\n• Anbieter, falls du ihn eingibst\n• Kategorie, z. B. Versicherung, Auto & TÜV, Ausweis & Pass\n• Fristtyp, z. B. Kündigungsfrist, Ablaufdatum, wichtiger Termin\n• relevantes Datum\n• Erinnerungszeitpunkte\n• optionale Notizen\n• Status, z. B. aktiv, erledigt oder archiviert\n• Erstellungs- und Änderungsdatum\n\nDiese Daten werden ohne Konto grundsätzlich nicht an uns übertragen.\n\nHinweis: Wenn du dein Gerät verlierst, die App löschst oder dein Gerät zurücksetzt, können lokal gespeicherte Daten verloren gehen, sofern du kein Backup aktiviert hast.'**
  String get privacyS31Body;

  /// No description provided for @privacyS32Title.
  ///
  /// In de, this message translates to:
  /// **'3.2 Kontodaten bei optionaler Anmeldung'**
  String get privacyS32Title;

  /// No description provided for @privacyS32Body.
  ///
  /// In de, this message translates to:
  /// **'Wenn du ein Konto erstellst, zum Beispiel um deine Fristen zu sichern oder später auf einem neuen Gerät wiederherzustellen, können folgende Daten verarbeitet werden:\n\n• E-Mail-Adresse\n• Nutzer-ID\n• Login-Anbieter, z. B. Apple, Google oder E-Mail\n• Zeitpunkt der Kontoerstellung\n• technische Authentifizierungsdaten\n\nDie Anmeldung erfolgt über Firebase Authentication von Google.'**
  String get privacyS32Body;

  /// No description provided for @privacyS33Title.
  ///
  /// In de, this message translates to:
  /// **'3.3 Cloud-Backup und Synchronisierung'**
  String get privacyS33Title;

  /// No description provided for @privacyS33Body.
  ///
  /// In de, this message translates to:
  /// **'Wenn du Backup oder Synchronisierung aktivierst, werden deine Fristdaten in der Cloud gespeichert, damit du sie wiederherstellen oder später geräteübergreifend nutzen kannst.\n\nDabei können die unter 3.1 genannten Fristdaten verarbeitet werden.\n\nCloud-Backup ist optional. Ohne aktiviertes Backup bleiben deine Fristen lokal auf deinem Gerät.'**
  String get privacyS33Body;

  /// No description provided for @privacyS34Title.
  ///
  /// In de, this message translates to:
  /// **'3.4 Technische Daten'**
  String get privacyS34Title;

  /// No description provided for @privacyS34Body.
  ///
  /// In de, this message translates to:
  /// **'Beim Betrieb der App können technische Daten verarbeitet werden, etwa:\n\n• Geräteinformationen\n• Betriebssystemversion\n• App-Version\n• technische Fehlerdaten\n• Zeitpunkte technischer Ereignisse\n• Sprache und Regionseinstellungen\n\nDiese Daten dienen der technischen Bereitstellung, Fehlerbehebung, Sicherheit und Stabilität der App.'**
  String get privacyS34Body;

  /// No description provided for @privacyS4Title.
  ///
  /// In de, this message translates to:
  /// **'4. Zwecke der Verarbeitung'**
  String get privacyS4Title;

  /// No description provided for @privacyS4Body.
  ///
  /// In de, this message translates to:
  /// **'Wir verarbeiten Daten zu folgenden Zwecken:\n\n• Bereitstellung der App-Funktionen\n• Speicherung und Anzeige deiner Fristen\n• Erinnerung an gespeicherte Fristen\n• Verwaltung erledigter oder archivierter Fristen\n• optionale Kontoerstellung\n• optionales Backup und Wiederherstellung\n• technische Sicherheit und Stabilität der App\n• Fehlerbehebung und Support'**
  String get privacyS4Body;

  /// No description provided for @privacyS5Title.
  ///
  /// In de, this message translates to:
  /// **'5. Rechtsgrundlagen der Verarbeitung'**
  String get privacyS5Title;

  /// No description provided for @privacyS5Body.
  ///
  /// In de, this message translates to:
  /// **'Die Verarbeitung personenbezogener Daten erfolgt auf Grundlage der Datenschutz-Grundverordnung.\n\nJe nach Funktion kommen insbesondere folgende Rechtsgrundlagen in Betracht:'**
  String get privacyS5Body;

  /// No description provided for @privacyS51Title.
  ///
  /// In de, this message translates to:
  /// **'5.1 Vertragserfüllung, Art. 6 Abs. 1 lit. b DSGVO'**
  String get privacyS51Title;

  /// No description provided for @privacyS51Body.
  ///
  /// In de, this message translates to:
  /// **'Soweit die Verarbeitung erforderlich ist, um dir die App-Funktionen bereitzustellen, erfolgt sie zur Erfüllung des Nutzungsverhältnisses.\n\nDas betrifft insbesondere:\n\n• Speichern und Anzeigen deiner Fristen\n• Erinnerungsfunktionen\n• Konto- und Backup-Funktionen'**
  String get privacyS51Body;

  /// No description provided for @privacyS52Title.
  ///
  /// In de, this message translates to:
  /// **'5.2 Einwilligung, Art. 6 Abs. 1 lit. a DSGVO'**
  String get privacyS52Title;

  /// No description provided for @privacyS52Body.
  ///
  /// In de, this message translates to:
  /// **'Wenn eine Verarbeitung nur mit deiner Einwilligung erfolgt, zum Beispiel bei optionalen Berechtigungen oder bestimmten Benachrichtigungen, verarbeiten wir Daten auf Grundlage deiner Einwilligung.\n\nDu kannst eine Einwilligung jederzeit mit Wirkung für die Zukunft widerrufen.'**
  String get privacyS52Body;

  /// No description provided for @privacyS53Title.
  ///
  /// In de, this message translates to:
  /// **'5.3 Berechtigte Interessen, Art. 6 Abs. 1 lit. f DSGVO'**
  String get privacyS53Title;

  /// No description provided for @privacyS53Body.
  ///
  /// In de, this message translates to:
  /// **'Bestimmte technische Verarbeitungen erfolgen auf Grundlage berechtigter Interessen.\n\nUnsere berechtigten Interessen sind insbesondere:\n\n• sicherer Betrieb der App\n• Verhinderung von Missbrauch\n• Fehlerbehebung\n• Verbesserung der Stabilität'**
  String get privacyS53Body;

  /// No description provided for @privacyS54Title.
  ///
  /// In de, this message translates to:
  /// **'5.4 Gesetzliche Pflichten, Art. 6 Abs. 1 lit. c DSGVO'**
  String get privacyS54Title;

  /// No description provided for @privacyS54Body.
  ///
  /// In de, this message translates to:
  /// **'Soweit wir gesetzlich verpflichtet sind, bestimmte Daten zu speichern oder offenzulegen, erfolgt die Verarbeitung auf Grundlage gesetzlicher Pflichten.'**
  String get privacyS54Body;

  /// No description provided for @privacyS6Title.
  ///
  /// In de, this message translates to:
  /// **'6. App-Berechtigungen'**
  String get privacyS6Title;

  /// No description provided for @privacyS61Title.
  ///
  /// In de, this message translates to:
  /// **'6.1 Benachrichtigungen'**
  String get privacyS61Title;

  /// No description provided for @privacyS61Body.
  ///
  /// In de, this message translates to:
  /// **'FristFix kann dich bitten, Benachrichtigungen zu erlauben, damit du rechtzeitig an gespeicherte Fristen erinnert werden kannst.\n\nDu kannst Benachrichtigungen jederzeit in den Systemeinstellungen deines Geräts deaktivieren.'**
  String get privacyS61Body;

  /// No description provided for @privacyS62Title.
  ///
  /// In de, this message translates to:
  /// **'6.2 Keine Kamera- oder Scanpflicht im MVP'**
  String get privacyS62Title;

  /// No description provided for @privacyS62Body.
  ///
  /// In de, this message translates to:
  /// **'FristFix ist im aktuellen MVP manual-first. Das bedeutet:\n\n• Du trägst Fristen manuell ein.\n• Es findet keine automatische Dokumentenerkennung statt.\n• Es ist keine Scan- oder OCR-Funktion erforderlich.\n• Es werden keine Ausweise, Verträge oder Dokumente automatisch ausgelesen.\n\nFalls solche Funktionen später eingeführt werden, wird diese Datenschutzerklärung entsprechend aktualisiert.'**
  String get privacyS62Body;

  /// No description provided for @privacyS7Title.
  ///
  /// In de, this message translates to:
  /// **'7. Lokale Speicherung'**
  String get privacyS7Title;

  /// No description provided for @privacyS7Body.
  ///
  /// In de, this message translates to:
  /// **'Wenn du FristFix ohne Konto nutzt, werden deine Fristen lokal auf deinem Gerät gespeichert.\n\nDiese Daten werden nicht automatisch an uns übertragen.\n\nDu kannst lokale Daten in der App löschen, indem du einzelne Fristen löschst oder die App-Daten beziehungsweise die App auf deinem Gerät entfernst.'**
  String get privacyS7Body;

  /// No description provided for @privacyS8Title.
  ///
  /// In de, this message translates to:
  /// **'8. Firebase'**
  String get privacyS8Title;

  /// No description provided for @privacyS8Body.
  ///
  /// In de, this message translates to:
  /// **'Wir verwenden Firebase-Dienste von Google Ireland Limited beziehungsweise Google LLC, um optionale Funktionen wie Anmeldung, Authentifizierung, Cloud-Backup und technische App-Infrastruktur bereitzustellen.\n\nJe nach Implementierung können insbesondere folgende Firebase-Dienste eingesetzt werden:\n\n• Firebase Authentication\n• Cloud Firestore\n• Firebase Cloud Messaging, falls später Push-Funktionen über Firebase genutzt werden\n• gegebenenfalls Firebase Crashlytics, falls technische Fehleranalyse aktiviert wird\n\nFirebase verarbeitet Daten im Rahmen der jeweiligen Dienstleistung. Google stellt für Firebase Datenverarbeitungs- und Sicherheitsbedingungen bereit.\n\nWenn du kein Konto erstellst und kein Backup aktivierst, werden deine Fristdaten grundsätzlich nicht für Cloud-Backup an Firebase übertragen.'**
  String get privacyS8Body;

  /// No description provided for @privacyS9Title.
  ///
  /// In de, this message translates to:
  /// **'9. Apple App Store und Google Play'**
  String get privacyS9Title;

  /// No description provided for @privacyS9Body.
  ///
  /// In de, this message translates to:
  /// **'Wenn du FristFix über den Apple App Store oder Google Play installierst, verarbeiten Apple beziehungsweise Google personenbezogene Daten in eigener Verantwortung.\n\nFür diese Verarbeitung gelten die Datenschutzbestimmungen von Apple beziehungsweise Google.'**
  String get privacyS9Body;

  /// No description provided for @privacyS10Title.
  ///
  /// In de, this message translates to:
  /// **'10. Keine Werbung, kein Tracking zu Werbezwecken'**
  String get privacyS10Title;

  /// No description provided for @privacyS10Body.
  ///
  /// In de, this message translates to:
  /// **'FristFix zeigt keine Werbung.\n\nFristFix verkauft keine personenbezogenen Daten.\n\nFristFix vermittelt keine Verträge und erhält keine Anbieter-Provisionen.\n\nWir nutzen deine Fristdaten nicht, um dir Anbieterwechsel, Versicherungen, Verträge oder sonstige kommerzielle Angebote zu verkaufen.'**
  String get privacyS10Body;

  /// No description provided for @privacyS11Title.
  ///
  /// In de, this message translates to:
  /// **'11. Keine automatisierten Entscheidungen'**
  String get privacyS11Title;

  /// No description provided for @privacyS11Body.
  ///
  /// In de, this message translates to:
  /// **'FristFix trifft keine automatisierten Entscheidungen mit rechtlicher Wirkung oder ähnlich erheblicher Beeinträchtigung im Sinne von Art. 22 DSGVO.\n\nDie App erinnert dich lediglich an Daten, die du selbst eingetragen hast.'**
  String get privacyS11Body;

  /// No description provided for @privacyS12Title.
  ///
  /// In de, this message translates to:
  /// **'12. Empfänger personenbezogener Daten'**
  String get privacyS12Title;

  /// No description provided for @privacyS12Body.
  ///
  /// In de, this message translates to:
  /// **'Personenbezogene Daten können, soweit erforderlich, an folgende Kategorien von Empfängern übermittelt werden:\n\n• technische Dienstleister\n• Hosting- und Cloud-Anbieter\n• Authentifizierungsanbieter\n• App-Store-Betreiber\n• Support- und Wartungsdienstleister\n• Behörden, sofern gesetzlich erforderlich\n\nEine Weitergabe zu Werbezwecken findet nicht statt.'**
  String get privacyS12Body;

  /// No description provided for @privacyS13Title.
  ///
  /// In de, this message translates to:
  /// **'13. Drittlandübermittlungen'**
  String get privacyS13Title;

  /// No description provided for @privacyS13Body.
  ///
  /// In de, this message translates to:
  /// **'Bei der Nutzung von Firebase, Google-Diensten, Apple oder Google Play kann eine Verarbeitung personenbezogener Daten außerhalb der Europäischen Union beziehungsweise des Europäischen Wirtschaftsraums stattfinden.\n\nSoweit Daten in Drittländer übertragen werden, erfolgt dies nur unter Beachtung der gesetzlichen Voraussetzungen, insbesondere auf Grundlage geeigneter Garantien wie Standardvertragsklauseln, Angemessenheitsbeschlüssen oder vergleichbarer Schutzmechanismen.'**
  String get privacyS13Body;

  /// No description provided for @privacyS14Title.
  ///
  /// In de, this message translates to:
  /// **'14. Speicherdauer'**
  String get privacyS14Title;

  /// No description provided for @privacyS14Body.
  ///
  /// In de, this message translates to:
  /// **'Wir speichern personenbezogene Daten nur so lange, wie es für die jeweiligen Zwecke erforderlich ist.\n\nLokal gespeicherte Fristen bleiben auf deinem Gerät gespeichert, bis du sie löschst, archivierst, die App-Daten entfernst oder die App löschst.\n\nCloud-Backup-Daten bleiben gespeichert, solange dein Konto besteht oder bis du die Daten löschst.'**
  String get privacyS14Body;

  /// No description provided for @privacyS15Title.
  ///
  /// In de, this message translates to:
  /// **'15. Deine Rechte'**
  String get privacyS15Title;

  /// No description provided for @privacyS15Body.
  ///
  /// In de, this message translates to:
  /// **'Du hast nach Maßgabe der DSGVO insbesondere folgende Rechte:\n\n• Recht auf Auskunft\n• Recht auf Berichtigung\n• Recht auf Löschung\n• Recht auf Einschränkung der Verarbeitung\n• Recht auf Datenübertragbarkeit\n• Recht auf Widerspruch gegen bestimmte Verarbeitungen\n• Recht auf Widerruf erteilter Einwilligungen\n• Recht auf Beschwerde bei einer Datenschutzaufsichtsbehörde'**
  String get privacyS15Body;

  /// No description provided for @privacyS16Title.
  ///
  /// In de, this message translates to:
  /// **'16. Widerruf von Einwilligungen'**
  String get privacyS16Title;

  /// No description provided for @privacyS16Body.
  ///
  /// In de, this message translates to:
  /// **'Wenn eine Verarbeitung auf deiner Einwilligung beruht, kannst du diese Einwilligung jederzeit mit Wirkung für die Zukunft widerrufen.\n\nBeispiel: Du kannst Push-Benachrichtigungen jederzeit in den Systemeinstellungen deines Geräts deaktivieren.'**
  String get privacyS16Body;

  /// No description provided for @privacyS17Title.
  ///
  /// In de, this message translates to:
  /// **'17. Löschung deiner Daten'**
  String get privacyS17Title;

  /// No description provided for @privacyS17Body.
  ///
  /// In de, this message translates to:
  /// **'Du kannst gespeicherte Fristen in der App löschen.\n\nWenn du ein Konto nutzt, kannst du die Löschung deiner personenbezogenen Daten oder deines Kontos über folgende E-Mail-Adresse verlangen:\n\nappfactorymalaga@gmail.com\n\nOptional in der App: Wenn eine Konto-Löschfunktion implementiert ist, kannst du dein Konto auch direkt in den Einstellungen löschen.'**
  String get privacyS17Body;

  /// No description provided for @privacyS18Title.
  ///
  /// In de, this message translates to:
  /// **'18. Datensicherheit'**
  String get privacyS18Title;

  /// No description provided for @privacyS18Body.
  ///
  /// In de, this message translates to:
  /// **'Wir treffen technische und organisatorische Maßnahmen, um personenbezogene Daten vor Verlust, Missbrauch, unbefugtem Zugriff und unbefugter Offenlegung zu schützen.\n\nDazu gehören je nach Implementierung insbesondere:\n\n• lokale Speicherung auf dem Gerät\n• Zugriffsbeschränkungen\n• verschlüsselte Übertragung, soweit Cloud-Dienste genutzt werden\n• Zugriff nur auf erforderliche Daten\n• sichere Authentifizierungsverfahren\n• regelmäßige technische Updates'**
  String get privacyS18Body;

  /// No description provided for @privacyS19Title.
  ///
  /// In de, this message translates to:
  /// **'19. Kinder und Jugendliche'**
  String get privacyS19Title;

  /// No description provided for @privacyS19Body.
  ///
  /// In de, this message translates to:
  /// **'FristFix richtet sich nicht gezielt an Kinder unter 16 Jahren.\n\nWenn du jünger als 16 Jahre bist, solltest du FristFix nur mit Zustimmung deiner Eltern oder Erziehungsberechtigten verwenden.'**
  String get privacyS19Body;

  /// No description provided for @privacyS20Title.
  ///
  /// In de, this message translates to:
  /// **'20. Änderungen dieser Datenschutzerklärung'**
  String get privacyS20Title;

  /// No description provided for @privacyS20Body.
  ///
  /// In de, this message translates to:
  /// **'Wir können diese Datenschutzerklärung anpassen, wenn sich Funktionen der App, eingesetzte Dienste oder rechtliche Anforderungen ändern.\n\nDie jeweils aktuelle Version ist in der App unter „Datenschutz\" abrufbar.'**
  String get privacyS20Body;

  /// No description provided for @privacyS21Title.
  ///
  /// In de, this message translates to:
  /// **'21. Kontakt'**
  String get privacyS21Title;

  /// No description provided for @privacyS21Body.
  ///
  /// In de, this message translates to:
  /// **'Bei Fragen zum Datenschutz kannst du uns kontaktieren:\n\nPhilipp Schaefer\nCortijo las padillas 2\n29749 Almayate\nSpanien\nE-Mail: appfactorymalaga@gmail.com'**
  String get privacyS21Body;

  /// No description provided for @termsTitle.
  ///
  /// In de, this message translates to:
  /// **'AGB'**
  String get termsTitle;

  /// No description provided for @termsHeadline.
  ///
  /// In de, this message translates to:
  /// **'Allgemeine Geschäftsbedingungen\nfür FristFix'**
  String get termsHeadline;

  /// No description provided for @termsLastUpdated.
  ///
  /// In de, this message translates to:
  /// **'Stand: 30.04.2026'**
  String get termsLastUpdated;

  /// No description provided for @termsS1Title.
  ///
  /// In de, this message translates to:
  /// **'1. Anbieter'**
  String get termsS1Title;

  /// No description provided for @termsS1Body.
  ///
  /// In de, this message translates to:
  /// **'Diese Allgemeinen Geschäftsbedingungen gelten für die Nutzung der App „FristFix\".\n\nAnbieter der App ist:\n\nPhilipp Schaefer\nCortijo las padillas 2\n29749 Almayate\nSpanien\nE-Mail: appfactorymalaga@gmail.com\n\nNachfolgend „wir\", „uns\" oder „Anbieter\" genannt.'**
  String get termsS1Body;

  /// No description provided for @termsS2Title.
  ///
  /// In de, this message translates to:
  /// **'2. Gegenstand der App'**
  String get termsS2Title;

  /// No description provided for @termsS2Body.
  ///
  /// In de, this message translates to:
  /// **'FristFix ist eine App zur manuellen Verwaltung und Erinnerung an Fristen, Termine und sonstige wichtige Daten.\n\nNutzer können in der App beispielsweise folgende Fristen speichern:\n\n• Kündigungsfristen\n• Vertragsfristen\n• Ablaufdaten von Ausweisen oder Reisepässen\n• TÜV-Termine\n• Versicherungsfristen\n• Steuertermine\n• Schul-, Kita- oder Behördenfristen\n• sonstige persönliche Erinnerungen\n\nFristFix ist kein Vergleichsportal, vermittelt keine Verträge, bietet keine Rechtsberatung und ersetzt keine eigenständige Prüfung von Vertragsunterlagen, gesetzlichen Fristen oder behördlichen Vorgaben.'**
  String get termsS2Body;

  /// No description provided for @termsS3Title.
  ///
  /// In de, this message translates to:
  /// **'3. Nutzung ohne Konto'**
  String get termsS3Title;

  /// No description provided for @termsS3Body.
  ///
  /// In de, this message translates to:
  /// **'FristFix kann grundsätzlich ohne Konto genutzt werden.\n\nIn diesem Fall werden die eingegebenen Fristen lokal auf dem Gerät des Nutzers gespeichert.\n\nOhne Konto erfolgt kein automatischer Cloud-Sync und kein automatisches Backup. Bei Verlust des Geräts, Löschung der App oder Zurücksetzen des Geräts können lokal gespeicherte Daten verloren gehen.'**
  String get termsS3Body;

  /// No description provided for @termsS4Title.
  ///
  /// In de, this message translates to:
  /// **'4. Optionales Konto und Backup'**
  String get termsS4Title;

  /// No description provided for @termsS4Body.
  ///
  /// In de, this message translates to:
  /// **'Nutzer können optional ein Konto erstellen, um Funktionen wie Backup, Wiederherstellung oder spätere Synchronisierung zu nutzen.\n\nEin Konto ist für die grundlegende Nutzung der App nicht erforderlich, kann aber für bestimmte Zusatzfunktionen notwendig sein.\n\nDie Einzelheiten zur Datenverarbeitung ergeben sich aus der Datenschutzerklärung.'**
  String get termsS4Body;

  /// No description provided for @termsS5Title.
  ///
  /// In de, this message translates to:
  /// **'5. Kostenlose Nutzung'**
  String get termsS5Title;

  /// No description provided for @termsS5Body.
  ///
  /// In de, this message translates to:
  /// **'FristFix ist vollständig kostenlos nutzbar. Es gibt keine kostenpflichtigen Zusatzfunktionen, kein Abonnement und keine In-App-Käufe.\n\nAlle Funktionen der App, insbesondere die Anzahl speicherbarer Fristen, Erinnerungen, Wiederholungen und die Kalenderansicht, stehen allen Nutzern uneingeschränkt zur Verfügung.'**
  String get termsS5Body;

  /// No description provided for @termsS6Title.
  ///
  /// In de, this message translates to:
  /// **'6. Verantwortung des Nutzers'**
  String get termsS6Title;

  /// No description provided for @termsS6Body.
  ///
  /// In de, this message translates to:
  /// **'Der Nutzer ist selbst dafür verantwortlich, dass die von ihm eingegebenen Daten richtig, vollständig und aktuell sind.\n\nDies betrifft insbesondere:\n\n• Fristdaten\n• Kündigungsfristen\n• Vertragslaufzeiten\n• Erinnerungszeitpunkte\n• Anbieterangaben\n• Notizen\n• sonstige relevante Informationen\n\nDer Nutzer ist außerdem selbst dafür verantwortlich, wichtige Fristen anhand der jeweiligen Originalunterlagen, Verträge, behördlichen Schreiben oder gesetzlichen Vorgaben zu prüfen.\n\nFristFix erinnert nur an die vom Nutzer eingegebenen oder bestätigten Daten. Die App kann nicht garantieren, dass eine Frist rechtlich, vertraglich oder tatsächlich korrekt ist.'**
  String get termsS6Body;

  /// No description provided for @termsS7Title.
  ///
  /// In de, this message translates to:
  /// **'7. Keine Rechts-, Steuer- oder Vertragsberatung'**
  String get termsS7Title;

  /// No description provided for @termsS7Body.
  ///
  /// In de, this message translates to:
  /// **'FristFix bietet keine Rechtsberatung, Steuerberatung, Finanzberatung oder Vertragsberatung.\n\nDie App unterstützt Nutzer lediglich organisatorisch dabei, selbst eingetragene Fristen im Blick zu behalten.\n\nFristFix ersetzt insbesondere nicht:\n\n• die Prüfung von Verträgen\n• die Prüfung gesetzlicher Fristen\n• die Beratung durch Rechtsanwälte\n• die Beratung durch Steuerberater\n• die Beratung durch Verbraucherzentralen\n• die Prüfung durch Behörden oder Vertragspartner'**
  String get termsS7Body;

  /// No description provided for @termsS8Title.
  ///
  /// In de, this message translates to:
  /// **'8. Erinnerungen und Benachrichtigungen'**
  String get termsS8Title;

  /// No description provided for @termsS8Body.
  ///
  /// In de, this message translates to:
  /// **'FristFix kann Nutzer an gespeicherte Fristen erinnern.\n\nBenachrichtigungen können jedoch von verschiedenen Faktoren abhängen, insbesondere:\n\n• Geräteeinstellungen\n• Betriebssystemeinstellungen\n• aktivierten oder deaktivierten Push-Berechtigungen\n• Energiesparmodus\n• Internetverbindung\n• App-Berechtigungen\n• technischen Störungen\n• Änderungen am Betriebssystem\n• Löschung oder Deaktivierung der App\n\nWir übernehmen keine Garantie dafür, dass jede Erinnerung zu jedem Zeitpunkt fehlerfrei, rechtzeitig oder überhaupt angezeigt wird.\n\nDer Nutzer bleibt selbst dafür verantwortlich, wichtige Fristen eigenständig zu prüfen und einzuhalten.'**
  String get termsS8Body;

  /// No description provided for @termsS9Title.
  ///
  /// In de, this message translates to:
  /// **'9. Keine Garantie für Fristen'**
  String get termsS9Title;

  /// No description provided for @termsS9Body.
  ///
  /// In de, this message translates to:
  /// **'FristFix übernimmt keine Garantie dafür, dass gespeicherte Fristen korrekt, vollständig, rechtzeitig, rechtlich zutreffend oder wirtschaftlich sinnvoll sind.\n\nInsbesondere übernehmen wir keine Garantie dafür, dass:\n\n• eine Kündigungsfrist korrekt berechnet wurde\n• ein Vertragsende richtig erfasst wurde\n• ein behördlicher Termin zutreffend gespeichert wurde\n• ein Nutzer rechtzeitig an eine Frist erinnert wird\n• eine Frist nicht versäumt wird\n• durch die Nutzung der App Kosten, Nachteile oder Schäden vermieden werden\n\nFristFix ist eine organisatorische Erinnerungs- und Planungshilfe. Die Verantwortung für die Einhaltung von Fristen liegt beim Nutzer.'**
  String get termsS9Body;

  /// No description provided for @termsS10Title.
  ///
  /// In de, this message translates to:
  /// **'10. Haftung bei verpassten Fristen'**
  String get termsS10Title;

  /// No description provided for @termsS10Body.
  ///
  /// In de, this message translates to:
  /// **'Der Nutzer erkennt an, dass FristFix lediglich eine unterstützende Erinnerungsfunktion bereitstellt.\n\nWir haften nicht für Schäden, Kosten, Nachteile, Vertragsverlängerungen, versäumte Kündigungen, verpasste Termine, behördliche Nachteile oder sonstige Folgen, die dadurch entstehen, dass eine Frist nicht, falsch oder verspätet eingehalten wird, soweit dies gesetzlich zulässig ist.\n\nDies gilt insbesondere, wenn die Fristversäumnis beruht auf:\n\n• falschen oder unvollständigen Eingaben des Nutzers\n• nicht aktualisierten Daten\n• deaktivierten Benachrichtigungen\n• fehlenden App-Berechtigungen\n• Geräteverlust\n• Löschung der App\n• technischen Störungen des Geräts\n• Betriebssystemproblemen\n• fehlender Internetverbindung\n• App-Store-, Firebase- oder sonstigen Drittanbieter-Störungen\n• unterlassener Prüfung der Originalunterlagen durch den Nutzer\n\nDie Pflicht des Nutzers, wichtige Fristen selbst zu prüfen und geeignete eigene Sicherungsmaßnahmen zu treffen, bleibt unberührt.'**
  String get termsS10Body;

  /// No description provided for @termsS11Title.
  ///
  /// In de, this message translates to:
  /// **'11. Gesetzliche Haftungsgrenzen'**
  String get termsS11Title;

  /// No description provided for @termsS11Body.
  ///
  /// In de, this message translates to:
  /// **'Unsere Haftung ist nicht ausgeschlossen oder beschränkt bei:\n\n• Vorsatz\n• grober Fahrlässigkeit\n• Verletzung von Leben, Körper oder Gesundheit\n• zwingender gesetzlicher Haftung\n• Ansprüchen nach dem Produkthaftungsgesetz\n• Verletzung wesentlicher Vertragspflichten, soweit gesetzlich erforderlich\n\nBei leicht fahrlässiger Verletzung wesentlicher Vertragspflichten ist die Haftung, soweit gesetzlich zulässig, auf den vorhersehbaren, vertragstypischen Schaden begrenzt.\n\nWesentliche Vertragspflichten sind solche Pflichten, deren Erfüllung die ordnungsgemäße Durchführung des Vertrags überhaupt erst ermöglicht und auf deren Einhaltung der Nutzer regelmäßig vertrauen darf.\n\nIm Übrigen ist die Haftung, soweit gesetzlich zulässig, ausgeschlossen.'**
  String get termsS11Body;

  /// No description provided for @termsS12Title.
  ///
  /// In de, this message translates to:
  /// **'12. Verfügbarkeit der App'**
  String get termsS12Title;

  /// No description provided for @termsS12Body.
  ///
  /// In de, this message translates to:
  /// **'Wir bemühen uns um einen zuverlässigen Betrieb der App.\n\nWir gewährleisten jedoch keine ununterbrochene, fehlerfreie oder jederzeit verfügbare Nutzung.\n\nDie Verfügbarkeit kann insbesondere eingeschränkt sein durch:\n\n• Wartungsarbeiten\n• technische Störungen\n• Updates\n• Betriebssystemänderungen\n• App-Store-Vorgaben\n• Störungen bei Drittanbietern\n• höhere Gewalt'**
  String get termsS12Body;

  /// No description provided for @termsS13Title.
  ///
  /// In de, this message translates to:
  /// **'13. Drittanbieter'**
  String get termsS13Title;

  /// No description provided for @termsS13Body.
  ///
  /// In de, this message translates to:
  /// **'Für bestimmte Funktionen können Drittanbieter eingesetzt werden, insbesondere:\n\n• Apple App Store\n• Google Play\n• Firebase\n• gegebenenfalls weitere technische Dienstleister\n\nFür Dienste und Systeme dieser Drittanbieter gelten ergänzend deren jeweilige Nutzungs- und Datenschutzbedingungen.\n\nWir haften nicht für Störungen oder Ausfälle, die im Verantwortungsbereich von Drittanbietern liegen, soweit gesetzlich zulässig.'**
  String get termsS13Body;

  /// No description provided for @termsS14Title.
  ///
  /// In de, this message translates to:
  /// **'14. Pflichten des Nutzers'**
  String get termsS14Title;

  /// No description provided for @termsS14Body.
  ///
  /// In de, this message translates to:
  /// **'Der Nutzer verpflichtet sich, die App nur rechtmäßig zu verwenden.\n\nUnzulässig ist insbesondere:\n\n• missbräuchliche Nutzung der App\n• Manipulation der App\n• Nutzung automatisierter Zugriffe ohne Erlaubnis\n• Eingabe rechtswidriger Inhalte\n• Verletzung von Rechten Dritter'**
  String get termsS14Body;

  /// No description provided for @termsS15Title.
  ///
  /// In de, this message translates to:
  /// **'15. Änderungen der App'**
  String get termsS15Title;

  /// No description provided for @termsS15Body.
  ///
  /// In de, this message translates to:
  /// **'Wir dürfen die App weiterentwickeln, verbessern, ändern oder einzelne Funktionen anpassen, soweit dies für Nutzer zumutbar ist.\n\nDies kann insbesondere erforderlich sein zur:\n\n• Verbesserung der Sicherheit\n• Fehlerbehebung\n• Anpassung an Betriebssysteme\n• Umsetzung rechtlicher Anforderungen\n• Einführung neuer Funktionen\n• Entfernung nicht mehr unterstützter Funktionen'**
  String get termsS15Body;

  /// No description provided for @termsS16Title.
  ///
  /// In de, this message translates to:
  /// **'16. Änderungen dieser AGB'**
  String get termsS16Title;

  /// No description provided for @termsS16Body.
  ///
  /// In de, this message translates to:
  /// **'Wir können diese AGB ändern, wenn dies aus sachlichen Gründen erforderlich ist, insbesondere bei:\n\n• Änderungen der App-Funktionen\n• Änderungen der Rechtslage\n• Änderungen technischer Abläufe\n• Anpassungen an App-Store-Vorgaben\n\nÜber wesentliche Änderungen informieren wir Nutzer in geeigneter Weise.'**
  String get termsS16Body;

  /// No description provided for @termsS17Title.
  ///
  /// In de, this message translates to:
  /// **'17. Datenschutz'**
  String get termsS17Title;

  /// No description provided for @termsS17Body.
  ///
  /// In de, this message translates to:
  /// **'Informationen zur Verarbeitung personenbezogener Daten enthält unsere Datenschutzerklärung.\n\nDiese ist in der App unter „Datenschutz\" abrufbar.'**
  String get termsS17Body;

  /// No description provided for @termsS18Title.
  ///
  /// In de, this message translates to:
  /// **'18. Anwendbares Recht'**
  String get termsS18Title;

  /// No description provided for @termsS18Body.
  ///
  /// In de, this message translates to:
  /// **'Es gilt das Recht der Bundesrepublik Deutschland unter Ausschluss des UN-Kaufrechts.\n\nWenn der Nutzer Verbraucher ist und seinen gewöhnlichen Aufenthalt in einem anderen Staat der Europäischen Union hat, bleiben zwingende Verbraucherschutzvorschriften dieses Staates unberührt.'**
  String get termsS18Body;

  /// No description provided for @termsS19Title.
  ///
  /// In de, this message translates to:
  /// **'19. Streitbeilegung'**
  String get termsS19Title;

  /// No description provided for @termsS19Body.
  ///
  /// In de, this message translates to:
  /// **'Die Europäische Kommission stellt eine Plattform zur Online-Streitbeilegung bereit:\n\nhttps://ec.europa.eu/consumers/odr/\n\nWir sind nicht verpflichtet und nicht bereit, an einem Streitbeilegungsverfahren vor einer Verbraucherschlichtungsstelle teilzunehmen, sofern keine gesetzliche Pflicht besteht.'**
  String get termsS19Body;

  /// No description provided for @termsS20Title.
  ///
  /// In de, this message translates to:
  /// **'20. Schlussbestimmungen'**
  String get termsS20Title;

  /// No description provided for @termsS20Body.
  ///
  /// In de, this message translates to:
  /// **'Sollten einzelne Bestimmungen dieser AGB unwirksam sein oder werden, bleibt die Wirksamkeit der übrigen Bestimmungen unberührt.\n\nAnstelle der unwirksamen Bestimmung gelten die gesetzlichen Vorschriften.'**
  String get termsS20Body;

  /// No description provided for @termsS21Title.
  ///
  /// In de, this message translates to:
  /// **'21. Kontakt'**
  String get termsS21Title;

  /// No description provided for @termsS21Body.
  ///
  /// In de, this message translates to:
  /// **'Bei Fragen zu diesen AGB erreichst du uns unter:\n\nPhilipp Schaefer\nCortijo las padillas 2\n29749 Almayate\nSpanien\nE-Mail: appfactorymalaga@gmail.com'**
  String get termsS21Body;

  /// No description provided for @notificationChannelName.
  ///
  /// In de, this message translates to:
  /// **'Fristen-Erinnerungen'**
  String get notificationChannelName;

  /// No description provided for @notificationChannelDescription.
  ///
  /// In de, this message translates to:
  /// **'Erinnerungen an wichtige Fristen'**
  String get notificationChannelDescription;

  /// No description provided for @notificationTestTitle.
  ///
  /// In de, this message translates to:
  /// **'FristFix Test'**
  String get notificationTestTitle;

  /// No description provided for @notificationTestBody.
  ///
  /// In de, this message translates to:
  /// **'Benachrichtigungen funktionieren!'**
  String get notificationTestBody;

  /// No description provided for @notificationBodyWithRecurrence.
  ///
  /// In de, this message translates to:
  /// **'{typeLabel}: {reminderLabel} ({recurrenceLabel})'**
  String notificationBodyWithRecurrence(
    String typeLabel,
    String reminderLabel,
    String recurrenceLabel,
  );

  /// No description provided for @notificationBody.
  ///
  /// In de, this message translates to:
  /// **'{typeLabel}: {reminderLabel}'**
  String notificationBody(String typeLabel, String reminderLabel);

  /// No description provided for @notificationDueTodayWithRecurrence.
  ///
  /// In de, this message translates to:
  /// **'{typeLabel} ist heute fällig. ({recurrenceLabel})'**
  String notificationDueTodayWithRecurrence(
    String typeLabel,
    String recurrenceLabel,
  );

  /// No description provided for @notificationDueToday.
  ///
  /// In de, this message translates to:
  /// **'{typeLabel} ist heute fällig.'**
  String notificationDueToday(String typeLabel);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
