// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'FristFix';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonLater => 'Später';

  @override
  String get commonBack => 'Zurück';

  @override
  String get commonNext => 'Weiter';

  @override
  String get commonDelete => 'Löschen';

  @override
  String get commonNone => 'Keine';

  @override
  String get emptyStateNoDeadlinesTitle => 'Noch keine Fristen gespeichert';

  @override
  String get emptyStateNoDeadlinesSubtitle =>
      'Speichere deine erste Frist und FristFix erinnert dich rechtzeitig.';

  @override
  String get commonAddFirstDeadline => 'Erste Frist hinzufügen';

  @override
  String get commonFrequentDeadlines => 'Häufige Fristen';

  @override
  String get snackbarCompletedArchived =>
      'Erledigt. Diese Frist wurde archiviert.';

  @override
  String get snackbarCompletedRecurring =>
      'Erledigt. Nächste Frist wurde erstellt.';

  @override
  String get categoryHandyInternet => 'Handy & Internet';

  @override
  String get categoryStromGas => 'Strom & Gas';

  @override
  String get categoryVersicherung => 'Versicherung';

  @override
  String get categoryAusweisPass => 'Ausweis & Pass';

  @override
  String get categoryAutoTuev => 'Auto & TÜV';

  @override
  String get categoryWohnungMiete => 'Wohnung & Miete';

  @override
  String get categorySteuer => 'Steuer';

  @override
  String get categorySchuleKita => 'Schule & Kita';

  @override
  String get categoryGesundheit => 'Gesundheit';

  @override
  String get categoryFitnessWellness => 'Fitness & Wellness';

  @override
  String get categorySonstiges => 'Sonstiges';

  @override
  String get typeKuendigungsfristLabel => 'Kündigungsfrist';

  @override
  String get typeKuendigungsfristDescription =>
      'Für Verträge, Abos, Versicherungen';

  @override
  String get typeAblaufdatumLabel => 'Ablaufdatum';

  @override
  String get typeAblaufdatumDescription => 'Für Ausweis, Pass, TÜV, Dokumente';

  @override
  String get typeTerminLabel => 'Termin';

  @override
  String get typeTerminDescription => 'Für Arzt, Behörde, Steuer, Schule';

  @override
  String get typeGesundheitFitnessLabel => 'Gesundheit & Fitness';

  @override
  String get typeGesundheitFitnessDescription => 'Für Medizin, Gym, Vitamine';

  @override
  String get typeGeburtstagLabel => 'Geburtstag';

  @override
  String get typeGeburtstagDescription => 'Für Familie, Freunde, Kollegen';

  @override
  String get typeEigeneErinnerungLabel => 'Eigene Erinnerung';

  @override
  String get typeEigeneErinnerungDescription => 'Für alles andere';

  @override
  String get statusImBlick => 'Im Blick';

  @override
  String get statusBaldWichtig => 'Bald wichtig';

  @override
  String get statusKritisch => 'Kritisch';

  @override
  String get statusBittePruefen => 'Bitte prüfen';

  @override
  String get statusErledigt => 'Erledigt';

  @override
  String get recurrenceNone => 'Keine Wiederholung';

  @override
  String get recurrenceWeekly => 'Wöchentlich';

  @override
  String get recurrenceMonthly => 'Monatlich';

  @override
  String get recurrenceHalfYearly => 'Halbjährlich';

  @override
  String get recurrenceYearly => 'Jährlich';

  @override
  String get recurrenceCustom => 'Benutzerdefiniert';

  @override
  String recurrenceUnitDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tage',
      one: 'Tag',
    );
    return '$_temp0';
  }

  @override
  String recurrenceUnitWeeks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wochen',
      one: 'Woche',
    );
    return '$_temp0';
  }

  @override
  String recurrenceUnitMonths(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Monate',
      one: 'Monat',
    );
    return '$_temp0';
  }

  @override
  String recurrenceUnitYears(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jahre',
      one: 'Jahr',
    );
    return '$_temp0';
  }

  @override
  String recurrenceCustomLabel(int interval, String unit) {
    return 'Alle $interval $unit';
  }

  @override
  String get recurrenceOnce => 'Einmalig';

  @override
  String reminderDaysBefore(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage vorher',
      one: '1 Tag vorher',
    );
    return '$_temp0';
  }

  @override
  String reminderWeeksBefore(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wochen vorher',
      one: '1 Woche vorher',
    );
    return '$_temp0';
  }

  @override
  String reminderMonthsBefore(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Monate vorher',
      one: '1 Monat vorher',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Stunden vorher',
      one: '1 Stunde vorher',
    );
    return '$_temp0';
  }

  @override
  String reminderMinutesBefore(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Minuten vorher',
      one: '1 Minute vorher',
    );
    return '$_temp0';
  }

  @override
  String reminderAbsolute(int day, int month, String time) {
    return 'Am $day.$month. um $time Uhr';
  }

  @override
  String get reminderUnknown => 'Unbekannt';

  @override
  String get remindersNone => 'Keine Erinnerungen';

  @override
  String remindersSummary(String parts) {
    return '$parts vorher';
  }

  @override
  String get remindersSelectAny => 'Wähle beliebig viele Erinnerungen.';

  @override
  String get recurrenceCustomIntervalLabel => 'Benutzerdefiniertes Intervall';

  @override
  String get recurrenceEvery => 'Alle';

  @override
  String daysRemainingOverdue(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vor $count Tagen fällig',
      one: 'Vor 1 Tag fällig',
    );
    return '$_temp0';
  }

  @override
  String get daysRemainingToday => 'Heute fällig';

  @override
  String daysRemainingFuture(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Tage',
      one: 'Noch 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get suggestionHandyvertrag => 'Handyvertrag';

  @override
  String get suggestionAusweis => 'Ausweis';

  @override
  String get suggestionTuev => 'TÜV';

  @override
  String get suggestionVersicherung => 'Versicherung';

  @override
  String get suggestionSteuer => 'Steuer';

  @override
  String get suggestionStromvertrag => 'Stromvertrag';

  @override
  String get suggestionReisepass => 'Reisepass';

  @override
  String get suggestionFuehrerschein => 'Führerschein';

  @override
  String get suggestionMietvertrag => 'Mietvertrag';

  @override
  String get suggestionFitnessstudio => 'Fitnessstudio';

  @override
  String get suggestionStreamingAbo => 'Streaming-Abo';

  @override
  String get suggestionKitaAnmeldung => 'Kita-Anmeldung';

  @override
  String get suggestionVorsorgetermin => 'Vorsorgetermin';

  @override
  String get suggestionGarantie => 'Garantie';

  @override
  String calendarExportDescriptionProvider(String provider) {
    return 'Anbieter: $provider';
  }

  @override
  String get calendarExportDescriptionFooter => 'Erinnerung von FristFix';

  @override
  String get calendarExportAdded => 'Frist wurde zum Kalender hinzugefügt.';

  @override
  String get calendarExportCancelled => 'Kalender-Export wurde abgebrochen.';

  @override
  String get calendarExportUnsupported =>
      'Kalender-Export wird auf diesem Gerät nicht unterstützt.';

  @override
  String get onboardingValueHeadline =>
      'Nie wieder wichtige\nFristen verpassen.';

  @override
  String get onboardingValueSubtitle =>
      'FristFix erinnert dich rechtzeitig an Verträge, Ausweise, Auto, Steuer und Papierkram.';

  @override
  String get onboardingValueBadge =>
      'Privat. Werbefrei. Ohne Anbieter-Provisionen.';

  @override
  String get onboardingGetStarted => 'Loslegen';

  @override
  String get onboardingAhaHeadline => 'Was möchtest du nicht\nmehr vergessen?';

  @override
  String get onboardingAhaSubtitle =>
      'FristFix hilft dir bei typischen Fristen im Alltag.';

  @override
  String get onboardingAhaPersonalausweis => 'Personalausweis';

  @override
  String get onboardingAhaReisepass => 'Reisepass';

  @override
  String get onboardingAhaTuev => 'TÜV';

  @override
  String get onboardingAhaHandyvertrag => 'Handyvertrag';

  @override
  String get onboardingAhaVersicherung => 'Versicherung';

  @override
  String get onboardingAhaSteuertermin => 'Steuertermin';

  @override
  String get onboardingAhaKitaSchule => 'Kita/Schule';

  @override
  String get onboardingAhaGeburtstag => 'Geburtstag';

  @override
  String get onboardingAhaEigeneErinnerung => 'Eigene Erinnerung';

  @override
  String get onboardingAhaFootnote =>
      'Du kannst später jede Frist selbst eintragen.';

  @override
  String get onboardingTrustHeadline => 'Deine Fristen bleiben\ndeine Sache.';

  @override
  String get onboardingTrustSubtitle =>
      'FristFix ist kein Vergleichsportal. Wir zeigen keine Werbung, vermitteln keine Verträge und verkaufen keine Daten.';

  @override
  String get onboardingTrustRow1Title => 'Keine Vertragsabschlüsse';

  @override
  String get onboardingTrustRow1Text =>
      'FristFix erinnert dich nur. Du entscheidest selbst.';

  @override
  String get onboardingTrustRow2Title => 'Keine Anbieter-Provisionen';

  @override
  String get onboardingTrustRow2Text =>
      'Wir verdienen nicht an Wechseln oder Kündigungen.';

  @override
  String get onboardingTrustRow3Title => 'Ohne Konto nutzbar';

  @override
  String get onboardingTrustRow3Text =>
      'Deine Fristen bleiben lokal auf deinem Gerät, solange du kein Backup aktivierst.';

  @override
  String get onboardingTrustFootnote =>
      'Wir speichern nur, was du für deine Fristen einträgst.';

  @override
  String get onboardingTrustToOverview => 'Zur Übersicht';

  @override
  String get navOverview => 'Übersicht';

  @override
  String get navCalendar => 'Kalender';

  @override
  String get navDeadlines => 'Fristen';

  @override
  String get navAdd => 'Hinzufügen';

  @override
  String get dashboardTitleBadWeek => 'Bitte prüfen';

  @override
  String get dashboardTitleGoodWeek => 'Alles im Blick';

  @override
  String dashboardCriticalCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fristen sind bald erreicht.',
      one: 'Eine Frist ist bald erreicht.',
    );
    return '$_temp0';
  }

  @override
  String get dashboardNoCritical => 'Keine kritischen Fristen diese Woche.';

  @override
  String get dashboardSoonImportant => 'Bald wichtig';

  @override
  String get dashboardInSight => 'Im Blick';

  @override
  String get dashboardAllGoodTitle => 'Du bist gut vorbereitet.';

  @override
  String get dashboardAllGoodSubtitle =>
      'Wir erinnern dich rechtzeitig, wenn eine Frist wichtig wird.';

  @override
  String get deadlinesTitle => 'Meine Fristen';

  @override
  String get deadlinesSubtitle => 'Alles, was du nicht vergessen möchtest.';

  @override
  String get deadlinesFilterAll => 'Alle';

  @override
  String get deadlinesFilterSoonImportant => 'Bald wichtig';

  @override
  String get deadlinesFilterCritical => 'Kritisch';

  @override
  String get deadlinesFilterContracts => 'Verträge';

  @override
  String get deadlinesFilterIds => 'Ausweise';

  @override
  String get deadlinesFilterCar => 'Auto';

  @override
  String get deadlinesFilterHousing => 'Wohnung';

  @override
  String get deadlinesFilterTax => 'Steuer';

  @override
  String get deadlinesFilterDone => 'Erledigt';

  @override
  String get deadlinesEmptyDoneTitle => 'Keine erledigten Fristen';

  @override
  String get deadlinesEmptyDoneSubtitle => 'Erledigte Fristen erscheinen hier.';

  @override
  String get deadlinesEmptyCategoryTitle => 'Keine Fristen in dieser Kategorie';

  @override
  String get deadlinesEmptyCategorySubtitle =>
      'Alles entspannt. Wir melden uns rechtzeitig.';

  @override
  String get calendarTitle => 'Fristenkalender';

  @override
  String get calendarSubtitle =>
      'Deine gespeicherten Fristen im Monatsüberblick.';

  @override
  String get calendarMonthEmpty =>
      'Alles ruhig in diesem Monat.\nHier erscheinen deine gespeicherten Fristen.';

  @override
  String get calendarDayEmpty => 'Keine Fristen an diesem Tag.';

  @override
  String calendarDayCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fristen an diesem Tag',
      one: '1 Frist an diesem Tag',
    );
    return '$_temp0';
  }

  @override
  String get addDeadlineTitleNew => 'Frist hinzufügen';

  @override
  String get addDeadlineTitleSaved => 'Frist gespeichert';

  @override
  String get addDeadlineStep1Headline => 'Was möchtest du speichern?';

  @override
  String get addDeadlineFormHeadline => 'Details eintragen';

  @override
  String get addDeadlineNameLabelDefault => 'Name';

  @override
  String get addDeadlineNameLabelBirthday => 'Name der Person';

  @override
  String get addDeadlineNameHintCancellation => 'z. B. Handyvertrag Vodafone';

  @override
  String get addDeadlineNameHintExpiry => 'z. B. Personalausweis, Reisepass';

  @override
  String get addDeadlineNameHintAppointment => 'z. B. Steuerberater, Bürgeramt';

  @override
  String get addDeadlineNameHintBirthday => 'z. B. Mama, Max, Lisa';

  @override
  String get addDeadlineNameHintCustom =>
      'z. B. Wohnung kündigen, Reifen wechseln';

  @override
  String get addDeadlineNameHintDefault => 'Name der Frist';

  @override
  String get addDeadlineProviderLabelDefault => 'Anbieter (optional)';

  @override
  String get addDeadlineProviderLabelExpiry =>
      'Ausstellende Behörde (optional)';

  @override
  String get addDeadlineProviderHintCancellation =>
      'z. B. Vodafone, Allianz, E.ON';

  @override
  String get addDeadlineProviderHintExpiry => 'z. B. Bürgeramt, Landratsamt';

  @override
  String get addDeadlineProviderHintDefault => 'z. B. Anbieter';

  @override
  String get addDeadlineContractEndLabel => 'Vertragsende (optional)';

  @override
  String get addDeadlineDateLabelCancellation => 'Spätestes Kündigungsdatum';

  @override
  String get addDeadlineDateLabelExpiry => 'Ablaufdatum';

  @override
  String get addDeadlineDateLabelAppointment => 'Datum des Termins';

  @override
  String get addDeadlineDateLabelBirthday => 'Geburtstag';

  @override
  String get addDeadlineDateLabelCustom => 'Datum';

  @override
  String get addDeadlineDateLabelDefault => 'Relevantes Datum';

  @override
  String get addDeadlineDatePickHint => 'Datum wählen';

  @override
  String get addDeadlineNotesLabel => 'Notiz (optional)';

  @override
  String get addDeadlineNotesHintCancellation =>
      'z. B. Kundennummer, Tarif, Vertragsnummer';

  @override
  String get addDeadlineNotesHintExpiry =>
      'z. B. Ausweisnummer, Ausstellungsdatum';

  @override
  String get addDeadlineNotesHintAppointment =>
      'z. B. Adresse, Unterlagen mitbringen';

  @override
  String get addDeadlineNotesHintBirthday => 'z. B. Geschenkidee, Alter';

  @override
  String get addDeadlineNotesHintCustom => 'z. B. Details, Hinweise';

  @override
  String get addDeadlineNotesHintDefault => 'z. B. Notizen';

  @override
  String get addDeadlineNameMissing => 'Bitte gib einen Namen ein.';

  @override
  String get addDeadlineDateMissing => 'Bitte wähle ein Datum aus.';

  @override
  String get addDeadlineRecurrenceHeadline => 'Wiederholung & Erinnerungen';

  @override
  String get addDeadlineRecurrenceSubtitle =>
      'Stelle ein, wie oft die Frist wiederkehrt und wann wir dich erinnern sollen.';

  @override
  String get addDeadlineNextToSummary => 'Weiter zur Übersicht';

  @override
  String get addDeadlineSummaryHeadline => 'Zusammenfassung';

  @override
  String get addDeadlineSummaryName => 'Name';

  @override
  String get addDeadlineSummaryProvider => 'Anbieter';

  @override
  String get addDeadlineSummaryDate => 'Datum';

  @override
  String get addDeadlineSummaryType => 'Typ';

  @override
  String get addDeadlineSummaryRecurrence => 'Wiederholung';

  @override
  String get addDeadlineSummaryReminders => 'Erinnerungen';

  @override
  String get addDeadlineSave => 'Frist speichern';

  @override
  String get addDeadlineSavedRecurringSubtitle =>
      'Wiederkehrende Frist gespeichert. Wir erinnern dich rechtzeitig.';

  @override
  String get addDeadlineSavedSubtitle => 'Wir erinnern dich rechtzeitig.';

  @override
  String get addDeadlineAddAnother => 'Weitere Frist hinzufügen';

  @override
  String get editDeadlineTitle => 'Bearbeiten';

  @override
  String get editDeadlineNameHint => 'z. B. Handyvertrag Vodafone';

  @override
  String get editDeadlineCategoryLabel => 'Kategorie';

  @override
  String get editDeadlineDateLabel => 'Datum';

  @override
  String get editDeadlineProviderLabel => 'Anbieter (optional)';

  @override
  String get editDeadlineProviderHint => 'z. B. Vodafone';

  @override
  String get editDeadlineNotesLabel => 'Notiz (optional)';

  @override
  String get editDeadlineNotesHint => 'z. B. Kundennummer, Tarif';

  @override
  String get editDeadlineSave => 'Änderungen speichern';

  @override
  String get editDeadlineSaved => 'Gespeichert. Wir erinnern dich rechtzeitig.';

  @override
  String get deadlineDetailsTitle => 'Fristdetails';

  @override
  String get deadlineDetailsNotFound => 'Frist nicht gefunden.';

  @override
  String deadlineDetailsRemindersIntro(String parts) {
    return 'Wir erinnern dich $parts.';
  }

  @override
  String get deadlineDetailsProvider => 'Anbieter';

  @override
  String get deadlineDetailsContractEnd => 'Vertragsende';

  @override
  String get deadlineDetailsCategory => 'Kategorie';

  @override
  String get deadlineDetailsNotes => 'Notiz';

  @override
  String get deadlineDetailsReminders => 'Erinnerungen';

  @override
  String get deadlineDetailsRemindersNone => 'Keine Erinnerungen';

  @override
  String deadlineDetailsRemindersActive(int count, String parts) {
    return '$count aktiv – $parts';
  }

  @override
  String get deadlineDetailsRecurrence => 'Wiederholung';

  @override
  String get deadlineDetailsMarkDoneRecurring =>
      'Erledigt – nächste Frist erstellen';

  @override
  String get deadlineDetailsMarkDone => 'Als erledigt markieren';

  @override
  String get deadlineDetailsStopRecurrence => 'Wiederholung beenden';

  @override
  String get deadlineDetailsStopRecurrenceSnackbar => 'Wiederholung beendet.';

  @override
  String get deadlineDetailsEdit => 'Bearbeiten';

  @override
  String get deadlineDetailsAddToCalendar => 'Zum Kalender hinzufügen';

  @override
  String get deadlineDetailsArchive => 'Archivieren';

  @override
  String get deadlineDetailsArchivedSnackbar => 'Frist archiviert.';

  @override
  String get deadlineDetailsDelete => 'Löschen';

  @override
  String get deadlineDetailsDeleteDialogTitle => 'Frist löschen?';

  @override
  String get deadlineDetailsDeleteDialogBody =>
      'Diese Frist wird unwiderruflich gelöscht.';

  @override
  String get deadlineDetailsDisclaimer =>
      'Bitte prüfe wichtige Fristen immer anhand deiner Originalunterlagen. FristFix hilft dir beim Erinnern, ersetzt aber keine rechtliche oder vertragliche Prüfung.';

  @override
  String get signupTitle => 'Fristen sichern';

  @override
  String get signupMethodHeadline => 'Fristen kostenlos sichern';

  @override
  String get signupMethodSubtitle =>
      'Erstelle ein kostenloses Konto, damit deine Fristen beim Gerätewechsel erhalten bleiben.';

  @override
  String get signupGoogle => 'Mit Google fortfahren';

  @override
  String get signupApple => 'Mit Apple fortfahren';

  @override
  String get signupEmail => 'Mit E-Mail sichern';

  @override
  String get signupTrustHint =>
      'Deine Daten bleiben privat. Wir nutzen dein Konto nur für Backup und Sync.';

  @override
  String get signupLocalHint =>
      'Ohne Konto bleiben deine Fristen nur auf diesem Gerät gespeichert.';

  @override
  String get signupEmailFormHeadline => 'Mit E-Mail sichern';

  @override
  String get signupEmailFormSubtitle =>
      'Gib deine E-Mail-Adresse und ein Passwort ein. Falls du noch kein Konto hast, wird automatisch eines erstellt.';

  @override
  String get signupEmailLabel => 'E-Mail';

  @override
  String get signupEmailHint => 'deine@email.de';

  @override
  String get signupPasswordLabel => 'Passwort';

  @override
  String get signupPasswordForgot => 'Passwort vergessen?';

  @override
  String get signupPasswordHint => 'Mindestens 6 Zeichen';

  @override
  String get signupSaveFree => 'Kostenlos sichern';

  @override
  String get signupErrorGeneric =>
      'Das hat leider nicht geklappt. Bitte versuche es später erneut.';

  @override
  String get signupErrorEmailMissing => 'Bitte gib deine E-Mail-Adresse ein.';

  @override
  String get signupErrorPasswordTooShort =>
      'Das Passwort muss mindestens 6 Zeichen haben.';

  @override
  String get signupErrorEmailMissingForReset =>
      'Bitte gib zuerst deine E-Mail-Adresse ein.';

  @override
  String signupResetEmailSent(String email) {
    return 'E-Mail zum Zurücksetzen wurde an $email gesendet.';
  }

  @override
  String get signupErrorUserNotFound =>
      'Kein Konto mit dieser E-Mail-Adresse gefunden.';

  @override
  String get signupVerificationHint =>
      'Konto erstellt. Bitte bestätige deine E-Mail-Adresse über den Link in deinem Postfach.';

  @override
  String get signupBackupActivated =>
      'Backup aktiviert. Deine Fristen wurden synchronisiert.';

  @override
  String get signupErrorEmailInUse =>
      'Diese E-Mail wird bereits verwendet. Versuche dich anzumelden.';

  @override
  String get signupErrorWrongPassword =>
      'E-Mail oder Passwort ist nicht korrekt.';

  @override
  String get signupErrorInvalidEmail =>
      'Bitte gib eine gültige E-Mail-Adresse ein.';

  @override
  String get signupErrorTooManyRequests =>
      'Zu viele Versuche. Bitte warte einen Moment.';

  @override
  String get signupErrorNetwork =>
      'Keine Internetverbindung. Bitte prüfe dein Netzwerk.';

  @override
  String get signupPromptTitle => 'Fristen kostenlos sichern';

  @override
  String signupPromptBody(int count) {
    return 'Du hast $count wichtige Fristen gespeichert. Erstelle ein kostenloses Konto, damit deine Fristen beim Gerätewechsel erhalten bleiben.';
  }

  @override
  String get signupPromptButton => 'Kostenlos sichern';

  @override
  String get signupPromptLocalHint =>
      'Ohne Konto bleiben deine Fristen nur auf diesem Gerät gespeichert.';

  @override
  String get notificationPrePromptHeadline => 'Rechtzeitig erinnert werden';

  @override
  String get notificationPrePromptBody =>
      'FristFix nutzt Benachrichtigungen, damit du wichtige Fristen nicht verpasst.';

  @override
  String get notificationPrePromptHint =>
      'Du kannst Benachrichtigungen jederzeit in den Systemeinstellungen ändern.';

  @override
  String get notificationPrePromptAllow => 'Benachrichtigungen erlauben';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsSectionAppearance => 'Darstellung';

  @override
  String get settingsAppearanceLabel => 'Erscheinungsbild';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Hell';

  @override
  String get settingsThemeDark => 'Dunkel';

  @override
  String get settingsSectionLanguage => 'Sprache';

  @override
  String get settingsLanguageLabel => 'Sprache';

  @override
  String get settingsLanguageSystem => 'Systemsprache';

  @override
  String get settingsLanguageDe => 'Deutsch';

  @override
  String get settingsLanguageEn => 'Englisch';

  @override
  String get settingsLanguageEs => 'Spanisch';

  @override
  String get settingsSectionNotifications => 'Benachrichtigungen';

  @override
  String get settingsPushNotifications => 'Push-Benachrichtigungen';

  @override
  String get settingsDefaultReminders => 'Standard-Erinnerungen';

  @override
  String get settingsSectionAccount => 'Konto & Backup';

  @override
  String get settingsBackupEnable => 'Backup aktivieren';

  @override
  String get settingsBackupEnableSubtitle =>
      'Fristen beim Gerätewechsel sichern';

  @override
  String get settingsBackupActive => 'Backup aktiv';

  @override
  String get settingsBackupActiveSubtitle => 'Angemeldet';

  @override
  String get settingsSignOut => 'Abmelden';

  @override
  String get settingsDeleteAccount => 'Konto löschen';

  @override
  String get settingsTrustHintLoggedIn =>
      'Mit Backup kannst du deine Fristen beim Gerätewechsel wiederherstellen.';

  @override
  String get settingsTrustHintLoggedOut =>
      'Ohne Konto bleiben deine Fristen nur auf diesem Gerät gespeichert.';

  @override
  String get settingsSectionLegal => 'Rechtliches';

  @override
  String get settingsLegal => 'Rechtliches';

  @override
  String get settingsLegalSubtitle =>
      'Impressum, Datenschutz, AGB und Lizenzen';

  @override
  String get settingsSectionHelp => 'Hilfe & Kontakt';

  @override
  String get settingsContact => 'Kontakt';

  @override
  String get settingsFeedback => 'Feedback geben';

  @override
  String get settingsDeleteData => 'Daten löschen';

  @override
  String get settingsContactEmailSubject => 'Kontakt über FristFix';

  @override
  String get settingsFeedbackEmailSubject => 'FristFix Feedback';

  @override
  String settingsEmailFallback(String email) {
    return 'E-Mail: $email';
  }

  @override
  String get settingsSignOutDialogTitle => 'Abmelden?';

  @override
  String get settingsSignOutDialogBody =>
      'Deine lokalen Fristen bleiben auf diesem Gerät erhalten.';

  @override
  String get settingsSignOutConfirm => 'Abmelden';

  @override
  String get settingsSignOutSnackbar =>
      'Abgemeldet. Deine lokalen Fristen bleiben erhalten.';

  @override
  String get settingsDeleteAccountDialogTitle => 'Konto löschen?';

  @override
  String get settingsDeleteAccountDialogBody =>
      'Dein Konto und alle Cloud-Daten werden unwiderruflich gelöscht. Lokale Fristen bleiben erhalten.';

  @override
  String get settingsDeleteAccountSnackbar =>
      'Konto gelöscht. Deine lokalen Fristen bleiben erhalten.';

  @override
  String get settingsDeleteAccountError =>
      'Bitte melde dich erneut an und versuche es dann nochmal.';

  @override
  String get settingsDeleteDataDialogTitle => 'Alle Daten löschen?';

  @override
  String get settingsDeleteDataDialogBody =>
      'Alle gespeicherten Fristen und Einstellungen werden unwiderruflich gelöscht.';

  @override
  String get settingsDeleteDataSnackbar => 'Alle Fristen wurden gelöscht.';

  @override
  String get settingsVersion => 'FristFix v1.0.0';

  @override
  String get legalOverviewTitle => 'Rechtliches';

  @override
  String get legalOverviewIntro =>
      'Hier findest du alle rechtlichen Informationen zu FristFix.';

  @override
  String get legalOverviewDisclaimer =>
      'FristFix ist eine organisatorische Erinnerungs- und Planungshilfe. Die Verantwortung für die Richtigkeit, Prüfung und Einhaltung von Fristen liegt beim Nutzer.';

  @override
  String get legalOverviewImprint => 'Impressum';

  @override
  String get legalOverviewImprintSubtitle => 'Anbieterkennzeichnung';

  @override
  String get legalOverviewPrivacy => 'Datenschutz';

  @override
  String get legalOverviewPrivacySubtitle =>
      'Wie FristFix mit deinen Daten umgeht';

  @override
  String get legalOverviewTerms => 'AGB';

  @override
  String get legalOverviewTermsSubtitle => 'Nutzungsbedingungen';

  @override
  String get legalOverviewLicenses => 'Lizenzen';

  @override
  String get legalOverviewLicensesSubtitle => 'Open-Source-Lizenzen';

  @override
  String get imprintTitle => 'Impressum';

  @override
  String get imprintHeadline => 'Impressum';

  @override
  String get imprintSection1Title => 'Angaben gemäß § 5 DDG';

  @override
  String get imprintAddressBody =>
      'Philipp Schaefer\nCortijo las padillas 2\n29749 Almayate\nSpanien';

  @override
  String get imprintEmailCopied => 'E-Mail-Adresse kopiert.';

  @override
  String get imprintSection2Title => 'Verantwortlich für den Inhalt';

  @override
  String get imprintSection3Title => 'Hinweis zur App';

  @override
  String get imprintSection3Body =>
      'FristFix ist kein Vergleichsportal, vermittelt keine Verträge und bietet keine Rechts-, Steuer- oder Vertragsberatung.\n\nFristFix ist eine organisatorische Erinnerungs- und Planungshilfe. Die Verantwortung für die Richtigkeit, Prüfung und Einhaltung von Fristen liegt beim Nutzer.';

  @override
  String get privacyTitle => 'Datenschutzerklärung';

  @override
  String get privacyHeadline => 'Datenschutzerklärung\nfür FristFix';

  @override
  String get privacyLastUpdated => 'Stand: 30.04.2026';

  @override
  String get privacyIntro =>
      'Wir freuen uns über dein Interesse an FristFix. Der Schutz deiner Daten ist uns wichtig. FristFix ist eine App, mit der du wichtige Fristen wie Kündigungsfristen, Ausweise, TÜV, Versicherungen, Steuertermine, Wohnungsunterlagen, Schule/Kita und sonstigen Papierkram manuell speichern und dich rechtzeitig erinnern lassen kannst.\n\nFristFix ist vollständig kostenlos, kein Vergleichsportal, vermittelt keine Verträge, zeigt keine Werbung und verdient nicht an Anbieterwechseln oder Kündigungen.';

  @override
  String get privacyS1Title => '1. Verantwortlicher';

  @override
  String get privacyS1Body =>
      'Verantwortlich für die Datenverarbeitung ist:\n\nPhilipp Schaefer\nCortijo las padillas 2\n29749 Almayate\nSpanien\nE-Mail: appfactorymalaga@gmail.com\n\nE-Mail für Datenschutzanfragen: appfactorymalaga@gmail.com';

  @override
  String get privacyS2Title => '2. Grundprinzipien von FristFix';

  @override
  String get privacyS2Body =>
      'FristFix ist grundsätzlich lokal nutzbar.\n\nDas bedeutet:\n\n• Du kannst FristFix ohne Konto verwenden.\n• Deine Fristen werden zunächst nur auf deinem Gerät gespeichert.\n• Ohne Konto findet kein automatischer Cloud-Sync statt.\n• Ein Konto ist nur erforderlich, wenn du Funktionen wie Backup, Wiederherstellung oder spätere Synchronisierung nutzen möchtest.\n• Wir verkaufen keine personenbezogenen Daten.\n• Wir zeigen keine Werbung.\n• Wir vermitteln keine Verträge.\n• Wir erhalten keine Anbieter-Provisionen.';

  @override
  String get privacyS3Title => '3. Welche Daten verarbeitet FristFix?';

  @override
  String get privacyS31Title => '3.1 Lokal gespeicherte Fristdaten';

  @override
  String get privacyS31Body =>
      'Wenn du FristFix ohne Konto nutzt, werden deine eingegebenen Fristen lokal auf deinem Gerät gespeichert.\n\nDazu können gehören:\n\n• Titel der Frist, z. B. „Handyvertrag\"\n• Anbieter, falls du ihn eingibst\n• Kategorie, z. B. Versicherung, Auto & TÜV, Ausweis & Pass\n• Fristtyp, z. B. Kündigungsfrist, Ablaufdatum, wichtiger Termin\n• relevantes Datum\n• Erinnerungszeitpunkte\n• optionale Notizen\n• Status, z. B. aktiv, erledigt oder archiviert\n• Erstellungs- und Änderungsdatum\n\nDiese Daten werden ohne Konto grundsätzlich nicht an uns übertragen.\n\nHinweis: Wenn du dein Gerät verlierst, die App löschst oder dein Gerät zurücksetzt, können lokal gespeicherte Daten verloren gehen, sofern du kein Backup aktiviert hast.';

  @override
  String get privacyS32Title => '3.2 Kontodaten bei optionaler Anmeldung';

  @override
  String get privacyS32Body =>
      'Wenn du ein Konto erstellst, zum Beispiel um deine Fristen zu sichern oder später auf einem neuen Gerät wiederherzustellen, können folgende Daten verarbeitet werden:\n\n• E-Mail-Adresse\n• Nutzer-ID\n• Login-Anbieter, z. B. Apple, Google oder E-Mail\n• Zeitpunkt der Kontoerstellung\n• technische Authentifizierungsdaten\n\nDie Anmeldung erfolgt über Firebase Authentication von Google.';

  @override
  String get privacyS33Title => '3.3 Cloud-Backup und Synchronisierung';

  @override
  String get privacyS33Body =>
      'Wenn du Backup oder Synchronisierung aktivierst, werden deine Fristdaten in der Cloud gespeichert, damit du sie wiederherstellen oder später geräteübergreifend nutzen kannst.\n\nDabei können die unter 3.1 genannten Fristdaten verarbeitet werden.\n\nCloud-Backup ist optional. Ohne aktiviertes Backup bleiben deine Fristen lokal auf deinem Gerät.';

  @override
  String get privacyS34Title => '3.4 Technische Daten';

  @override
  String get privacyS34Body =>
      'Beim Betrieb der App können technische Daten verarbeitet werden, etwa:\n\n• Geräteinformationen\n• Betriebssystemversion\n• App-Version\n• technische Fehlerdaten\n• Zeitpunkte technischer Ereignisse\n• Sprache und Regionseinstellungen\n\nDiese Daten dienen der technischen Bereitstellung, Fehlerbehebung, Sicherheit und Stabilität der App.';

  @override
  String get privacyS4Title => '4. Zwecke der Verarbeitung';

  @override
  String get privacyS4Body =>
      'Wir verarbeiten Daten zu folgenden Zwecken:\n\n• Bereitstellung der App-Funktionen\n• Speicherung und Anzeige deiner Fristen\n• Erinnerung an gespeicherte Fristen\n• Verwaltung erledigter oder archivierter Fristen\n• optionale Kontoerstellung\n• optionales Backup und Wiederherstellung\n• technische Sicherheit und Stabilität der App\n• Fehlerbehebung und Support';

  @override
  String get privacyS5Title => '5. Rechtsgrundlagen der Verarbeitung';

  @override
  String get privacyS5Body =>
      'Die Verarbeitung personenbezogener Daten erfolgt auf Grundlage der Datenschutz-Grundverordnung.\n\nJe nach Funktion kommen insbesondere folgende Rechtsgrundlagen in Betracht:';

  @override
  String get privacyS51Title =>
      '5.1 Vertragserfüllung, Art. 6 Abs. 1 lit. b DSGVO';

  @override
  String get privacyS51Body =>
      'Soweit die Verarbeitung erforderlich ist, um dir die App-Funktionen bereitzustellen, erfolgt sie zur Erfüllung des Nutzungsverhältnisses.\n\nDas betrifft insbesondere:\n\n• Speichern und Anzeigen deiner Fristen\n• Erinnerungsfunktionen\n• Konto- und Backup-Funktionen';

  @override
  String get privacyS52Title => '5.2 Einwilligung, Art. 6 Abs. 1 lit. a DSGVO';

  @override
  String get privacyS52Body =>
      'Wenn eine Verarbeitung nur mit deiner Einwilligung erfolgt, zum Beispiel bei optionalen Berechtigungen oder bestimmten Benachrichtigungen, verarbeiten wir Daten auf Grundlage deiner Einwilligung.\n\nDu kannst eine Einwilligung jederzeit mit Wirkung für die Zukunft widerrufen.';

  @override
  String get privacyS53Title =>
      '5.3 Berechtigte Interessen, Art. 6 Abs. 1 lit. f DSGVO';

  @override
  String get privacyS53Body =>
      'Bestimmte technische Verarbeitungen erfolgen auf Grundlage berechtigter Interessen.\n\nUnsere berechtigten Interessen sind insbesondere:\n\n• sicherer Betrieb der App\n• Verhinderung von Missbrauch\n• Fehlerbehebung\n• Verbesserung der Stabilität';

  @override
  String get privacyS54Title =>
      '5.4 Gesetzliche Pflichten, Art. 6 Abs. 1 lit. c DSGVO';

  @override
  String get privacyS54Body =>
      'Soweit wir gesetzlich verpflichtet sind, bestimmte Daten zu speichern oder offenzulegen, erfolgt die Verarbeitung auf Grundlage gesetzlicher Pflichten.';

  @override
  String get privacyS6Title => '6. App-Berechtigungen';

  @override
  String get privacyS61Title => '6.1 Benachrichtigungen';

  @override
  String get privacyS61Body =>
      'FristFix kann dich bitten, Benachrichtigungen zu erlauben, damit du rechtzeitig an gespeicherte Fristen erinnert werden kannst.\n\nDu kannst Benachrichtigungen jederzeit in den Systemeinstellungen deines Geräts deaktivieren.';

  @override
  String get privacyS62Title => '6.2 Keine Kamera- oder Scanpflicht im MVP';

  @override
  String get privacyS62Body =>
      'FristFix ist im aktuellen MVP manual-first. Das bedeutet:\n\n• Du trägst Fristen manuell ein.\n• Es findet keine automatische Dokumentenerkennung statt.\n• Es ist keine Scan- oder OCR-Funktion erforderlich.\n• Es werden keine Ausweise, Verträge oder Dokumente automatisch ausgelesen.\n\nFalls solche Funktionen später eingeführt werden, wird diese Datenschutzerklärung entsprechend aktualisiert.';

  @override
  String get privacyS7Title => '7. Lokale Speicherung';

  @override
  String get privacyS7Body =>
      'Wenn du FristFix ohne Konto nutzt, werden deine Fristen lokal auf deinem Gerät gespeichert.\n\nDiese Daten werden nicht automatisch an uns übertragen.\n\nDu kannst lokale Daten in der App löschen, indem du einzelne Fristen löschst oder die App-Daten beziehungsweise die App auf deinem Gerät entfernst.';

  @override
  String get privacyS8Title => '8. Firebase';

  @override
  String get privacyS8Body =>
      'Wir verwenden Firebase-Dienste von Google Ireland Limited beziehungsweise Google LLC, um optionale Funktionen wie Anmeldung, Authentifizierung, Cloud-Backup und technische App-Infrastruktur bereitzustellen.\n\nJe nach Implementierung können insbesondere folgende Firebase-Dienste eingesetzt werden:\n\n• Firebase Authentication\n• Cloud Firestore\n• Firebase Cloud Messaging, falls später Push-Funktionen über Firebase genutzt werden\n• gegebenenfalls Firebase Crashlytics, falls technische Fehleranalyse aktiviert wird\n\nFirebase verarbeitet Daten im Rahmen der jeweiligen Dienstleistung. Google stellt für Firebase Datenverarbeitungs- und Sicherheitsbedingungen bereit.\n\nWenn du kein Konto erstellst und kein Backup aktivierst, werden deine Fristdaten grundsätzlich nicht für Cloud-Backup an Firebase übertragen.';

  @override
  String get privacyS9Title => '9. Apple App Store und Google Play';

  @override
  String get privacyS9Body =>
      'Wenn du FristFix über den Apple App Store oder Google Play installierst, verarbeiten Apple beziehungsweise Google personenbezogene Daten in eigener Verantwortung.\n\nFür diese Verarbeitung gelten die Datenschutzbestimmungen von Apple beziehungsweise Google.';

  @override
  String get privacyS10Title =>
      '10. Keine Werbung, kein Tracking zu Werbezwecken';

  @override
  String get privacyS10Body =>
      'FristFix zeigt keine Werbung.\n\nFristFix verkauft keine personenbezogenen Daten.\n\nFristFix vermittelt keine Verträge und erhält keine Anbieter-Provisionen.\n\nWir nutzen deine Fristdaten nicht, um dir Anbieterwechsel, Versicherungen, Verträge oder sonstige kommerzielle Angebote zu verkaufen.';

  @override
  String get privacyS11Title => '11. Keine automatisierten Entscheidungen';

  @override
  String get privacyS11Body =>
      'FristFix trifft keine automatisierten Entscheidungen mit rechtlicher Wirkung oder ähnlich erheblicher Beeinträchtigung im Sinne von Art. 22 DSGVO.\n\nDie App erinnert dich lediglich an Daten, die du selbst eingetragen hast.';

  @override
  String get privacyS12Title => '12. Empfänger personenbezogener Daten';

  @override
  String get privacyS12Body =>
      'Personenbezogene Daten können, soweit erforderlich, an folgende Kategorien von Empfängern übermittelt werden:\n\n• technische Dienstleister\n• Hosting- und Cloud-Anbieter\n• Authentifizierungsanbieter\n• App-Store-Betreiber\n• Support- und Wartungsdienstleister\n• Behörden, sofern gesetzlich erforderlich\n\nEine Weitergabe zu Werbezwecken findet nicht statt.';

  @override
  String get privacyS13Title => '13. Drittlandübermittlungen';

  @override
  String get privacyS13Body =>
      'Bei der Nutzung von Firebase, Google-Diensten, Apple oder Google Play kann eine Verarbeitung personenbezogener Daten außerhalb der Europäischen Union beziehungsweise des Europäischen Wirtschaftsraums stattfinden.\n\nSoweit Daten in Drittländer übertragen werden, erfolgt dies nur unter Beachtung der gesetzlichen Voraussetzungen, insbesondere auf Grundlage geeigneter Garantien wie Standardvertragsklauseln, Angemessenheitsbeschlüssen oder vergleichbarer Schutzmechanismen.';

  @override
  String get privacyS14Title => '14. Speicherdauer';

  @override
  String get privacyS14Body =>
      'Wir speichern personenbezogene Daten nur so lange, wie es für die jeweiligen Zwecke erforderlich ist.\n\nLokal gespeicherte Fristen bleiben auf deinem Gerät gespeichert, bis du sie löschst, archivierst, die App-Daten entfernst oder die App löschst.\n\nCloud-Backup-Daten bleiben gespeichert, solange dein Konto besteht oder bis du die Daten löschst.';

  @override
  String get privacyS15Title => '15. Deine Rechte';

  @override
  String get privacyS15Body =>
      'Du hast nach Maßgabe der DSGVO insbesondere folgende Rechte:\n\n• Recht auf Auskunft\n• Recht auf Berichtigung\n• Recht auf Löschung\n• Recht auf Einschränkung der Verarbeitung\n• Recht auf Datenübertragbarkeit\n• Recht auf Widerspruch gegen bestimmte Verarbeitungen\n• Recht auf Widerruf erteilter Einwilligungen\n• Recht auf Beschwerde bei einer Datenschutzaufsichtsbehörde';

  @override
  String get privacyS16Title => '16. Widerruf von Einwilligungen';

  @override
  String get privacyS16Body =>
      'Wenn eine Verarbeitung auf deiner Einwilligung beruht, kannst du diese Einwilligung jederzeit mit Wirkung für die Zukunft widerrufen.\n\nBeispiel: Du kannst Push-Benachrichtigungen jederzeit in den Systemeinstellungen deines Geräts deaktivieren.';

  @override
  String get privacyS17Title => '17. Löschung deiner Daten';

  @override
  String get privacyS17Body =>
      'Du kannst gespeicherte Fristen in der App löschen.\n\nWenn du ein Konto nutzt, kannst du die Löschung deiner personenbezogenen Daten oder deines Kontos über folgende E-Mail-Adresse verlangen:\n\nappfactorymalaga@gmail.com\n\nOptional in der App: Wenn eine Konto-Löschfunktion implementiert ist, kannst du dein Konto auch direkt in den Einstellungen löschen.';

  @override
  String get privacyS18Title => '18. Datensicherheit';

  @override
  String get privacyS18Body =>
      'Wir treffen technische und organisatorische Maßnahmen, um personenbezogene Daten vor Verlust, Missbrauch, unbefugtem Zugriff und unbefugter Offenlegung zu schützen.\n\nDazu gehören je nach Implementierung insbesondere:\n\n• lokale Speicherung auf dem Gerät\n• Zugriffsbeschränkungen\n• verschlüsselte Übertragung, soweit Cloud-Dienste genutzt werden\n• Zugriff nur auf erforderliche Daten\n• sichere Authentifizierungsverfahren\n• regelmäßige technische Updates';

  @override
  String get privacyS19Title => '19. Kinder und Jugendliche';

  @override
  String get privacyS19Body =>
      'FristFix richtet sich nicht gezielt an Kinder unter 16 Jahren.\n\nWenn du jünger als 16 Jahre bist, solltest du FristFix nur mit Zustimmung deiner Eltern oder Erziehungsberechtigten verwenden.';

  @override
  String get privacyS20Title => '20. Änderungen dieser Datenschutzerklärung';

  @override
  String get privacyS20Body =>
      'Wir können diese Datenschutzerklärung anpassen, wenn sich Funktionen der App, eingesetzte Dienste oder rechtliche Anforderungen ändern.\n\nDie jeweils aktuelle Version ist in der App unter „Datenschutz\" abrufbar.';

  @override
  String get privacyS21Title => '21. Kontakt';

  @override
  String get privacyS21Body =>
      'Bei Fragen zum Datenschutz kannst du uns kontaktieren:\n\nPhilipp Schaefer\nCortijo las padillas 2\n29749 Almayate\nSpanien\nE-Mail: appfactorymalaga@gmail.com';

  @override
  String get termsTitle => 'AGB';

  @override
  String get termsHeadline => 'Allgemeine Geschäftsbedingungen\nfür FristFix';

  @override
  String get termsLastUpdated => 'Stand: 30.04.2026';

  @override
  String get termsS1Title => '1. Anbieter';

  @override
  String get termsS1Body =>
      'Diese Allgemeinen Geschäftsbedingungen gelten für die Nutzung der App „FristFix\".\n\nAnbieter der App ist:\n\nPhilipp Schaefer\nCortijo las padillas 2\n29749 Almayate\nSpanien\nE-Mail: appfactorymalaga@gmail.com\n\nNachfolgend „wir\", „uns\" oder „Anbieter\" genannt.';

  @override
  String get termsS2Title => '2. Gegenstand der App';

  @override
  String get termsS2Body =>
      'FristFix ist eine App zur manuellen Verwaltung und Erinnerung an Fristen, Termine und sonstige wichtige Daten.\n\nNutzer können in der App beispielsweise folgende Fristen speichern:\n\n• Kündigungsfristen\n• Vertragsfristen\n• Ablaufdaten von Ausweisen oder Reisepässen\n• TÜV-Termine\n• Versicherungsfristen\n• Steuertermine\n• Schul-, Kita- oder Behördenfristen\n• sonstige persönliche Erinnerungen\n\nFristFix ist kein Vergleichsportal, vermittelt keine Verträge, bietet keine Rechtsberatung und ersetzt keine eigenständige Prüfung von Vertragsunterlagen, gesetzlichen Fristen oder behördlichen Vorgaben.';

  @override
  String get termsS3Title => '3. Nutzung ohne Konto';

  @override
  String get termsS3Body =>
      'FristFix kann grundsätzlich ohne Konto genutzt werden.\n\nIn diesem Fall werden die eingegebenen Fristen lokal auf dem Gerät des Nutzers gespeichert.\n\nOhne Konto erfolgt kein automatischer Cloud-Sync und kein automatisches Backup. Bei Verlust des Geräts, Löschung der App oder Zurücksetzen des Geräts können lokal gespeicherte Daten verloren gehen.';

  @override
  String get termsS4Title => '4. Optionales Konto und Backup';

  @override
  String get termsS4Body =>
      'Nutzer können optional ein Konto erstellen, um Funktionen wie Backup, Wiederherstellung oder spätere Synchronisierung zu nutzen.\n\nEin Konto ist für die grundlegende Nutzung der App nicht erforderlich, kann aber für bestimmte Zusatzfunktionen notwendig sein.\n\nDie Einzelheiten zur Datenverarbeitung ergeben sich aus der Datenschutzerklärung.';

  @override
  String get termsS5Title => '5. Kostenlose Nutzung';

  @override
  String get termsS5Body =>
      'FristFix ist vollständig kostenlos nutzbar. Es gibt keine kostenpflichtigen Zusatzfunktionen, kein Abonnement und keine In-App-Käufe.\n\nAlle Funktionen der App, insbesondere die Anzahl speicherbarer Fristen, Erinnerungen, Wiederholungen und die Kalenderansicht, stehen allen Nutzern uneingeschränkt zur Verfügung.';

  @override
  String get termsS6Title => '6. Verantwortung des Nutzers';

  @override
  String get termsS6Body =>
      'Der Nutzer ist selbst dafür verantwortlich, dass die von ihm eingegebenen Daten richtig, vollständig und aktuell sind.\n\nDies betrifft insbesondere:\n\n• Fristdaten\n• Kündigungsfristen\n• Vertragslaufzeiten\n• Erinnerungszeitpunkte\n• Anbieterangaben\n• Notizen\n• sonstige relevante Informationen\n\nDer Nutzer ist außerdem selbst dafür verantwortlich, wichtige Fristen anhand der jeweiligen Originalunterlagen, Verträge, behördlichen Schreiben oder gesetzlichen Vorgaben zu prüfen.\n\nFristFix erinnert nur an die vom Nutzer eingegebenen oder bestätigten Daten. Die App kann nicht garantieren, dass eine Frist rechtlich, vertraglich oder tatsächlich korrekt ist.';

  @override
  String get termsS7Title => '7. Keine Rechts-, Steuer- oder Vertragsberatung';

  @override
  String get termsS7Body =>
      'FristFix bietet keine Rechtsberatung, Steuerberatung, Finanzberatung oder Vertragsberatung.\n\nDie App unterstützt Nutzer lediglich organisatorisch dabei, selbst eingetragene Fristen im Blick zu behalten.\n\nFristFix ersetzt insbesondere nicht:\n\n• die Prüfung von Verträgen\n• die Prüfung gesetzlicher Fristen\n• die Beratung durch Rechtsanwälte\n• die Beratung durch Steuerberater\n• die Beratung durch Verbraucherzentralen\n• die Prüfung durch Behörden oder Vertragspartner';

  @override
  String get termsS8Title => '8. Erinnerungen und Benachrichtigungen';

  @override
  String get termsS8Body =>
      'FristFix kann Nutzer an gespeicherte Fristen erinnern.\n\nBenachrichtigungen können jedoch von verschiedenen Faktoren abhängen, insbesondere:\n\n• Geräteeinstellungen\n• Betriebssystemeinstellungen\n• aktivierten oder deaktivierten Push-Berechtigungen\n• Energiesparmodus\n• Internetverbindung\n• App-Berechtigungen\n• technischen Störungen\n• Änderungen am Betriebssystem\n• Löschung oder Deaktivierung der App\n\nWir übernehmen keine Garantie dafür, dass jede Erinnerung zu jedem Zeitpunkt fehlerfrei, rechtzeitig oder überhaupt angezeigt wird.\n\nDer Nutzer bleibt selbst dafür verantwortlich, wichtige Fristen eigenständig zu prüfen und einzuhalten.';

  @override
  String get termsS9Title => '9. Keine Garantie für Fristen';

  @override
  String get termsS9Body =>
      'FristFix übernimmt keine Garantie dafür, dass gespeicherte Fristen korrekt, vollständig, rechtzeitig, rechtlich zutreffend oder wirtschaftlich sinnvoll sind.\n\nInsbesondere übernehmen wir keine Garantie dafür, dass:\n\n• eine Kündigungsfrist korrekt berechnet wurde\n• ein Vertragsende richtig erfasst wurde\n• ein behördlicher Termin zutreffend gespeichert wurde\n• ein Nutzer rechtzeitig an eine Frist erinnert wird\n• eine Frist nicht versäumt wird\n• durch die Nutzung der App Kosten, Nachteile oder Schäden vermieden werden\n\nFristFix ist eine organisatorische Erinnerungs- und Planungshilfe. Die Verantwortung für die Einhaltung von Fristen liegt beim Nutzer.';

  @override
  String get termsS10Title => '10. Haftung bei verpassten Fristen';

  @override
  String get termsS10Body =>
      'Der Nutzer erkennt an, dass FristFix lediglich eine unterstützende Erinnerungsfunktion bereitstellt.\n\nWir haften nicht für Schäden, Kosten, Nachteile, Vertragsverlängerungen, versäumte Kündigungen, verpasste Termine, behördliche Nachteile oder sonstige Folgen, die dadurch entstehen, dass eine Frist nicht, falsch oder verspätet eingehalten wird, soweit dies gesetzlich zulässig ist.\n\nDies gilt insbesondere, wenn die Fristversäumnis beruht auf:\n\n• falschen oder unvollständigen Eingaben des Nutzers\n• nicht aktualisierten Daten\n• deaktivierten Benachrichtigungen\n• fehlenden App-Berechtigungen\n• Geräteverlust\n• Löschung der App\n• technischen Störungen des Geräts\n• Betriebssystemproblemen\n• fehlender Internetverbindung\n• App-Store-, Firebase- oder sonstigen Drittanbieter-Störungen\n• unterlassener Prüfung der Originalunterlagen durch den Nutzer\n\nDie Pflicht des Nutzers, wichtige Fristen selbst zu prüfen und geeignete eigene Sicherungsmaßnahmen zu treffen, bleibt unberührt.';

  @override
  String get termsS11Title => '11. Gesetzliche Haftungsgrenzen';

  @override
  String get termsS11Body =>
      'Unsere Haftung ist nicht ausgeschlossen oder beschränkt bei:\n\n• Vorsatz\n• grober Fahrlässigkeit\n• Verletzung von Leben, Körper oder Gesundheit\n• zwingender gesetzlicher Haftung\n• Ansprüchen nach dem Produkthaftungsgesetz\n• Verletzung wesentlicher Vertragspflichten, soweit gesetzlich erforderlich\n\nBei leicht fahrlässiger Verletzung wesentlicher Vertragspflichten ist die Haftung, soweit gesetzlich zulässig, auf den vorhersehbaren, vertragstypischen Schaden begrenzt.\n\nWesentliche Vertragspflichten sind solche Pflichten, deren Erfüllung die ordnungsgemäße Durchführung des Vertrags überhaupt erst ermöglicht und auf deren Einhaltung der Nutzer regelmäßig vertrauen darf.\n\nIm Übrigen ist die Haftung, soweit gesetzlich zulässig, ausgeschlossen.';

  @override
  String get termsS12Title => '12. Verfügbarkeit der App';

  @override
  String get termsS12Body =>
      'Wir bemühen uns um einen zuverlässigen Betrieb der App.\n\nWir gewährleisten jedoch keine ununterbrochene, fehlerfreie oder jederzeit verfügbare Nutzung.\n\nDie Verfügbarkeit kann insbesondere eingeschränkt sein durch:\n\n• Wartungsarbeiten\n• technische Störungen\n• Updates\n• Betriebssystemänderungen\n• App-Store-Vorgaben\n• Störungen bei Drittanbietern\n• höhere Gewalt';

  @override
  String get termsS13Title => '13. Drittanbieter';

  @override
  String get termsS13Body =>
      'Für bestimmte Funktionen können Drittanbieter eingesetzt werden, insbesondere:\n\n• Apple App Store\n• Google Play\n• Firebase\n• gegebenenfalls weitere technische Dienstleister\n\nFür Dienste und Systeme dieser Drittanbieter gelten ergänzend deren jeweilige Nutzungs- und Datenschutzbedingungen.\n\nWir haften nicht für Störungen oder Ausfälle, die im Verantwortungsbereich von Drittanbietern liegen, soweit gesetzlich zulässig.';

  @override
  String get termsS14Title => '14. Pflichten des Nutzers';

  @override
  String get termsS14Body =>
      'Der Nutzer verpflichtet sich, die App nur rechtmäßig zu verwenden.\n\nUnzulässig ist insbesondere:\n\n• missbräuchliche Nutzung der App\n• Manipulation der App\n• Nutzung automatisierter Zugriffe ohne Erlaubnis\n• Eingabe rechtswidriger Inhalte\n• Verletzung von Rechten Dritter';

  @override
  String get termsS15Title => '15. Änderungen der App';

  @override
  String get termsS15Body =>
      'Wir dürfen die App weiterentwickeln, verbessern, ändern oder einzelne Funktionen anpassen, soweit dies für Nutzer zumutbar ist.\n\nDies kann insbesondere erforderlich sein zur:\n\n• Verbesserung der Sicherheit\n• Fehlerbehebung\n• Anpassung an Betriebssysteme\n• Umsetzung rechtlicher Anforderungen\n• Einführung neuer Funktionen\n• Entfernung nicht mehr unterstützter Funktionen';

  @override
  String get termsS16Title => '16. Änderungen dieser AGB';

  @override
  String get termsS16Body =>
      'Wir können diese AGB ändern, wenn dies aus sachlichen Gründen erforderlich ist, insbesondere bei:\n\n• Änderungen der App-Funktionen\n• Änderungen der Rechtslage\n• Änderungen technischer Abläufe\n• Anpassungen an App-Store-Vorgaben\n\nÜber wesentliche Änderungen informieren wir Nutzer in geeigneter Weise.';

  @override
  String get termsS17Title => '17. Datenschutz';

  @override
  String get termsS17Body =>
      'Informationen zur Verarbeitung personenbezogener Daten enthält unsere Datenschutzerklärung.\n\nDiese ist in der App unter „Datenschutz\" abrufbar.';

  @override
  String get termsS18Title => '18. Anwendbares Recht';

  @override
  String get termsS18Body =>
      'Es gilt das Recht der Bundesrepublik Deutschland unter Ausschluss des UN-Kaufrechts.\n\nWenn der Nutzer Verbraucher ist und seinen gewöhnlichen Aufenthalt in einem anderen Staat der Europäischen Union hat, bleiben zwingende Verbraucherschutzvorschriften dieses Staates unberührt.';

  @override
  String get termsS19Title => '19. Streitbeilegung';

  @override
  String get termsS19Body =>
      'Die Europäische Kommission stellt eine Plattform zur Online-Streitbeilegung bereit:\n\nhttps://ec.europa.eu/consumers/odr/\n\nWir sind nicht verpflichtet und nicht bereit, an einem Streitbeilegungsverfahren vor einer Verbraucherschlichtungsstelle teilzunehmen, sofern keine gesetzliche Pflicht besteht.';

  @override
  String get termsS20Title => '20. Schlussbestimmungen';

  @override
  String get termsS20Body =>
      'Sollten einzelne Bestimmungen dieser AGB unwirksam sein oder werden, bleibt die Wirksamkeit der übrigen Bestimmungen unberührt.\n\nAnstelle der unwirksamen Bestimmung gelten die gesetzlichen Vorschriften.';

  @override
  String get termsS21Title => '21. Kontakt';

  @override
  String get termsS21Body =>
      'Bei Fragen zu diesen AGB erreichst du uns unter:\n\nPhilipp Schaefer\nCortijo las padillas 2\n29749 Almayate\nSpanien\nE-Mail: appfactorymalaga@gmail.com';

  @override
  String get notificationChannelName => 'Fristen-Erinnerungen';

  @override
  String get notificationChannelDescription =>
      'Erinnerungen an wichtige Fristen';

  @override
  String get notificationTestTitle => 'FristFix Test';

  @override
  String get notificationTestBody => 'Benachrichtigungen funktionieren!';

  @override
  String notificationBodyWithRecurrence(
    String typeLabel,
    String reminderLabel,
    String recurrenceLabel,
  ) {
    return '$typeLabel: $reminderLabel ($recurrenceLabel)';
  }

  @override
  String notificationBody(String typeLabel, String reminderLabel) {
    return '$typeLabel: $reminderLabel';
  }

  @override
  String notificationDueTodayWithRecurrence(
    String typeLabel,
    String recurrenceLabel,
  ) {
    return '$typeLabel ist heute fällig. ($recurrenceLabel)';
  }

  @override
  String notificationDueToday(String typeLabel) {
    return '$typeLabel ist heute fällig.';
  }
}
