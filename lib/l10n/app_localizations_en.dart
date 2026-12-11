// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'FristFix';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonLater => 'Later';

  @override
  String get commonBack => 'Back';

  @override
  String get commonNext => 'Next';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonNone => 'None';

  @override
  String get emptyStateNoDeadlinesTitle => 'No deadlines saved yet';

  @override
  String get emptyStateNoDeadlinesSubtitle =>
      'Save your first deadline and FristFix will remind you in time.';

  @override
  String get commonAddFirstDeadline => 'Add first deadline';

  @override
  String get commonFrequentDeadlines => 'Common deadlines';

  @override
  String get snackbarCompletedArchived => 'Done. This deadline was archived.';

  @override
  String get snackbarCompletedRecurring =>
      'Done. The next deadline was created.';

  @override
  String get categoryHandyInternet => 'Phone & Internet';

  @override
  String get categoryStromGas => 'Electricity & Gas';

  @override
  String get categoryVersicherung => 'Insurance';

  @override
  String get categoryAusweisPass => 'ID & Passport';

  @override
  String get categoryAutoTuev => 'Car & Inspection';

  @override
  String get categoryWohnungMiete => 'Housing & Rent';

  @override
  String get categorySteuer => 'Taxes';

  @override
  String get categorySchuleKita => 'School & Daycare';

  @override
  String get categoryGesundheit => 'Health';

  @override
  String get categoryFitnessWellness => 'Fitness & Wellness';

  @override
  String get categorySonstiges => 'Other';

  @override
  String get typeKuendigungsfristLabel => 'Cancellation deadline';

  @override
  String get typeKuendigungsfristDescription =>
      'For contracts, subscriptions, insurance';

  @override
  String get typeAblaufdatumLabel => 'Expiry date';

  @override
  String get typeAblaufdatumDescription =>
      'For ID, passport, inspection, documents';

  @override
  String get typeTerminLabel => 'Appointment';

  @override
  String get typeTerminDescription => 'For doctor, authorities, taxes, school';

  @override
  String get typeGesundheitFitnessLabel => 'Health & Fitness';

  @override
  String get typeGesundheitFitnessDescription => 'For medicine, gym, vitamins';

  @override
  String get typeGeburtstagLabel => 'Birthday';

  @override
  String get typeGeburtstagDescription => 'For family, friends, colleagues';

  @override
  String get typeEigeneErinnerungLabel => 'Custom reminder';

  @override
  String get typeEigeneErinnerungDescription => 'For everything else';

  @override
  String get statusImBlick => 'On track';

  @override
  String get statusBaldWichtig => 'Coming up';

  @override
  String get statusKritisch => 'Critical';

  @override
  String get statusBittePruefen => 'Please check';

  @override
  String get statusErledigt => 'Done';

  @override
  String get recurrenceNone => 'No recurrence';

  @override
  String get recurrenceWeekly => 'Weekly';

  @override
  String get recurrenceMonthly => 'Monthly';

  @override
  String get recurrenceHalfYearly => 'Every 6 months';

  @override
  String get recurrenceYearly => 'Yearly';

  @override
  String get recurrenceCustom => 'Custom';

  @override
  String recurrenceUnitDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return '$_temp0';
  }

  @override
  String recurrenceUnitWeeks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'weeks',
      one: 'week',
    );
    return '$_temp0';
  }

  @override
  String recurrenceUnitMonths(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'months',
      one: 'month',
    );
    return '$_temp0';
  }

  @override
  String recurrenceUnitYears(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'years',
      one: 'year',
    );
    return '$_temp0';
  }

  @override
  String recurrenceCustomLabel(int interval, String unit) {
    return 'Every $interval $unit';
  }

  @override
  String get recurrenceOnce => 'One-time';

  @override
  String reminderDaysBefore(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days before',
      one: '1 day before',
    );
    return '$_temp0';
  }

  @override
  String reminderWeeksBefore(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weeks before',
      one: '1 week before',
    );
    return '$_temp0';
  }

  @override
  String reminderMonthsBefore(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months before',
      one: '1 month before',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours before',
      one: '1 hour before',
    );
    return '$_temp0';
  }

  @override
  String reminderMinutesBefore(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes before',
      one: '1 minute before',
    );
    return '$_temp0';
  }

  @override
  String reminderAbsolute(int day, int month, String time) {
    return 'On $day/$month at $time';
  }

  @override
  String get reminderUnknown => 'Unknown';

  @override
  String get remindersNone => 'No reminders';

  @override
  String remindersSummary(String parts) {
    return '$parts before';
  }

  @override
  String get remindersSelectAny => 'Choose as many reminders as you like.';

  @override
  String get recurrenceCustomIntervalLabel => 'Custom interval';

  @override
  String get recurrenceEvery => 'Every';

  @override
  String daysRemainingOverdue(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Due $count days ago',
      one: 'Due 1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get daysRemainingToday => 'Due today';

  @override
  String daysRemainingFuture(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '1 day left',
    );
    return '$_temp0';
  }

  @override
  String get suggestionHandyvertrag => 'Phone contract';

  @override
  String get suggestionAusweis => 'ID card';

  @override
  String get suggestionTuev => 'Vehicle inspection';

  @override
  String get suggestionVersicherung => 'Insurance';

  @override
  String get suggestionSteuer => 'Taxes';

  @override
  String get suggestionStromvertrag => 'Electricity contract';

  @override
  String get suggestionReisepass => 'Passport';

  @override
  String get suggestionFuehrerschein => 'Driver\'s license';

  @override
  String get suggestionMietvertrag => 'Rental contract';

  @override
  String get suggestionFitnessstudio => 'Gym membership';

  @override
  String get suggestionStreamingAbo => 'Streaming subscription';

  @override
  String get suggestionKitaAnmeldung => 'Daycare registration';

  @override
  String get suggestionVorsorgetermin => 'Check-up appointment';

  @override
  String get suggestionGarantie => 'Warranty';

  @override
  String calendarExportDescriptionProvider(String provider) {
    return 'Provider: $provider';
  }

  @override
  String get calendarExportDescriptionFooter => 'Reminder from FristFix';

  @override
  String get calendarExportAdded => 'Deadline was added to the calendar.';

  @override
  String get calendarExportCancelled => 'Calendar export was cancelled.';

  @override
  String get calendarExportUnsupported =>
      'Calendar export is not supported on this device.';

  @override
  String get onboardingValueHeadline =>
      'Never miss an\nimportant deadline again.';

  @override
  String get onboardingValueSubtitle =>
      'FristFix reminds you in time about contracts, IDs, your car, taxes and paperwork.';

  @override
  String get onboardingValueBadge =>
      'Private. Ad-free. No commissions from providers.';

  @override
  String get onboardingGetStarted => 'Get started';

  @override
  String get onboardingAhaHeadline =>
      'What don\'t you want\nto forget anymore?';

  @override
  String get onboardingAhaSubtitle =>
      'FristFix helps you with typical everyday deadlines.';

  @override
  String get onboardingAhaPersonalausweis => 'ID card';

  @override
  String get onboardingAhaReisepass => 'Passport';

  @override
  String get onboardingAhaTuev => 'Vehicle inspection';

  @override
  String get onboardingAhaHandyvertrag => 'Phone contract';

  @override
  String get onboardingAhaVersicherung => 'Insurance';

  @override
  String get onboardingAhaSteuertermin => 'Tax appointment';

  @override
  String get onboardingAhaKitaSchule => 'Daycare/School';

  @override
  String get onboardingAhaGeburtstag => 'Birthday';

  @override
  String get onboardingAhaEigeneErinnerung => 'Custom reminder';

  @override
  String get onboardingAhaFootnote =>
      'You can add any deadline yourself later.';

  @override
  String get onboardingTrustHeadline =>
      'Your deadlines stay\nyour own business.';

  @override
  String get onboardingTrustSubtitle =>
      'FristFix is not a comparison portal. We show no ads, broker no contracts, and sell no data.';

  @override
  String get onboardingTrustRow1Title => 'No contracts signed';

  @override
  String get onboardingTrustRow1Text =>
      'FristFix only reminds you. You decide for yourself.';

  @override
  String get onboardingTrustRow2Title => 'No provider commissions';

  @override
  String get onboardingTrustRow2Text =>
      'We don\'t earn anything from switches or cancellations.';

  @override
  String get onboardingTrustRow3Title => 'Usable without an account';

  @override
  String get onboardingTrustRow3Text =>
      'Your deadlines stay local on your device unless you enable backup.';

  @override
  String get onboardingTrustFootnote =>
      'We only store what you enter for your deadlines.';

  @override
  String get onboardingTrustToOverview => 'Go to overview';

  @override
  String get navOverview => 'Overview';

  @override
  String get navCalendar => 'Calendar';

  @override
  String get navDeadlines => 'Deadlines';

  @override
  String get navAdd => 'Add';

  @override
  String get dashboardTitleBadWeek => 'Please check';

  @override
  String get dashboardTitleGoodWeek => 'All on track';

  @override
  String dashboardCriticalCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deadlines are coming up soon.',
      one: 'One deadline is coming up soon.',
    );
    return '$_temp0';
  }

  @override
  String get dashboardNoCritical => 'No critical deadlines this week.';

  @override
  String get dashboardSoonImportant => 'Coming up';

  @override
  String get dashboardInSight => 'On track';

  @override
  String get dashboardAllGoodTitle => 'You\'re well prepared.';

  @override
  String get dashboardAllGoodSubtitle =>
      'We\'ll remind you in time once a deadline becomes important.';

  @override
  String get deadlinesTitle => 'My deadlines';

  @override
  String get deadlinesSubtitle => 'Everything you don\'t want to forget.';

  @override
  String get deadlinesFilterAll => 'All';

  @override
  String get deadlinesFilterSoonImportant => 'Coming up';

  @override
  String get deadlinesFilterCritical => 'Critical';

  @override
  String get deadlinesFilterContracts => 'Contracts';

  @override
  String get deadlinesFilterIds => 'IDs';

  @override
  String get deadlinesFilterCar => 'Car';

  @override
  String get deadlinesFilterHousing => 'Housing';

  @override
  String get deadlinesFilterTax => 'Taxes';

  @override
  String get deadlinesFilterDone => 'Done';

  @override
  String get deadlinesEmptyDoneTitle => 'No completed deadlines';

  @override
  String get deadlinesEmptyDoneSubtitle => 'Completed deadlines appear here.';

  @override
  String get deadlinesEmptyCategoryTitle => 'No deadlines in this category';

  @override
  String get deadlinesEmptyCategorySubtitle =>
      'Nothing to worry about. We\'ll let you know in time.';

  @override
  String get calendarTitle => 'Deadline calendar';

  @override
  String get calendarSubtitle => 'Your saved deadlines at a glance, by month.';

  @override
  String get calendarMonthEmpty =>
      'Nothing happening this month.\nYour saved deadlines will appear here.';

  @override
  String get calendarDayEmpty => 'No deadlines on this day.';

  @override
  String calendarDayCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deadlines on this day',
      one: '1 deadline on this day',
    );
    return '$_temp0';
  }

  @override
  String get addDeadlineTitleNew => 'Add deadline';

  @override
  String get addDeadlineTitleSaved => 'Deadline saved';

  @override
  String get addDeadlineStep1Headline => 'What do you want to save?';

  @override
  String get addDeadlineFormHeadline => 'Enter details';

  @override
  String get addDeadlineNameLabelDefault => 'Name';

  @override
  String get addDeadlineNameLabelBirthday => 'Person\'s name';

  @override
  String get addDeadlineNameHintCancellation => 'e.g. Vodafone phone contract';

  @override
  String get addDeadlineNameHintExpiry => 'e.g. ID card, passport';

  @override
  String get addDeadlineNameHintAppointment => 'e.g. tax advisor, city office';

  @override
  String get addDeadlineNameHintBirthday => 'e.g. Mom, Max, Lisa';

  @override
  String get addDeadlineNameHintCustom =>
      'e.g. cancel apartment lease, change tires';

  @override
  String get addDeadlineNameHintDefault => 'Deadline name';

  @override
  String get addDeadlineProviderLabelDefault => 'Provider (optional)';

  @override
  String get addDeadlineProviderLabelExpiry => 'Issuing authority (optional)';

  @override
  String get addDeadlineProviderHintCancellation =>
      'e.g. Vodafone, Allianz, E.ON';

  @override
  String get addDeadlineProviderHintExpiry => 'e.g. city office, county office';

  @override
  String get addDeadlineProviderHintDefault => 'e.g. provider';

  @override
  String get addDeadlineContractEndLabel => 'Contract end (optional)';

  @override
  String get addDeadlineDateLabelCancellation => 'Latest cancellation date';

  @override
  String get addDeadlineDateLabelExpiry => 'Expiry date';

  @override
  String get addDeadlineDateLabelAppointment => 'Appointment date';

  @override
  String get addDeadlineDateLabelBirthday => 'Birthday';

  @override
  String get addDeadlineDateLabelCustom => 'Date';

  @override
  String get addDeadlineDateLabelDefault => 'Relevant date';

  @override
  String get addDeadlineDatePickHint => 'Choose a date';

  @override
  String get addDeadlineNotesLabel => 'Note (optional)';

  @override
  String get addDeadlineNotesHintCancellation =>
      'e.g. customer number, plan, contract number';

  @override
  String get addDeadlineNotesHintExpiry => 'e.g. ID number, issue date';

  @override
  String get addDeadlineNotesHintAppointment =>
      'e.g. address, documents to bring';

  @override
  String get addDeadlineNotesHintBirthday => 'e.g. gift idea, age';

  @override
  String get addDeadlineNotesHintCustom => 'e.g. details, notes';

  @override
  String get addDeadlineNotesHintDefault => 'e.g. notes';

  @override
  String get addDeadlineNameMissing => 'Please enter a name.';

  @override
  String get addDeadlineDateMissing => 'Please choose a date.';

  @override
  String get addDeadlineRecurrenceHeadline => 'Recurrence & reminders';

  @override
  String get addDeadlineRecurrenceSubtitle =>
      'Set how often the deadline recurs and when we should remind you.';

  @override
  String get addDeadlineNextToSummary => 'Continue to summary';

  @override
  String get addDeadlineSummaryHeadline => 'Summary';

  @override
  String get addDeadlineSummaryName => 'Name';

  @override
  String get addDeadlineSummaryProvider => 'Provider';

  @override
  String get addDeadlineSummaryDate => 'Date';

  @override
  String get addDeadlineSummaryType => 'Type';

  @override
  String get addDeadlineSummaryRecurrence => 'Recurrence';

  @override
  String get addDeadlineSummaryReminders => 'Reminders';

  @override
  String get addDeadlineSave => 'Save deadline';

  @override
  String get addDeadlineSavedRecurringSubtitle =>
      'Recurring deadline saved. We\'ll remind you in time.';

  @override
  String get addDeadlineSavedSubtitle => 'We\'ll remind you in time.';

  @override
  String get addDeadlineAddAnother => 'Add another deadline';

  @override
  String get editDeadlineTitle => 'Edit';

  @override
  String get editDeadlineNameHint => 'e.g. Vodafone phone contract';

  @override
  String get editDeadlineCategoryLabel => 'Category';

  @override
  String get editDeadlineDateLabel => 'Date';

  @override
  String get editDeadlineProviderLabel => 'Provider (optional)';

  @override
  String get editDeadlineProviderHint => 'e.g. Vodafone';

  @override
  String get editDeadlineNotesLabel => 'Note (optional)';

  @override
  String get editDeadlineNotesHint => 'e.g. customer number, plan';

  @override
  String get editDeadlineSave => 'Save changes';

  @override
  String get editDeadlineSaved => 'Saved. We\'ll remind you in time.';

  @override
  String get deadlineDetailsTitle => 'Deadline details';

  @override
  String get deadlineDetailsNotFound => 'Deadline not found.';

  @override
  String deadlineDetailsRemindersIntro(String parts) {
    return 'We\'ll remind you $parts.';
  }

  @override
  String get deadlineDetailsProvider => 'Provider';

  @override
  String get deadlineDetailsContractEnd => 'Contract end';

  @override
  String get deadlineDetailsCategory => 'Category';

  @override
  String get deadlineDetailsNotes => 'Note';

  @override
  String get deadlineDetailsReminders => 'Reminders';

  @override
  String get deadlineDetailsRemindersNone => 'No reminders';

  @override
  String deadlineDetailsRemindersActive(int count, String parts) {
    return '$count active – $parts';
  }

  @override
  String get deadlineDetailsRecurrence => 'Recurrence';

  @override
  String get deadlineDetailsMarkDoneRecurring => 'Done – create next deadline';

  @override
  String get deadlineDetailsMarkDone => 'Mark as done';

  @override
  String get deadlineDetailsStopRecurrence => 'Stop recurrence';

  @override
  String get deadlineDetailsStopRecurrenceSnackbar => 'Recurrence stopped.';

  @override
  String get deadlineDetailsEdit => 'Edit';

  @override
  String get deadlineDetailsAddToCalendar => 'Add to calendar';

  @override
  String get deadlineDetailsArchive => 'Archive';

  @override
  String get deadlineDetailsArchivedSnackbar => 'Deadline archived.';

  @override
  String get deadlineDetailsDelete => 'Delete';

  @override
  String get deadlineDetailsDeleteDialogTitle => 'Delete deadline?';

  @override
  String get deadlineDetailsDeleteDialogBody =>
      'This deadline will be deleted permanently.';

  @override
  String get deadlineDetailsDisclaimer =>
      'Always check important deadlines against your original documents. FristFix helps you remember, but doesn\'t replace legal or contractual review.';

  @override
  String get signupTitle => 'Secure your deadlines';

  @override
  String get signupMethodHeadline => 'Secure deadlines for free';

  @override
  String get signupMethodSubtitle =>
      'Create a free account so your deadlines are kept when you switch devices.';

  @override
  String get signupGoogle => 'Continue with Google';

  @override
  String get signupApple => 'Continue with Apple';

  @override
  String get signupEmail => 'Secure with email';

  @override
  String get signupTrustHint =>
      'Your data stays private. We only use your account for backup and sync.';

  @override
  String get signupLocalHint =>
      'Without an account, your deadlines are only stored on this device.';

  @override
  String get signupEmailFormHeadline => 'Secure with email';

  @override
  String get signupEmailFormSubtitle =>
      'Enter your email address and a password. If you don\'t have an account yet, one will be created automatically.';

  @override
  String get signupEmailLabel => 'Email';

  @override
  String get signupEmailHint => 'you@email.com';

  @override
  String get signupPasswordLabel => 'Password';

  @override
  String get signupPasswordForgot => 'Forgot password?';

  @override
  String get signupPasswordHint => 'At least 6 characters';

  @override
  String get signupSaveFree => 'Secure for free';

  @override
  String get signupErrorGeneric =>
      'Unfortunately that didn\'t work. Please try again later.';

  @override
  String get signupErrorEmailMissing => 'Please enter your email address.';

  @override
  String get signupErrorPasswordTooShort =>
      'The password must be at least 6 characters.';

  @override
  String get signupErrorEmailMissingForReset =>
      'Please enter your email address first.';

  @override
  String signupResetEmailSent(String email) {
    return 'A reset email was sent to $email.';
  }

  @override
  String get signupErrorUserNotFound =>
      'No account found with this email address.';

  @override
  String get signupVerificationHint =>
      'Account created. Please confirm your email address via the link in your inbox.';

  @override
  String get signupBackupActivated =>
      'Backup activated. Your deadlines have been synced.';

  @override
  String get signupErrorEmailInUse =>
      'This email is already in use. Try signing in instead.';

  @override
  String get signupErrorWrongPassword => 'Email or password is incorrect.';

  @override
  String get signupErrorInvalidEmail => 'Please enter a valid email address.';

  @override
  String get signupErrorTooManyRequests =>
      'Too many attempts. Please wait a moment.';

  @override
  String get signupErrorNetwork =>
      'No internet connection. Please check your network.';

  @override
  String get signupPromptTitle => 'Secure deadlines for free';

  @override
  String signupPromptBody(int count) {
    return 'You have $count important deadlines saved. Create a free account so your deadlines are kept when you switch devices.';
  }

  @override
  String get signupPromptButton => 'Secure for free';

  @override
  String get signupPromptLocalHint =>
      'Without an account, your deadlines are only stored on this device.';

  @override
  String get notificationPrePromptHeadline => 'Get reminded in time';

  @override
  String get notificationPrePromptBody =>
      'FristFix uses notifications so you don\'t miss important deadlines.';

  @override
  String get notificationPrePromptHint =>
      'You can change notifications anytime in your system settings.';

  @override
  String get notificationPrePromptAllow => 'Allow notifications';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSectionAppearance => 'Appearance';

  @override
  String get settingsAppearanceLabel => 'Appearance';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsSectionLanguage => 'Language';

  @override
  String get settingsLanguageLabel => 'Language';

  @override
  String get settingsLanguageSystem => 'System language';

  @override
  String get settingsLanguageDe => 'German';

  @override
  String get settingsLanguageEn => 'English';

  @override
  String get settingsLanguageEs => 'Spanish';

  @override
  String get settingsSectionNotifications => 'Notifications';

  @override
  String get settingsPushNotifications => 'Push notifications';

  @override
  String get settingsDefaultReminders => 'Default reminders';

  @override
  String get settingsSectionAccount => 'Account & backup';

  @override
  String get settingsBackupEnable => 'Enable backup';

  @override
  String get settingsBackupEnableSubtitle =>
      'Keep deadlines when switching devices';

  @override
  String get settingsBackupActive => 'Backup active';

  @override
  String get settingsBackupActiveSubtitle => 'Signed in';

  @override
  String get settingsSignOut => 'Sign out';

  @override
  String get settingsDeleteAccount => 'Delete account';

  @override
  String get settingsTrustHintLoggedIn =>
      'With backup you can restore your deadlines when you switch devices.';

  @override
  String get settingsTrustHintLoggedOut =>
      'Without an account, your deadlines are only stored on this device.';

  @override
  String get settingsSectionLegal => 'Legal';

  @override
  String get settingsLegal => 'Legal';

  @override
  String get settingsLegalSubtitle =>
      'Imprint, privacy policy, terms and licenses';

  @override
  String get settingsSectionHelp => 'Help & contact';

  @override
  String get settingsContact => 'Contact';

  @override
  String get settingsFeedback => 'Give feedback';

  @override
  String get settingsDeleteData => 'Delete data';

  @override
  String get settingsContactEmailSubject => 'Contact via FristFix';

  @override
  String get settingsFeedbackEmailSubject => 'FristFix feedback';

  @override
  String settingsEmailFallback(String email) {
    return 'Email: $email';
  }

  @override
  String get settingsSignOutDialogTitle => 'Sign out?';

  @override
  String get settingsSignOutDialogBody =>
      'Your local deadlines stay on this device.';

  @override
  String get settingsSignOutConfirm => 'Sign out';

  @override
  String get settingsSignOutSnackbar =>
      'Signed out. Your local deadlines are kept.';

  @override
  String get settingsDeleteAccountDialogTitle => 'Delete account?';

  @override
  String get settingsDeleteAccountDialogBody =>
      'Your account and all cloud data will be permanently deleted. Local deadlines are kept.';

  @override
  String get settingsDeleteAccountSnackbar =>
      'Account deleted. Your local deadlines are kept.';

  @override
  String get settingsDeleteAccountError =>
      'Please sign in again and then try again.';

  @override
  String get settingsDeleteDataDialogTitle => 'Delete all data?';

  @override
  String get settingsDeleteDataDialogBody =>
      'All saved deadlines and settings will be permanently deleted.';

  @override
  String get settingsDeleteDataSnackbar => 'All deadlines have been deleted.';

  @override
  String get settingsVersion => 'FristFix v1.0.0';

  @override
  String get legalOverviewTitle => 'Legal';

  @override
  String get legalOverviewIntro =>
      'Here you\'ll find all legal information about FristFix.';

  @override
  String get legalOverviewDisclaimer =>
      'FristFix is an organizational reminder and planning aid. Responsibility for the accuracy, review and observance of deadlines lies with the user.';

  @override
  String get legalOverviewImprint => 'Imprint';

  @override
  String get legalOverviewImprintSubtitle => 'Provider identification';

  @override
  String get legalOverviewPrivacy => 'Privacy';

  @override
  String get legalOverviewPrivacySubtitle => 'How FristFix handles your data';

  @override
  String get legalOverviewTerms => 'Terms';

  @override
  String get legalOverviewTermsSubtitle => 'Terms of use';

  @override
  String get legalOverviewLicenses => 'Licenses';

  @override
  String get legalOverviewLicensesSubtitle => 'Open-source licenses';

  @override
  String get imprintTitle => 'Imprint';

  @override
  String get imprintHeadline => 'Imprint';

  @override
  String get imprintSection1Title => 'Information according to § 5 DDG';

  @override
  String get imprintAddressBody =>
      'Philipp Schaefer\nCortijo las padillas 2\n29749 Almayate\nSpain';

  @override
  String get imprintEmailCopied => 'Email address copied.';

  @override
  String get imprintSection2Title => 'Responsible for the content';

  @override
  String get imprintSection3Title => 'Note about the app';

  @override
  String get imprintSection3Body =>
      'FristFix is not a comparison portal, does not broker contracts, and does not provide legal, tax or contractual advice.\n\nFristFix is an organizational reminder and planning aid. Responsibility for the accuracy, review and observance of deadlines lies with the user.';

  @override
  String get privacyTitle => 'Privacy Policy';

  @override
  String get privacyHeadline => 'Privacy Policy\nfor FristFix';

  @override
  String get privacyLastUpdated => 'Last updated: 30 April 2026';

  @override
  String get privacyIntro =>
      'We\'re glad you\'re interested in FristFix. Protecting your data is important to us. FristFix is an app that lets you manually save important deadlines such as cancellation deadlines, IDs, vehicle inspections, insurance, tax appointments, housing documents, school/daycare, and other paperwork, and get reminded in time.\n\nFristFix is completely free, not a comparison portal, brokers no contracts, shows no ads, and doesn\'t earn anything from provider switches or cancellations.';

  @override
  String get privacyS1Title => '1. Data controller';

  @override
  String get privacyS1Body =>
      'The data controller responsible for processing is:\n\nPhilipp Schaefer\nCortijo las padillas 2\n29749 Almayate\nSpain\nEmail: appfactorymalaga@gmail.com\n\nEmail for privacy inquiries: appfactorymalaga@gmail.com';

  @override
  String get privacyS2Title => '2. Basic principles of FristFix';

  @override
  String get privacyS2Body =>
      'FristFix can fundamentally be used locally.\n\nThat means:\n\n• You can use FristFix without an account.\n• Your deadlines are initially stored only on your device.\n• Without an account there is no automatic cloud sync.\n• An account is only required if you want to use features such as backup, restore or later synchronization.\n• We do not sell personal data.\n• We show no ads.\n• We broker no contracts.\n• We receive no provider commissions.';

  @override
  String get privacyS3Title => '3. What data does FristFix process?';

  @override
  String get privacyS31Title => '3.1 Locally stored deadline data';

  @override
  String get privacyS31Body =>
      'If you use FristFix without an account, the deadlines you enter are stored locally on your device.\n\nThis may include:\n\n• Deadline title, e.g. \"Phone contract\"\n• Provider, if you enter one\n• Category, e.g. insurance, car & inspection, ID & passport\n• Deadline type, e.g. cancellation deadline, expiry date, important appointment\n• Relevant date\n• Reminder times\n• Optional notes\n• Status, e.g. active, done or archived\n• Creation and modification date\n\nWithout an account, this data is generally not transmitted to us.\n\nNote: If you lose your device, delete the app, or reset your device, locally stored data may be lost unless you have enabled backup.';

  @override
  String get privacyS32Title => '3.2 Account data for optional sign-in';

  @override
  String get privacyS32Body =>
      'If you create an account, for example to back up your deadlines or restore them later on a new device, the following data may be processed:\n\n• Email address\n• User ID\n• Sign-in provider, e.g. Apple, Google or email\n• Time of account creation\n• Technical authentication data\n\nSign-in is handled via Firebase Authentication by Google.';

  @override
  String get privacyS33Title => '3.3 Cloud backup and synchronization';

  @override
  String get privacyS33Body =>
      'If you enable backup or synchronization, your deadline data is stored in the cloud so you can restore it or use it across devices later.\n\nThis may involve the deadline data described under 3.1.\n\nCloud backup is optional. Without it enabled, your deadlines stay local on your device.';

  @override
  String get privacyS34Title => '3.4 Technical data';

  @override
  String get privacyS34Body =>
      'Operating the app may involve processing technical data, such as:\n\n• Device information\n• Operating system version\n• App version\n• Technical error data\n• Timestamps of technical events\n• Language and region settings\n\nThis data is used for technical provisioning, troubleshooting, security and stability of the app.';

  @override
  String get privacyS4Title => '4. Purposes of processing';

  @override
  String get privacyS4Body =>
      'We process data for the following purposes:\n\n• Providing the app\'s features\n• Storing and displaying your deadlines\n• Reminding you of saved deadlines\n• Managing completed or archived deadlines\n• Optional account creation\n• Optional backup and restore\n• Technical security and stability of the app\n• Troubleshooting and support';

  @override
  String get privacyS5Title => '5. Legal bases for processing';

  @override
  String get privacyS5Body =>
      'Personal data is processed on the basis of the General Data Protection Regulation (GDPR).\n\nDepending on the feature, the following legal bases may apply in particular:';

  @override
  String get privacyS51Title =>
      '5.1 Performance of a contract, Art. 6(1)(b) GDPR';

  @override
  String get privacyS51Body =>
      'To the extent processing is necessary to provide you with the app\'s features, it is carried out to fulfill the usage relationship.\n\nThis applies in particular to:\n\n• Storing and displaying your deadlines\n• Reminder features\n• Account and backup features';

  @override
  String get privacyS52Title => '5.2 Consent, Art. 6(1)(a) GDPR';

  @override
  String get privacyS52Body =>
      'If processing is based solely on your consent, for example for optional permissions or certain notifications, we process data on the basis of your consent.\n\nYou can withdraw consent at any time with effect for the future.';

  @override
  String get privacyS53Title => '5.3 Legitimate interests, Art. 6(1)(f) GDPR';

  @override
  String get privacyS53Body =>
      'Certain technical processing is carried out on the basis of legitimate interests.\n\nOur legitimate interests are in particular:\n\n• Secure operation of the app\n• Preventing misuse\n• Troubleshooting\n• Improving stability';

  @override
  String get privacyS54Title => '5.4 Legal obligations, Art. 6(1)(c) GDPR';

  @override
  String get privacyS54Body =>
      'To the extent we are legally obliged to store or disclose certain data, processing is carried out on the basis of legal obligations.';

  @override
  String get privacyS6Title => '6. App permissions';

  @override
  String get privacyS61Title => '6.1 Notifications';

  @override
  String get privacyS61Body =>
      'FristFix may ask you to allow notifications so you can be reminded of saved deadlines in time.\n\nYou can disable notifications at any time in your device\'s system settings.';

  @override
  String get privacyS62Title =>
      '6.2 No camera or scanning requirement in the MVP';

  @override
  String get privacyS62Body =>
      'FristFix is manual-first in its current MVP. This means:\n\n• You enter deadlines manually.\n• There is no automatic document recognition.\n• No scan or OCR feature is required.\n• No IDs, contracts or documents are read automatically.\n\nIf such features are introduced later, this privacy policy will be updated accordingly.';

  @override
  String get privacyS7Title => '7. Local storage';

  @override
  String get privacyS7Body =>
      'If you use FristFix without an account, your deadlines are stored locally on your device.\n\nThis data is not automatically transmitted to us.\n\nYou can delete local data in the app by deleting individual deadlines or by removing the app\'s data or the app itself from your device.';

  @override
  String get privacyS8Title => '8. Firebase';

  @override
  String get privacyS8Body =>
      'We use Firebase services from Google Ireland Limited or Google LLC to provide optional features such as sign-in, authentication, cloud backup and technical app infrastructure.\n\nDepending on the implementation, the following Firebase services may be used in particular:\n\n• Firebase Authentication\n• Cloud Firestore\n• Firebase Cloud Messaging, if push features via Firebase are used later\n• Firebase Crashlytics, if technical error analysis is enabled\n\nFirebase processes data within the scope of the respective service. Google provides data processing and security terms for Firebase.\n\nIf you do not create an account and do not enable backup, your deadline data is generally not transmitted to Firebase for cloud backup.';

  @override
  String get privacyS9Title => '9. Apple App Store and Google Play';

  @override
  String get privacyS9Body =>
      'If you install FristFix via the Apple App Store or Google Play, Apple or Google process personal data under their own responsibility.\n\nApple\'s or Google\'s privacy terms apply to this processing.';

  @override
  String get privacyS10Title =>
      '10. No advertising, no tracking for advertising purposes';

  @override
  String get privacyS10Body =>
      'FristFix shows no ads.\n\nFristFix does not sell personal data.\n\nFristFix brokers no contracts and receives no provider commissions.\n\nWe do not use your deadline data to sell you provider switches, insurance, contracts or other commercial offers.';

  @override
  String get privacyS11Title => '11. No automated decisions';

  @override
  String get privacyS11Body =>
      'FristFix makes no automated decisions with legal effect or similarly significant impact within the meaning of Art. 22 GDPR.\n\nThe app only reminds you of data you entered yourself.';

  @override
  String get privacyS12Title => '12. Recipients of personal data';

  @override
  String get privacyS12Body =>
      'Personal data may, where necessary, be shared with the following categories of recipients:\n\n• Technical service providers\n• Hosting and cloud providers\n• Authentication providers\n• App store operators\n• Support and maintenance providers\n• Authorities, if legally required\n\nData is not shared for advertising purposes.';

  @override
  String get privacyS13Title => '13. Transfers to third countries';

  @override
  String get privacyS13Body =>
      'When using Firebase, Google services, Apple or Google Play, personal data may be processed outside the European Union or the European Economic Area.\n\nIf data is transferred to third countries, this only happens in compliance with legal requirements, in particular on the basis of appropriate safeguards such as standard contractual clauses, adequacy decisions, or comparable protection mechanisms.';

  @override
  String get privacyS14Title => '14. Retention period';

  @override
  String get privacyS14Body =>
      'We store personal data only for as long as necessary for the respective purposes.\n\nLocally stored deadlines remain on your device until you delete them, archive them, remove the app\'s data, or delete the app.\n\nCloud backup data remains stored as long as your account exists or until you delete the data.';

  @override
  String get privacyS15Title => '15. Your rights';

  @override
  String get privacyS15Body =>
      'Under the GDPR you have in particular the following rights:\n\n• Right to access\n• Right to rectification\n• Right to erasure\n• Right to restriction of processing\n• Right to data portability\n• Right to object to certain processing\n• Right to withdraw consent given\n• Right to lodge a complaint with a data protection supervisory authority';

  @override
  String get privacyS16Title => '16. Withdrawing consent';

  @override
  String get privacyS16Body =>
      'If processing is based on your consent, you can withdraw that consent at any time with effect for the future.\n\nExample: You can disable push notifications at any time in your device\'s system settings.';

  @override
  String get privacyS17Title => '17. Deleting your data';

  @override
  String get privacyS17Body =>
      'You can delete saved deadlines in the app.\n\nIf you use an account, you can request deletion of your personal data or your account via the following email address:\n\nappfactorymalaga@gmail.com\n\nOptional in the app: If an account deletion feature is implemented, you can also delete your account directly in the settings.';

  @override
  String get privacyS18Title => '18. Data security';

  @override
  String get privacyS18Body =>
      'We take technical and organizational measures to protect personal data against loss, misuse, unauthorized access and unauthorized disclosure.\n\nDepending on the implementation, these include in particular:\n\n• Local storage on the device\n• Access restrictions\n• Encrypted transmission, where cloud services are used\n• Access limited to necessary data only\n• Secure authentication methods\n• Regular technical updates';

  @override
  String get privacyS19Title => '19. Children and minors';

  @override
  String get privacyS19Body =>
      'FristFix is not specifically aimed at children under the age of 16.\n\nIf you are younger than 16, you should only use FristFix with the consent of your parents or legal guardians.';

  @override
  String get privacyS20Title => '20. Changes to this privacy policy';

  @override
  String get privacyS20Body =>
      'We may adapt this privacy policy if the app\'s features, the services used, or legal requirements change.\n\nThe current version is available in the app under \"Privacy\".';

  @override
  String get privacyS21Title => '21. Contact';

  @override
  String get privacyS21Body =>
      'If you have questions about privacy, you can contact us:\n\nPhilipp Schaefer\nCortijo las padillas 2\n29749 Almayate\nSpain\nEmail: appfactorymalaga@gmail.com';

  @override
  String get termsTitle => 'Terms of Use';

  @override
  String get termsHeadline => 'Terms of Use\nfor FristFix';

  @override
  String get termsLastUpdated => 'Last updated: 30 April 2026';

  @override
  String get termsS1Title => '1. Provider';

  @override
  String get termsS1Body =>
      'These Terms of Use apply to the use of the \"FristFix\" app.\n\nThe provider of the app is:\n\nPhilipp Schaefer\nCortijo las padillas 2\n29749 Almayate\nSpain\nEmail: appfactorymalaga@gmail.com\n\nReferred to below as \"we\", \"us\" or \"provider\".';

  @override
  String get termsS2Title => '2. Subject matter of the app';

  @override
  String get termsS2Body =>
      'FristFix is an app for manually managing and being reminded of deadlines, appointments and other important dates.\n\nUsers can, for example, save the following deadlines in the app:\n\n• Cancellation deadlines\n• Contract deadlines\n• Expiry dates of IDs or passports\n• Vehicle inspection appointments\n• Insurance deadlines\n• Tax appointments\n• School, daycare or administrative deadlines\n• Other personal reminders\n\nFristFix is not a comparison portal, brokers no contracts, provides no legal advice, and does not replace independent review of contract documents, statutory deadlines, or administrative requirements.';

  @override
  String get termsS3Title => '3. Use without an account';

  @override
  String get termsS3Body =>
      'FristFix can generally be used without an account.\n\nIn that case, the deadlines entered are stored locally on the user\'s device.\n\nWithout an account there is no automatic cloud sync and no automatic backup. If the device is lost, the app is deleted, or the device is reset, locally stored data may be lost.';

  @override
  String get termsS4Title => '4. Optional account and backup';

  @override
  String get termsS4Body =>
      'Users can optionally create an account to use features such as backup, restore, or later synchronization.\n\nAn account is not required for basic use of the app but may be necessary for certain additional features.\n\nDetails on data processing can be found in the privacy policy.';

  @override
  String get termsS5Title => '5. Free of charge';

  @override
  String get termsS5Body =>
      'FristFix can be used entirely free of charge. There are no paid add-on features, no subscription, and no in-app purchases.\n\nAll features of the app, in particular the number of deadlines that can be saved, reminders, recurrences, and the calendar view, are available to all users without restriction.';

  @override
  String get termsS6Title => '6. User responsibility';

  @override
  String get termsS6Body =>
      'The user is solely responsible for ensuring that the data they enter is correct, complete and up to date.\n\nThis applies in particular to:\n\n• Deadline data\n• Cancellation deadlines\n• Contract terms\n• Reminder times\n• Provider details\n• Notes\n• Other relevant information\n\nThe user is also solely responsible for checking important deadlines against the relevant original documents, contracts, official letters, or statutory requirements.\n\nFristFix only reminds the user of data they entered or confirmed themselves. The app cannot guarantee that a deadline is legally, contractually, or factually correct.';

  @override
  String get termsS7Title => '7. No legal, tax or contractual advice';

  @override
  String get termsS7Body =>
      'FristFix does not provide legal advice, tax advice, financial advice, or contractual advice.\n\nThe app only supports users organizationally in keeping track of deadlines they entered themselves.\n\nIn particular, FristFix does not replace:\n\n• Review of contracts\n• Review of statutory deadlines\n• Advice from lawyers\n• Advice from tax advisors\n• Advice from consumer protection agencies\n• Review by authorities or contractual partners';

  @override
  String get termsS8Title => '8. Reminders and notifications';

  @override
  String get termsS8Body =>
      'FristFix can remind users of saved deadlines.\n\nHowever, notifications may depend on various factors, in particular:\n\n• Device settings\n• Operating system settings\n• Enabled or disabled push permissions\n• Power-saving mode\n• Internet connection\n• App permissions\n• Technical disruptions\n• Operating system changes\n• Deletion or deactivation of the app\n\nWe make no guarantee that every reminder will be displayed correctly, on time, or at all.\n\nThe user remains solely responsible for independently checking and meeting important deadlines.';

  @override
  String get termsS9Title => '9. No guarantee for deadlines';

  @override
  String get termsS9Body =>
      'FristFix makes no guarantee that saved deadlines are correct, complete, timely, legally accurate, or economically sensible.\n\nIn particular, we make no guarantee that:\n\n• A cancellation deadline was calculated correctly\n• A contract end date was recorded correctly\n• An official appointment was saved correctly\n• A user is reminded of a deadline in time\n• A deadline is not missed\n• Using the app avoids costs, disadvantages, or damages\n\nFristFix is an organizational reminder and planning aid. Responsibility for meeting deadlines lies with the user.';

  @override
  String get termsS10Title => '10. Liability for missed deadlines';

  @override
  String get termsS10Body =>
      'The user acknowledges that FristFix only provides a supportive reminder function.\n\nTo the extent permitted by law, we are not liable for damages, costs, disadvantages, contract extensions, missed cancellations, missed appointments, administrative disadvantages, or other consequences arising from a deadline not being met, being met incorrectly, or being met late.\n\nThis applies in particular where the missed deadline is due to:\n\n• Incorrect or incomplete entries by the user\n• Data that was not updated\n• Disabled notifications\n• Missing app permissions\n• Loss of the device\n• Deletion of the app\n• Technical disruptions of the device\n• Operating system problems\n• Lack of internet connection\n• App store, Firebase, or other third-party service disruptions\n• Failure by the user to check the original documents\n\nThe user\'s obligation to independently check important deadlines and take appropriate precautions of their own remains unaffected.';

  @override
  String get termsS11Title => '11. Statutory limits of liability';

  @override
  String get termsS11Body =>
      'Our liability is not excluded or limited for:\n\n• Intent\n• Gross negligence\n• Injury to life, body, or health\n• Mandatory statutory liability\n• Claims under product liability law\n• Breach of material contractual obligations, to the extent legally required\n\nFor slightly negligent breaches of material contractual obligations, liability is, to the extent legally permitted, limited to foreseeable damage typical for the type of contract.\n\nMaterial contractual obligations are obligations whose fulfillment makes the proper performance of the contract possible in the first place and on whose observance the user may regularly rely.\n\nOtherwise, liability is excluded to the extent legally permitted.';

  @override
  String get termsS12Title => '12. Availability of the app';

  @override
  String get termsS12Body =>
      'We strive for reliable operation of the app.\n\nHowever, we do not guarantee uninterrupted, error-free, or constantly available use.\n\nAvailability may in particular be limited by:\n\n• Maintenance work\n• Technical disruptions\n• Updates\n• Operating system changes\n• App store requirements\n• Disruptions at third-party providers\n• Force majeure';

  @override
  String get termsS13Title => '13. Third-party providers';

  @override
  String get termsS13Body =>
      'Third-party providers may be used for certain features, in particular:\n\n• Apple App Store\n• Google Play\n• Firebase\n• Other technical service providers, where applicable\n\nThe respective terms of use and privacy terms of these third-party providers apply in addition to their services and systems.\n\nTo the extent legally permitted, we are not liable for disruptions or outages that fall within the responsibility of third-party providers.';

  @override
  String get termsS14Title => '14. User obligations';

  @override
  String get termsS14Body =>
      'The user agrees to use the app only lawfully.\n\nIn particular, the following is prohibited:\n\n• Abusive use of the app\n• Manipulation of the app\n• Use of automated access without permission\n• Entering unlawful content\n• Infringing the rights of third parties';

  @override
  String get termsS15Title => '15. Changes to the app';

  @override
  String get termsS15Body =>
      'We may further develop, improve, change, or adapt individual features of the app, to the extent reasonable for users.\n\nThis may in particular be necessary to:\n\n• Improve security\n• Fix bugs\n• Adapt to operating systems\n• Implement legal requirements\n• Introduce new features\n• Remove no-longer-supported features';

  @override
  String get termsS16Title => '16. Changes to these terms';

  @override
  String get termsS16Body =>
      'We may change these terms if necessary for objective reasons, in particular in the event of:\n\n• Changes to the app\'s features\n• Changes in the legal situation\n• Changes to technical processes\n• Adjustments to app store requirements\n\nWe will inform users of material changes in a suitable manner.';

  @override
  String get termsS17Title => '17. Privacy';

  @override
  String get termsS17Body =>
      'Information on the processing of personal data can be found in our privacy policy.\n\nIt is available in the app under \"Privacy\".';

  @override
  String get termsS18Title => '18. Governing law';

  @override
  String get termsS18Body =>
      'The law of the Federal Republic of Germany applies, excluding the UN Convention on the International Sale of Goods.\n\nIf the user is a consumer and habitually resides in another EU member state, mandatory consumer protection provisions of that state remain unaffected.';

  @override
  String get termsS19Title => '19. Dispute resolution';

  @override
  String get termsS19Body =>
      'The European Commission provides a platform for online dispute resolution:\n\nhttps://ec.europa.eu/consumers/odr/\n\nWe are neither obliged nor willing to participate in dispute resolution proceedings before a consumer arbitration board unless legally required.';

  @override
  String get termsS20Title => '20. Final provisions';

  @override
  String get termsS20Body =>
      'Should individual provisions of these terms be or become invalid, the validity of the remaining provisions remains unaffected.\n\nThe invalid provision shall be replaced by the applicable statutory provisions.';

  @override
  String get termsS21Title => '21. Contact';

  @override
  String get termsS21Body =>
      'If you have questions about these terms, you can reach us at:\n\nPhilipp Schaefer\nCortijo las padillas 2\n29749 Almayate\nSpain\nEmail: appfactorymalaga@gmail.com';

  @override
  String get notificationChannelName => 'Deadline reminders';

  @override
  String get notificationChannelDescription =>
      'Reminders for important deadlines';

  @override
  String get notificationTestTitle => 'FristFix test';

  @override
  String get notificationTestBody => 'Notifications are working!';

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
    return '$typeLabel is due today. ($recurrenceLabel)';
  }

  @override
  String notificationDueToday(String typeLabel) {
    return '$typeLabel is due today.';
  }
}
