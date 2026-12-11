// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'FristFix';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonLater => 'Más tarde';

  @override
  String get commonBack => 'Atrás';

  @override
  String get commonNext => 'Siguiente';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get commonNone => 'Ninguno';

  @override
  String get emptyStateNoDeadlinesTitle => 'Aún no hay plazos guardados';

  @override
  String get emptyStateNoDeadlinesSubtitle =>
      'Guarda tu primer plazo y FristFix te avisará a tiempo.';

  @override
  String get commonAddFirstDeadline => 'Añadir primer plazo';

  @override
  String get commonFrequentDeadlines => 'Plazos frecuentes';

  @override
  String get snackbarCompletedArchived => 'Hecho. Este plazo se ha archivado.';

  @override
  String get snackbarCompletedRecurring =>
      'Hecho. Se ha creado el siguiente plazo.';

  @override
  String get categoryHandyInternet => 'Móvil e Internet';

  @override
  String get categoryStromGas => 'Luz y gas';

  @override
  String get categoryVersicherung => 'Seguro';

  @override
  String get categoryAusweisPass => 'DNI y pasaporte';

  @override
  String get categoryAutoTuev => 'Coche e ITV';

  @override
  String get categoryWohnungMiete => 'Vivienda y alquiler';

  @override
  String get categorySteuer => 'Impuestos';

  @override
  String get categorySchuleKita => 'Colegio y guardería';

  @override
  String get categoryGesundheit => 'Salud';

  @override
  String get categoryFitnessWellness => 'Fitness y bienestar';

  @override
  String get categorySonstiges => 'Otros';

  @override
  String get typeKuendigungsfristLabel => 'Plazo de cancelación';

  @override
  String get typeKuendigungsfristDescription =>
      'Para contratos, suscripciones, seguros';

  @override
  String get typeAblaufdatumLabel => 'Fecha de caducidad';

  @override
  String get typeAblaufdatumDescription =>
      'Para DNI, pasaporte, ITV, documentos';

  @override
  String get typeTerminLabel => 'Cita';

  @override
  String get typeTerminDescription =>
      'Para médico, administración, impuestos, colegio';

  @override
  String get typeGesundheitFitnessLabel => 'Salud y fitness';

  @override
  String get typeGesundheitFitnessDescription =>
      'Para medicina, gimnasio, vitaminas';

  @override
  String get typeGeburtstagLabel => 'Cumpleaños';

  @override
  String get typeGeburtstagDescription => 'Para familia, amigos, compañeros';

  @override
  String get typeEigeneErinnerungLabel => 'Recordatorio propio';

  @override
  String get typeEigeneErinnerungDescription => 'Para todo lo demás';

  @override
  String get statusImBlick => 'Controlado';

  @override
  String get statusBaldWichtig => 'Próximamente';

  @override
  String get statusKritisch => 'Crítico';

  @override
  String get statusBittePruefen => 'Por favor revisa';

  @override
  String get statusErledigt => 'Hecho';

  @override
  String get recurrenceNone => 'Sin repetición';

  @override
  String get recurrenceWeekly => 'Semanal';

  @override
  String get recurrenceMonthly => 'Mensual';

  @override
  String get recurrenceHalfYearly => 'Semestral';

  @override
  String get recurrenceYearly => 'Anual';

  @override
  String get recurrenceCustom => 'Personalizado';

  @override
  String recurrenceUnitDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return '$_temp0';
  }

  @override
  String recurrenceUnitWeeks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'semanas',
      one: 'semana',
    );
    return '$_temp0';
  }

  @override
  String recurrenceUnitMonths(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'meses',
      one: 'mes',
    );
    return '$_temp0';
  }

  @override
  String recurrenceUnitYears(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'años',
      one: 'año',
    );
    return '$_temp0';
  }

  @override
  String recurrenceCustomLabel(int interval, String unit) {
    return 'Cada $interval $unit';
  }

  @override
  String get recurrenceOnce => 'Una vez';

  @override
  String reminderDaysBefore(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días antes',
      one: '1 día antes',
    );
    return '$_temp0';
  }

  @override
  String reminderWeeksBefore(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semanas antes',
      one: '1 semana antes',
    );
    return '$_temp0';
  }

  @override
  String reminderMonthsBefore(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meses antes',
      one: '1 mes antes',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count horas antes',
      one: '1 hora antes',
    );
    return '$_temp0';
  }

  @override
  String reminderMinutesBefore(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutos antes',
      one: '1 minuto antes',
    );
    return '$_temp0';
  }

  @override
  String reminderAbsolute(int day, int month, String time) {
    return 'El $day/$month a las $time';
  }

  @override
  String get reminderUnknown => 'Desconocido';

  @override
  String get remindersNone => 'Sin recordatorios';

  @override
  String remindersSummary(String parts) {
    return '$parts antes';
  }

  @override
  String get remindersSelectAny => 'Elige tantos recordatorios como quieras.';

  @override
  String get recurrenceCustomIntervalLabel => 'Intervalo personalizado';

  @override
  String get recurrenceEvery => 'Cada';

  @override
  String daysRemainingOverdue(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Venció hace $count días',
      one: 'Venció hace 1 día',
    );
    return '$_temp0';
  }

  @override
  String get daysRemainingToday => 'Vence hoy';

  @override
  String daysRemainingFuture(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count días',
      one: 'Queda 1 día',
    );
    return '$_temp0';
  }

  @override
  String get suggestionHandyvertrag => 'Contrato de móvil';

  @override
  String get suggestionAusweis => 'DNI';

  @override
  String get suggestionTuev => 'ITV';

  @override
  String get suggestionVersicherung => 'Seguro';

  @override
  String get suggestionSteuer => 'Impuestos';

  @override
  String get suggestionStromvertrag => 'Contrato de luz';

  @override
  String get suggestionReisepass => 'Pasaporte';

  @override
  String get suggestionFuehrerschein => 'Carné de conducir';

  @override
  String get suggestionMietvertrag => 'Contrato de alquiler';

  @override
  String get suggestionFitnessstudio => 'Gimnasio';

  @override
  String get suggestionStreamingAbo => 'Suscripción de streaming';

  @override
  String get suggestionKitaAnmeldung => 'Inscripción en guardería';

  @override
  String get suggestionVorsorgetermin => 'Revisión médica';

  @override
  String get suggestionGarantie => 'Garantía';

  @override
  String calendarExportDescriptionProvider(String provider) {
    return 'Proveedor: $provider';
  }

  @override
  String get calendarExportDescriptionFooter => 'Recordatorio de FristFix';

  @override
  String get calendarExportAdded => 'El plazo se añadió al calendario.';

  @override
  String get calendarExportCancelled =>
      'Se canceló la exportación al calendario.';

  @override
  String get calendarExportUnsupported =>
      'La exportación al calendario no es compatible con este dispositivo.';

  @override
  String get onboardingValueHeadline =>
      'No vuelvas a perder\nun plazo importante.';

  @override
  String get onboardingValueSubtitle =>
      'FristFix te avisa a tiempo sobre contratos, documentos, tu coche, impuestos y papeleo.';

  @override
  String get onboardingValueBadge =>
      'Privado. Sin anuncios. Sin comisiones de proveedores.';

  @override
  String get onboardingGetStarted => 'Empezar';

  @override
  String get onboardingAhaHeadline => '¿Qué no quieres\nvolver a olvidar?';

  @override
  String get onboardingAhaSubtitle =>
      'FristFix te ayuda con los plazos típicos del día a día.';

  @override
  String get onboardingAhaPersonalausweis => 'DNI';

  @override
  String get onboardingAhaReisepass => 'Pasaporte';

  @override
  String get onboardingAhaTuev => 'ITV';

  @override
  String get onboardingAhaHandyvertrag => 'Contrato de móvil';

  @override
  String get onboardingAhaVersicherung => 'Seguro';

  @override
  String get onboardingAhaSteuertermin => 'Cita de impuestos';

  @override
  String get onboardingAhaKitaSchule => 'Guardería/Colegio';

  @override
  String get onboardingAhaGeburtstag => 'Cumpleaños';

  @override
  String get onboardingAhaEigeneErinnerung => 'Recordatorio propio';

  @override
  String get onboardingAhaFootnote =>
      'Más adelante puedes añadir cualquier plazo tú mismo.';

  @override
  String get onboardingTrustHeadline => 'Tus plazos siguen\nsiendo solo tuyos.';

  @override
  String get onboardingTrustSubtitle =>
      'FristFix no es un portal de comparación. No mostramos anuncios, no intermediamos contratos y no vendemos datos.';

  @override
  String get onboardingTrustRow1Title => 'Sin firma de contratos';

  @override
  String get onboardingTrustRow1Text => 'FristFix solo te avisa. Tú decides.';

  @override
  String get onboardingTrustRow2Title => 'Sin comisiones de proveedores';

  @override
  String get onboardingTrustRow2Text =>
      'No ganamos nada con cambios o cancelaciones.';

  @override
  String get onboardingTrustRow3Title => 'Se puede usar sin cuenta';

  @override
  String get onboardingTrustRow3Text =>
      'Tus plazos se guardan solo en tu dispositivo, salvo que actives la copia de seguridad.';

  @override
  String get onboardingTrustFootnote =>
      'Solo guardamos lo que introduces para tus plazos.';

  @override
  String get onboardingTrustToOverview => 'Ir al resumen';

  @override
  String get navOverview => 'Resumen';

  @override
  String get navCalendar => 'Calendario';

  @override
  String get navDeadlines => 'Plazos';

  @override
  String get navAdd => 'Añadir';

  @override
  String get dashboardTitleBadWeek => 'Por favor revisa';

  @override
  String get dashboardTitleGoodWeek => 'Todo controlado';

  @override
  String dashboardCriticalCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plazos están por vencer.',
      one: 'Un plazo está por vencer.',
    );
    return '$_temp0';
  }

  @override
  String get dashboardNoCritical => 'No hay plazos críticos esta semana.';

  @override
  String get dashboardSoonImportant => 'Próximamente';

  @override
  String get dashboardInSight => 'Controlado';

  @override
  String get dashboardAllGoodTitle => 'Estás bien preparado.';

  @override
  String get dashboardAllGoodSubtitle =>
      'Te avisaremos a tiempo cuando un plazo se vuelva importante.';

  @override
  String get deadlinesTitle => 'Mis plazos';

  @override
  String get deadlinesSubtitle => 'Todo lo que no quieres olvidar.';

  @override
  String get deadlinesFilterAll => 'Todos';

  @override
  String get deadlinesFilterSoonImportant => 'Próximamente';

  @override
  String get deadlinesFilterCritical => 'Críticos';

  @override
  String get deadlinesFilterContracts => 'Contratos';

  @override
  String get deadlinesFilterIds => 'Documentos';

  @override
  String get deadlinesFilterCar => 'Coche';

  @override
  String get deadlinesFilterHousing => 'Vivienda';

  @override
  String get deadlinesFilterTax => 'Impuestos';

  @override
  String get deadlinesFilterDone => 'Hechos';

  @override
  String get deadlinesEmptyDoneTitle => 'No hay plazos completados';

  @override
  String get deadlinesEmptyDoneSubtitle =>
      'Los plazos completados aparecerán aquí.';

  @override
  String get deadlinesEmptyCategoryTitle => 'No hay plazos en esta categoría';

  @override
  String get deadlinesEmptyCategorySubtitle =>
      'Todo tranquilo. Te avisaremos a tiempo.';

  @override
  String get calendarTitle => 'Calendario de plazos';

  @override
  String get calendarSubtitle => 'Tus plazos guardados de un vistazo, por mes.';

  @override
  String get calendarMonthEmpty =>
      'Todo tranquilo este mes.\nAquí aparecerán tus plazos guardados.';

  @override
  String get calendarDayEmpty => 'No hay plazos este día.';

  @override
  String calendarDayCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plazos este día',
      one: '1 plazo este día',
    );
    return '$_temp0';
  }

  @override
  String get addDeadlineTitleNew => 'Añadir plazo';

  @override
  String get addDeadlineTitleSaved => 'Plazo guardado';

  @override
  String get addDeadlineStep1Headline => '¿Qué quieres guardar?';

  @override
  String get addDeadlineFormHeadline => 'Introduce los detalles';

  @override
  String get addDeadlineNameLabelDefault => 'Nombre';

  @override
  String get addDeadlineNameLabelBirthday => 'Nombre de la persona';

  @override
  String get addDeadlineNameHintCancellation =>
      'p. ej. contrato de móvil Vodafone';

  @override
  String get addDeadlineNameHintExpiry => 'p. ej. DNI, pasaporte';

  @override
  String get addDeadlineNameHintAppointment =>
      'p. ej. asesor fiscal, ayuntamiento';

  @override
  String get addDeadlineNameHintBirthday => 'p. ej. Mamá, Max, Lisa';

  @override
  String get addDeadlineNameHintCustom =>
      'p. ej. cancelar el piso, cambiar neumáticos';

  @override
  String get addDeadlineNameHintDefault => 'Nombre del plazo';

  @override
  String get addDeadlineProviderLabelDefault => 'Proveedor (opcional)';

  @override
  String get addDeadlineProviderLabelExpiry => 'Autoridad emisora (opcional)';

  @override
  String get addDeadlineProviderHintCancellation =>
      'p. ej. Vodafone, Allianz, E.ON';

  @override
  String get addDeadlineProviderHintExpiry =>
      'p. ej. ayuntamiento, oficina provincial';

  @override
  String get addDeadlineProviderHintDefault => 'p. ej. proveedor';

  @override
  String get addDeadlineContractEndLabel => 'Fin del contrato (opcional)';

  @override
  String get addDeadlineDateLabelCancellation => 'Última fecha de cancelación';

  @override
  String get addDeadlineDateLabelExpiry => 'Fecha de caducidad';

  @override
  String get addDeadlineDateLabelAppointment => 'Fecha de la cita';

  @override
  String get addDeadlineDateLabelBirthday => 'Cumpleaños';

  @override
  String get addDeadlineDateLabelCustom => 'Fecha';

  @override
  String get addDeadlineDateLabelDefault => 'Fecha relevante';

  @override
  String get addDeadlineDatePickHint => 'Elegir fecha';

  @override
  String get addDeadlineNotesLabel => 'Nota (opcional)';

  @override
  String get addDeadlineNotesHintCancellation =>
      'p. ej. número de cliente, tarifa, número de contrato';

  @override
  String get addDeadlineNotesHintExpiry =>
      'p. ej. número de documento, fecha de emisión';

  @override
  String get addDeadlineNotesHintAppointment =>
      'p. ej. dirección, documentos a traer';

  @override
  String get addDeadlineNotesHintBirthday => 'p. ej. idea de regalo, edad';

  @override
  String get addDeadlineNotesHintCustom => 'p. ej. detalles, notas';

  @override
  String get addDeadlineNotesHintDefault => 'p. ej. notas';

  @override
  String get addDeadlineNameMissing => 'Introduce un nombre.';

  @override
  String get addDeadlineDateMissing => 'Elige una fecha.';

  @override
  String get addDeadlineRecurrenceHeadline => 'Repetición y recordatorios';

  @override
  String get addDeadlineRecurrenceSubtitle =>
      'Define con qué frecuencia se repite el plazo y cuándo queremos avisarte.';

  @override
  String get addDeadlineNextToSummary => 'Continuar al resumen';

  @override
  String get addDeadlineSummaryHeadline => 'Resumen';

  @override
  String get addDeadlineSummaryName => 'Nombre';

  @override
  String get addDeadlineSummaryProvider => 'Proveedor';

  @override
  String get addDeadlineSummaryDate => 'Fecha';

  @override
  String get addDeadlineSummaryType => 'Tipo';

  @override
  String get addDeadlineSummaryRecurrence => 'Repetición';

  @override
  String get addDeadlineSummaryReminders => 'Recordatorios';

  @override
  String get addDeadlineSave => 'Guardar plazo';

  @override
  String get addDeadlineSavedRecurringSubtitle =>
      'Plazo recurrente guardado. Te avisaremos a tiempo.';

  @override
  String get addDeadlineSavedSubtitle => 'Te avisaremos a tiempo.';

  @override
  String get addDeadlineAddAnother => 'Añadir otro plazo';

  @override
  String get editDeadlineTitle => 'Editar';

  @override
  String get editDeadlineNameHint => 'p. ej. contrato de móvil Vodafone';

  @override
  String get editDeadlineCategoryLabel => 'Categoría';

  @override
  String get editDeadlineDateLabel => 'Fecha';

  @override
  String get editDeadlineProviderLabel => 'Proveedor (opcional)';

  @override
  String get editDeadlineProviderHint => 'p. ej. Vodafone';

  @override
  String get editDeadlineNotesLabel => 'Nota (opcional)';

  @override
  String get editDeadlineNotesHint => 'p. ej. número de cliente, tarifa';

  @override
  String get editDeadlineSave => 'Guardar cambios';

  @override
  String get editDeadlineSaved => 'Guardado. Te avisaremos a tiempo.';

  @override
  String get deadlineDetailsTitle => 'Detalles del plazo';

  @override
  String get deadlineDetailsNotFound => 'Plazo no encontrado.';

  @override
  String deadlineDetailsRemindersIntro(String parts) {
    return 'Te avisaremos $parts.';
  }

  @override
  String get deadlineDetailsProvider => 'Proveedor';

  @override
  String get deadlineDetailsContractEnd => 'Fin del contrato';

  @override
  String get deadlineDetailsCategory => 'Categoría';

  @override
  String get deadlineDetailsNotes => 'Nota';

  @override
  String get deadlineDetailsReminders => 'Recordatorios';

  @override
  String get deadlineDetailsRemindersNone => 'Sin recordatorios';

  @override
  String deadlineDetailsRemindersActive(int count, String parts) {
    return '$count activos – $parts';
  }

  @override
  String get deadlineDetailsRecurrence => 'Repetición';

  @override
  String get deadlineDetailsMarkDoneRecurring =>
      'Hecho – crear el siguiente plazo';

  @override
  String get deadlineDetailsMarkDone => 'Marcar como hecho';

  @override
  String get deadlineDetailsStopRecurrence => 'Detener repetición';

  @override
  String get deadlineDetailsStopRecurrenceSnackbar => 'Repetición detenida.';

  @override
  String get deadlineDetailsEdit => 'Editar';

  @override
  String get deadlineDetailsAddToCalendar => 'Añadir al calendario';

  @override
  String get deadlineDetailsArchive => 'Archivar';

  @override
  String get deadlineDetailsArchivedSnackbar => 'Plazo archivado.';

  @override
  String get deadlineDetailsDelete => 'Eliminar';

  @override
  String get deadlineDetailsDeleteDialogTitle => '¿Eliminar plazo?';

  @override
  String get deadlineDetailsDeleteDialogBody =>
      'Este plazo se eliminará de forma permanente.';

  @override
  String get deadlineDetailsDisclaimer =>
      'Comprueba siempre los plazos importantes con tus documentos originales. FristFix te ayuda a recordar, pero no sustituye una revisión legal o contractual.';

  @override
  String get signupTitle => 'Proteger tus plazos';

  @override
  String get signupMethodHeadline => 'Protege tus plazos gratis';

  @override
  String get signupMethodSubtitle =>
      'Crea una cuenta gratuita para que tus plazos se conserven al cambiar de dispositivo.';

  @override
  String get signupGoogle => 'Continuar con Google';

  @override
  String get signupApple => 'Continuar con Apple';

  @override
  String get signupEmail => 'Proteger con email';

  @override
  String get signupTrustHint =>
      'Tus datos siguen siendo privados. Solo usamos tu cuenta para la copia de seguridad y la sincronización.';

  @override
  String get signupLocalHint =>
      'Sin una cuenta, tus plazos solo se guardan en este dispositivo.';

  @override
  String get signupEmailFormHeadline => 'Proteger con email';

  @override
  String get signupEmailFormSubtitle =>
      'Introduce tu correo electrónico y una contraseña. Si aún no tienes cuenta, se creará una automáticamente.';

  @override
  String get signupEmailLabel => 'Email';

  @override
  String get signupEmailHint => 'tu@email.com';

  @override
  String get signupPasswordLabel => 'Contraseña';

  @override
  String get signupPasswordForgot => '¿Olvidaste tu contraseña?';

  @override
  String get signupPasswordHint => 'Al menos 6 caracteres';

  @override
  String get signupSaveFree => 'Proteger gratis';

  @override
  String get signupErrorGeneric =>
      'Lo sentimos, algo salió mal. Inténtalo de nuevo más tarde.';

  @override
  String get signupErrorEmailMissing =>
      'Introduce tu dirección de correo electrónico.';

  @override
  String get signupErrorPasswordTooShort =>
      'La contraseña debe tener al menos 6 caracteres.';

  @override
  String get signupErrorEmailMissingForReset =>
      'Primero introduce tu dirección de correo electrónico.';

  @override
  String signupResetEmailSent(String email) {
    return 'Se envió un correo para restablecer la contraseña a $email.';
  }

  @override
  String get signupErrorUserNotFound =>
      'No se encontró ninguna cuenta con este correo electrónico.';

  @override
  String get signupVerificationHint =>
      'Cuenta creada. Confirma tu dirección de correo electrónico con el enlace de tu bandeja de entrada.';

  @override
  String get signupBackupActivated =>
      'Copia de seguridad activada. Tus plazos se han sincronizado.';

  @override
  String get signupErrorEmailInUse =>
      'Este correo electrónico ya está en uso. Intenta iniciar sesión.';

  @override
  String get signupErrorWrongPassword =>
      'El correo electrónico o la contraseña no son correctos.';

  @override
  String get signupErrorInvalidEmail =>
      'Introduce una dirección de correo electrónico válida.';

  @override
  String get signupErrorTooManyRequests =>
      'Demasiados intentos. Espera un momento.';

  @override
  String get signupErrorNetwork => 'Sin conexión a internet. Comprueba tu red.';

  @override
  String get signupPromptTitle => 'Protege tus plazos gratis';

  @override
  String signupPromptBody(int count) {
    return 'Tienes $count plazos importantes guardados. Crea una cuenta gratuita para que tus plazos se conserven al cambiar de dispositivo.';
  }

  @override
  String get signupPromptButton => 'Proteger gratis';

  @override
  String get signupPromptLocalHint =>
      'Sin una cuenta, tus plazos solo se guardan en este dispositivo.';

  @override
  String get notificationPrePromptHeadline => 'Recibe avisos a tiempo';

  @override
  String get notificationPrePromptBody =>
      'FristFix usa notificaciones para que no se te pasen plazos importantes.';

  @override
  String get notificationPrePromptHint =>
      'Puedes cambiar las notificaciones en cualquier momento desde los ajustes del sistema.';

  @override
  String get notificationPrePromptAllow => 'Permitir notificaciones';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsSectionAppearance => 'Apariencia';

  @override
  String get settingsAppearanceLabel => 'Apariencia';

  @override
  String get settingsThemeSystem => 'Sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsSectionLanguage => 'Idioma';

  @override
  String get settingsLanguageLabel => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Idioma del sistema';

  @override
  String get settingsLanguageDe => 'Alemán';

  @override
  String get settingsLanguageEn => 'Inglés';

  @override
  String get settingsLanguageEs => 'Español';

  @override
  String get settingsSectionNotifications => 'Notificaciones';

  @override
  String get settingsPushNotifications => 'Notificaciones push';

  @override
  String get settingsDefaultReminders => 'Recordatorios predeterminados';

  @override
  String get settingsSectionAccount => 'Cuenta y copia de seguridad';

  @override
  String get settingsBackupEnable => 'Activar copia de seguridad';

  @override
  String get settingsBackupEnableSubtitle =>
      'Conserva los plazos al cambiar de dispositivo';

  @override
  String get settingsBackupActive => 'Copia de seguridad activa';

  @override
  String get settingsBackupActiveSubtitle => 'Sesión iniciada';

  @override
  String get settingsSignOut => 'Cerrar sesión';

  @override
  String get settingsDeleteAccount => 'Eliminar cuenta';

  @override
  String get settingsTrustHintLoggedIn =>
      'Con la copia de seguridad puedes restaurar tus plazos al cambiar de dispositivo.';

  @override
  String get settingsTrustHintLoggedOut =>
      'Sin una cuenta, tus plazos solo se guardan en este dispositivo.';

  @override
  String get settingsSectionLegal => 'Legal';

  @override
  String get settingsLegal => 'Legal';

  @override
  String get settingsLegalSubtitle =>
      'Aviso legal, privacidad, términos y licencias';

  @override
  String get settingsSectionHelp => 'Ayuda y contacto';

  @override
  String get settingsContact => 'Contacto';

  @override
  String get settingsFeedback => 'Enviar comentarios';

  @override
  String get settingsDeleteData => 'Eliminar datos';

  @override
  String get settingsContactEmailSubject => 'Contacto a través de FristFix';

  @override
  String get settingsFeedbackEmailSubject => 'Comentarios de FristFix';

  @override
  String settingsEmailFallback(String email) {
    return 'Email: $email';
  }

  @override
  String get settingsSignOutDialogTitle => '¿Cerrar sesión?';

  @override
  String get settingsSignOutDialogBody =>
      'Tus plazos locales se conservarán en este dispositivo.';

  @override
  String get settingsSignOutConfirm => 'Cerrar sesión';

  @override
  String get settingsSignOutSnackbar =>
      'Sesión cerrada. Tus plazos locales se conservan.';

  @override
  String get settingsDeleteAccountDialogTitle => '¿Eliminar cuenta?';

  @override
  String get settingsDeleteAccountDialogBody =>
      'Tu cuenta y todos los datos en la nube se eliminarán de forma permanente. Los plazos locales se conservan.';

  @override
  String get settingsDeleteAccountSnackbar =>
      'Cuenta eliminada. Tus plazos locales se conservan.';

  @override
  String get settingsDeleteAccountError =>
      'Inicia sesión de nuevo y vuelve a intentarlo.';

  @override
  String get settingsDeleteDataDialogTitle => '¿Eliminar todos los datos?';

  @override
  String get settingsDeleteDataDialogBody =>
      'Todos los plazos y ajustes guardados se eliminarán de forma permanente.';

  @override
  String get settingsDeleteDataSnackbar => 'Se han eliminado todos los plazos.';

  @override
  String get settingsVersion => 'FristFix v1.0.0';

  @override
  String get legalOverviewTitle => 'Legal';

  @override
  String get legalOverviewIntro =>
      'Aquí encontrarás toda la información legal sobre FristFix.';

  @override
  String get legalOverviewDisclaimer =>
      'FristFix es una ayuda organizativa de recordatorio y planificación. La responsabilidad de la exactitud, revisión y cumplimiento de los plazos recae en el usuario.';

  @override
  String get legalOverviewImprint => 'Aviso legal';

  @override
  String get legalOverviewImprintSubtitle => 'Identificación del proveedor';

  @override
  String get legalOverviewPrivacy => 'Privacidad';

  @override
  String get legalOverviewPrivacySubtitle => 'Cómo trata FristFix tus datos';

  @override
  String get legalOverviewTerms => 'Términos';

  @override
  String get legalOverviewTermsSubtitle => 'Condiciones de uso';

  @override
  String get legalOverviewLicenses => 'Licencias';

  @override
  String get legalOverviewLicensesSubtitle => 'Licencias de código abierto';

  @override
  String get imprintTitle => 'Aviso legal';

  @override
  String get imprintHeadline => 'Aviso legal';

  @override
  String get imprintSection1Title => 'Datos según el § 5 DDG';

  @override
  String get imprintAddressBody =>
      'Philipp Schaefer\nCortijo las padillas 2\n29749 Almayate\nEspaña';

  @override
  String get imprintEmailCopied => 'Dirección de correo electrónico copiada.';

  @override
  String get imprintSection2Title => 'Responsable del contenido';

  @override
  String get imprintSection3Title => 'Nota sobre la app';

  @override
  String get imprintSection3Body =>
      'FristFix no es un portal de comparación, no intermedia contratos y no ofrece asesoría legal, fiscal o contractual.\n\nFristFix es una ayuda organizativa de recordatorio y planificación. La responsabilidad de la exactitud, revisión y cumplimiento de los plazos recae en el usuario.';

  @override
  String get privacyTitle => 'Política de privacidad';

  @override
  String get privacyHeadline => 'Política de privacidad\nde FristFix';

  @override
  String get privacyLastUpdated => 'Actualizado el: 30/04/2026';

  @override
  String get privacyIntro =>
      'Nos alegra tu interés en FristFix. La protección de tus datos es importante para nosotros. FristFix es una app con la que puedes guardar manualmente plazos importantes, como plazos de cancelación, documentos de identidad, ITV, seguros, citas de impuestos, documentos de vivienda, colegio/guardería y otros trámites, y recibir avisos a tiempo.\n\nFristFix es completamente gratuita, no es un portal de comparación, no intermedia contratos, no muestra anuncios y no gana nada con cambios de proveedor o cancelaciones.';

  @override
  String get privacyS1Title => '1. Responsable del tratamiento';

  @override
  String get privacyS1Body =>
      'El responsable del tratamiento de datos es:\n\nPhilipp Schaefer\nCortijo las padillas 2\n29749 Almayate\nEspaña\nEmail: appfactorymalaga@gmail.com\n\nEmail para consultas sobre privacidad: appfactorymalaga@gmail.com';

  @override
  String get privacyS2Title => '2. Principios básicos de FristFix';

  @override
  String get privacyS2Body =>
      'FristFix puede usarse básicamente de forma local.\n\nEsto significa:\n\n• Puedes usar FristFix sin una cuenta.\n• Tus plazos se guardan primero solo en tu dispositivo.\n• Sin una cuenta no hay sincronización automática en la nube.\n• Una cuenta solo es necesaria si quieres usar funciones como copia de seguridad, restauración o sincronización posterior.\n• No vendemos datos personales.\n• No mostramos anuncios.\n• No intermediamos contratos.\n• No recibimos comisiones de proveedores.';

  @override
  String get privacyS3Title => '3. ¿Qué datos procesa FristFix?';

  @override
  String get privacyS31Title => '3.1 Datos de plazos almacenados localmente';

  @override
  String get privacyS31Body =>
      'Si usas FristFix sin una cuenta, los plazos que introduces se guardan localmente en tu dispositivo.\n\nEsto puede incluir:\n\n• Título del plazo, p. ej. «Contrato de móvil»\n• Proveedor, si lo introduces\n• Categoría, p. ej. seguro, coche e ITV, DNI y pasaporte\n• Tipo de plazo, p. ej. plazo de cancelación, fecha de caducidad, cita importante\n• Fecha relevante\n• Momentos de recordatorio\n• Notas opcionales\n• Estado, p. ej. activo, hecho o archivado\n• Fecha de creación y modificación\n\nSin una cuenta, estos datos generalmente no se nos transmiten.\n\nNota: si pierdes tu dispositivo, borras la app o restableces tu dispositivo, los datos guardados localmente pueden perderse si no has activado una copia de seguridad.';

  @override
  String get privacyS32Title => '3.2 Datos de cuenta en el registro opcional';

  @override
  String get privacyS32Body =>
      'Si creas una cuenta, por ejemplo para proteger tus plazos o restaurarlos más adelante en un nuevo dispositivo, se pueden procesar los siguientes datos:\n\n• Dirección de correo electrónico\n• ID de usuario\n• Proveedor de inicio de sesión, p. ej. Apple, Google o email\n• Momento de creación de la cuenta\n• Datos técnicos de autenticación\n\nEl inicio de sesión se realiza a través de Firebase Authentication de Google.';

  @override
  String get privacyS33Title =>
      '3.3 Copia de seguridad y sincronización en la nube';

  @override
  String get privacyS33Body =>
      'Si activas la copia de seguridad o la sincronización, tus datos de plazos se guardan en la nube para que puedas restaurarlos o usarlos más adelante en varios dispositivos.\n\nEsto puede incluir los datos de plazos mencionados en el punto 3.1.\n\nLa copia de seguridad en la nube es opcional. Sin ella activada, tus plazos permanecen localmente en tu dispositivo.';

  @override
  String get privacyS34Title => '3.4 Datos técnicos';

  @override
  String get privacyS34Body =>
      'Al operar la app se pueden procesar datos técnicos, como:\n\n• Información del dispositivo\n• Versión del sistema operativo\n• Versión de la app\n• Datos técnicos de errores\n• Marcas de tiempo de eventos técnicos\n• Configuración de idioma y región\n\nEstos datos sirven para la provisión técnica, la resolución de errores, la seguridad y la estabilidad de la app.';

  @override
  String get privacyS4Title => '4. Finalidades del tratamiento';

  @override
  String get privacyS4Body =>
      'Tratamos datos con las siguientes finalidades:\n\n• Ofrecer las funciones de la app\n• Guardar y mostrar tus plazos\n• Recordarte los plazos guardados\n• Gestionar los plazos completados o archivados\n• Creación opcional de cuenta\n• Copia de seguridad y restauración opcionales\n• Seguridad técnica y estabilidad de la app\n• Resolución de errores y soporte';

  @override
  String get privacyS5Title => '5. Bases legales del tratamiento';

  @override
  String get privacyS5Body =>
      'El tratamiento de datos personales se realiza en virtud del Reglamento General de Protección de Datos (RGPD).\n\nSegún la función, pueden aplicarse en particular las siguientes bases legales:';

  @override
  String get privacyS51Title => '5.1 Ejecución de un contrato, art. 6.1.b RGPD';

  @override
  String get privacyS51Body =>
      'En la medida en que el tratamiento sea necesario para ofrecerte las funciones de la app, se realiza para cumplir la relación de uso.\n\nEsto afecta en particular a:\n\n• Guardar y mostrar tus plazos\n• Funciones de recordatorio\n• Funciones de cuenta y copia de seguridad';

  @override
  String get privacyS52Title => '5.2 Consentimiento, art. 6.1.a RGPD';

  @override
  String get privacyS52Body =>
      'Si un tratamiento se basa únicamente en tu consentimiento, por ejemplo para permisos opcionales o ciertas notificaciones, tratamos los datos en base a tu consentimiento.\n\nPuedes revocar el consentimiento en cualquier momento con efecto para el futuro.';

  @override
  String get privacyS53Title => '5.3 Intereses legítimos, art. 6.1.f RGPD';

  @override
  String get privacyS53Body =>
      'Determinados tratamientos técnicos se realizan en base a intereses legítimos.\n\nNuestros intereses legítimos son en particular:\n\n• Funcionamiento seguro de la app\n• Prevención de usos indebidos\n• Resolución de errores\n• Mejora de la estabilidad';

  @override
  String get privacyS54Title => '5.4 Obligaciones legales, art. 6.1.c RGPD';

  @override
  String get privacyS54Body =>
      'En la medida en que estemos legalmente obligados a guardar o divulgar ciertos datos, el tratamiento se realiza en base a obligaciones legales.';

  @override
  String get privacyS6Title => '6. Permisos de la app';

  @override
  String get privacyS61Title => '6.1 Notificaciones';

  @override
  String get privacyS61Body =>
      'FristFix puede pedirte permiso para enviar notificaciones, para que puedas recibir avisos a tiempo sobre los plazos guardados.\n\nPuedes desactivar las notificaciones en cualquier momento en la configuración del sistema de tu dispositivo.';

  @override
  String get privacyS62Title =>
      '6.2 Sin obligación de cámara o escaneo en el MVP';

  @override
  String get privacyS62Body =>
      'FristFix es, en su MVP actual, de introducción manual. Esto significa:\n\n• Introduces los plazos manualmente.\n• No hay reconocimiento automático de documentos.\n• No se requiere ninguna función de escaneo u OCR.\n• No se leen automáticamente documentos de identidad, contratos ni otros documentos.\n\nSi en el futuro se introducen estas funciones, esta política de privacidad se actualizará en consecuencia.';

  @override
  String get privacyS7Title => '7. Almacenamiento local';

  @override
  String get privacyS7Body =>
      'Si usas FristFix sin una cuenta, tus plazos se guardan localmente en tu dispositivo.\n\nEstos datos no se nos transmiten automáticamente.\n\nPuedes eliminar los datos locales en la app borrando plazos individuales o eliminando los datos de la app o la app misma de tu dispositivo.';

  @override
  String get privacyS8Title => '8. Firebase';

  @override
  String get privacyS8Body =>
      'Usamos servicios de Firebase de Google Ireland Limited o Google LLC para ofrecer funciones opcionales como el inicio de sesión, la autenticación, la copia de seguridad en la nube y la infraestructura técnica de la app.\n\nSegún la implementación, se pueden usar en particular los siguientes servicios de Firebase:\n\n• Firebase Authentication\n• Cloud Firestore\n• Firebase Cloud Messaging, si más adelante se usan funciones push a través de Firebase\n• Firebase Crashlytics, si se activa el análisis técnico de errores\n\nFirebase procesa datos en el marco del respectivo servicio. Google ofrece condiciones de tratamiento de datos y seguridad para Firebase.\n\nSi no creas una cuenta ni activas la copia de seguridad, tus datos de plazos generalmente no se transmiten a Firebase para copia de seguridad en la nube.';

  @override
  String get privacyS9Title => '9. Apple App Store y Google Play';

  @override
  String get privacyS9Body =>
      'Si instalas FristFix a través de la Apple App Store o Google Play, Apple o Google procesan datos personales bajo su propia responsabilidad.\n\nPara este tratamiento se aplican las condiciones de privacidad de Apple o Google.';

  @override
  String get privacyS10Title =>
      '10. Sin publicidad, sin seguimiento con fines publicitarios';

  @override
  String get privacyS10Body =>
      'FristFix no muestra anuncios.\n\nFristFix no vende datos personales.\n\nFristFix no intermedia contratos ni recibe comisiones de proveedores.\n\nNo usamos tus datos de plazos para venderte cambios de proveedor, seguros, contratos u otras ofertas comerciales.';

  @override
  String get privacyS11Title => '11. Sin decisiones automatizadas';

  @override
  String get privacyS11Body =>
      'FristFix no toma decisiones automatizadas con efectos jurídicos o impacto significativo similar en el sentido del art. 22 RGPD.\n\nLa app solo te recuerda datos que tú mismo has introducido.';

  @override
  String get privacyS12Title => '12. Destinatarios de datos personales';

  @override
  String get privacyS12Body =>
      'Los datos personales pueden, en caso necesario, transmitirse a las siguientes categorías de destinatarios:\n\n• Proveedores de servicios técnicos\n• Proveedores de hosting y nube\n• Proveedores de autenticación\n• Operadores de tiendas de aplicaciones\n• Proveedores de soporte y mantenimiento\n• Autoridades, si así lo exige la ley\n\nNo se realiza ninguna transmisión con fines publicitarios.';

  @override
  String get privacyS13Title => '13. Transferencias a terceros países';

  @override
  String get privacyS13Body =>
      'Al usar Firebase, servicios de Google, Apple o Google Play, los datos personales pueden tratarse fuera de la Unión Europea o del Espacio Económico Europeo.\n\nSi los datos se transfieren a terceros países, esto solo ocurre cumpliendo los requisitos legales, en particular mediante garantías adecuadas como cláusulas contractuales tipo, decisiones de adecuación o mecanismos de protección comparables.';

  @override
  String get privacyS14Title => '14. Plazo de conservación';

  @override
  String get privacyS14Body =>
      'Guardamos los datos personales solo durante el tiempo necesario para las respectivas finalidades.\n\nLos plazos guardados localmente permanecen en tu dispositivo hasta que los elimines, los archives, borres los datos de la app o elimines la app.\n\nLos datos de la copia de seguridad en la nube permanecen guardados mientras exista tu cuenta o hasta que elimines los datos.';

  @override
  String get privacyS15Title => '15. Tus derechos';

  @override
  String get privacyS15Body =>
      'Conforme al RGPD, tienes en particular los siguientes derechos:\n\n• Derecho de acceso\n• Derecho de rectificación\n• Derecho de supresión\n• Derecho a la limitación del tratamiento\n• Derecho a la portabilidad de los datos\n• Derecho de oposición a determinados tratamientos\n• Derecho a revocar el consentimiento otorgado\n• Derecho a presentar una reclamación ante una autoridad de control de protección de datos';

  @override
  String get privacyS16Title => '16. Revocación del consentimiento';

  @override
  String get privacyS16Body =>
      'Si un tratamiento se basa en tu consentimiento, puedes revocarlo en cualquier momento con efecto para el futuro.\n\nEjemplo: puedes desactivar las notificaciones push en cualquier momento en la configuración del sistema de tu dispositivo.';

  @override
  String get privacyS17Title => '17. Eliminación de tus datos';

  @override
  String get privacyS17Body =>
      'Puedes eliminar los plazos guardados en la app.\n\nSi usas una cuenta, puedes solicitar la eliminación de tus datos personales o de tu cuenta a través de la siguiente dirección de correo electrónico:\n\nappfactorymalaga@gmail.com\n\nOpcional en la app: si se implementa una función de eliminación de cuenta, también puedes eliminar tu cuenta directamente en los ajustes.';

  @override
  String get privacyS18Title => '18. Seguridad de los datos';

  @override
  String get privacyS18Body =>
      'Tomamos medidas técnicas y organizativas para proteger los datos personales frente a pérdida, uso indebido, acceso no autorizado y divulgación no autorizada.\n\nSegún la implementación, estas incluyen en particular:\n\n• Almacenamiento local en el dispositivo\n• Restricciones de acceso\n• Transmisión cifrada, cuando se usan servicios en la nube\n• Acceso limitado a los datos necesarios\n• Métodos de autenticación seguros\n• Actualizaciones técnicas periódicas';

  @override
  String get privacyS19Title => '19. Niños y menores';

  @override
  String get privacyS19Body =>
      'FristFix no está dirigida específicamente a niños menores de 16 años.\n\nSi tienes menos de 16 años, debes usar FristFix únicamente con el consentimiento de tus padres o tutores legales.';

  @override
  String get privacyS20Title => '20. Cambios en esta política de privacidad';

  @override
  String get privacyS20Body =>
      'Podemos adaptar esta política de privacidad si cambian las funciones de la app, los servicios utilizados o los requisitos legales.\n\nLa versión actual está disponible en la app en «Privacidad».';

  @override
  String get privacyS21Title => '21. Contacto';

  @override
  String get privacyS21Body =>
      'Si tienes preguntas sobre privacidad, puedes contactarnos:\n\nPhilipp Schaefer\nCortijo las padillas 2\n29749 Almayate\nEspaña\nEmail: appfactorymalaga@gmail.com';

  @override
  String get termsTitle => 'Términos de uso';

  @override
  String get termsHeadline => 'Términos y condiciones\nde FristFix';

  @override
  String get termsLastUpdated => 'Actualizado el: 30/04/2026';

  @override
  String get termsS1Title => '1. Proveedor';

  @override
  String get termsS1Body =>
      'Estos términos y condiciones se aplican al uso de la app «FristFix».\n\nEl proveedor de la app es:\n\nPhilipp Schaefer\nCortijo las padillas 2\n29749 Almayate\nEspaña\nEmail: appfactorymalaga@gmail.com\n\nEn adelante, «nosotros» o «el proveedor».';

  @override
  String get termsS2Title => '2. Objeto de la app';

  @override
  String get termsS2Body =>
      'FristFix es una app para gestionar manualmente y recibir recordatorios de plazos, citas y otros datos importantes.\n\nLos usuarios pueden guardar en la app, por ejemplo, los siguientes plazos:\n\n• Plazos de cancelación\n• Plazos contractuales\n• Fechas de caducidad de documentos de identidad o pasaportes\n• Citas de ITV\n• Plazos de seguros\n• Citas de impuestos\n• Plazos escolares, de guardería o administrativos\n• Otros recordatorios personales\n\nFristFix no es un portal de comparación, no intermedia contratos, no ofrece asesoría legal y no sustituye la revisión independiente de documentos contractuales, plazos legales o requisitos administrativos.';

  @override
  String get termsS3Title => '3. Uso sin cuenta';

  @override
  String get termsS3Body =>
      'FristFix puede usarse básicamente sin una cuenta.\n\nEn ese caso, los plazos introducidos se guardan localmente en el dispositivo del usuario.\n\nSin una cuenta no hay sincronización automática en la nube ni copia de seguridad automática. Si se pierde el dispositivo, se elimina la app o se restablece el dispositivo, los datos guardados localmente pueden perderse.';

  @override
  String get termsS4Title => '4. Cuenta y copia de seguridad opcionales';

  @override
  String get termsS4Body =>
      'Los usuarios pueden crear opcionalmente una cuenta para usar funciones como copia de seguridad, restauración o sincronización posterior.\n\nNo se requiere una cuenta para el uso básico de la app, pero puede ser necesaria para determinadas funciones adicionales.\n\nLos detalles sobre el tratamiento de datos se encuentran en la política de privacidad.';

  @override
  String get termsS5Title => '5. Uso gratuito';

  @override
  String get termsS5Body =>
      'FristFix se puede usar de forma completamente gratuita. No hay funciones adicionales de pago, suscripción ni compras dentro de la app.\n\nTodas las funciones de la app, en particular el número de plazos que se pueden guardar, los recordatorios, las repeticiones y la vista de calendario, están disponibles para todos los usuarios sin restricciones.';

  @override
  String get termsS6Title => '6. Responsabilidad del usuario';

  @override
  String get termsS6Body =>
      'El usuario es el único responsable de que los datos que introduce sean correctos, completos y actuales.\n\nEsto afecta en particular a:\n\n• Datos de plazos\n• Plazos de cancelación\n• Duraciones de contratos\n• Momentos de recordatorio\n• Datos del proveedor\n• Notas\n• Otra información relevante\n\nEl usuario también es el único responsable de comprobar los plazos importantes con los documentos originales, contratos, cartas oficiales o requisitos legales correspondientes.\n\nFristFix solo recuerda al usuario los datos que él mismo ha introducido o confirmado. La app no puede garantizar que un plazo sea legal, contractual o factualmente correcto.';

  @override
  String get termsS7Title => '7. Sin asesoría legal, fiscal o contractual';

  @override
  String get termsS7Body =>
      'FristFix no ofrece asesoría legal, fiscal, financiera ni contractual.\n\nLa app solo ayuda a los usuarios organizativamente a controlar los plazos que ellos mismos han introducido.\n\nEn particular, FristFix no sustituye:\n\n• La revisión de contratos\n• La revisión de plazos legales\n• El asesoramiento de abogados\n• El asesoramiento de asesores fiscales\n• El asesoramiento de asociaciones de consumidores\n• La revisión por parte de autoridades o partes contratantes';

  @override
  String get termsS8Title => '8. Recordatorios y notificaciones';

  @override
  String get termsS8Body =>
      'FristFix puede recordar a los usuarios los plazos guardados.\n\nSin embargo, las notificaciones pueden depender de diversos factores, en particular:\n\n• Configuración del dispositivo\n• Configuración del sistema operativo\n• Permisos push activados o desactivados\n• Modo de ahorro de energía\n• Conexión a internet\n• Permisos de la app\n• Fallos técnicos\n• Cambios en el sistema operativo\n• Eliminación o desactivación de la app\n\nNo garantizamos que cada recordatorio se muestre de forma correcta, puntual o siquiera se muestre.\n\nEl usuario sigue siendo el único responsable de comprobar y cumplir por sí mismo los plazos importantes.';

  @override
  String get termsS9Title => '9. Sin garantía sobre los plazos';

  @override
  String get termsS9Body =>
      'FristFix no garantiza que los plazos guardados sean correctos, completos, puntuales, legalmente exactos o económicamente razonables.\n\nEn particular, no garantizamos que:\n\n• Un plazo de cancelación se haya calculado correctamente\n• Una fecha de fin de contrato se haya registrado correctamente\n• Una cita administrativa se haya guardado correctamente\n• Se avise a un usuario a tiempo sobre un plazo\n• No se incumpla un plazo\n• El uso de la app evite costes, desventajas o daños\n\nFristFix es una ayuda organizativa de recordatorio y planificación. La responsabilidad del cumplimiento de los plazos recae en el usuario.';

  @override
  String get termsS10Title => '10. Responsabilidad por plazos incumplidos';

  @override
  String get termsS10Body =>
      'El usuario reconoce que FristFix solo ofrece una función de recordatorio de apoyo.\n\nEn la medida en que lo permita la ley, no somos responsables de daños, costes, desventajas, prórrogas de contratos, cancelaciones no realizadas a tiempo, citas perdidas, desventajas administrativas u otras consecuencias derivadas de que un plazo no se cumpla, se cumpla incorrectamente o se cumpla con retraso.\n\nEsto se aplica en particular cuando el incumplimiento del plazo se deba a:\n\n• Entradas incorrectas o incompletas del usuario\n• Datos no actualizados\n• Notificaciones desactivadas\n• Permisos de la app faltantes\n• Pérdida del dispositivo\n• Eliminación de la app\n• Fallos técnicos del dispositivo\n• Problemas del sistema operativo\n• Falta de conexión a internet\n• Fallos de la tienda de aplicaciones, Firebase u otros proveedores externos\n• Falta de comprobación de los documentos originales por parte del usuario\n\nLa obligación del usuario de comprobar por sí mismo los plazos importantes y de tomar sus propias medidas de precaución adecuadas no se ve afectada.';

  @override
  String get termsS11Title => '11. Límites legales de responsabilidad';

  @override
  String get termsS11Body =>
      'Nuestra responsabilidad no se excluye ni limita en caso de:\n\n• Dolo\n• Negligencia grave\n• Lesiones a la vida, el cuerpo o la salud\n• Responsabilidad legal obligatoria\n• Reclamaciones conforme a la ley de responsabilidad por productos\n• Incumplimiento de obligaciones contractuales esenciales, en la medida legalmente exigida\n\nEn caso de incumplimiento levemente negligente de obligaciones contractuales esenciales, la responsabilidad se limita, en la medida legalmente permitida, al daño previsible típico del contrato.\n\nLas obligaciones contractuales esenciales son aquellas cuyo cumplimiento hace posible la correcta ejecución del contrato y en cuyo cumplimiento el usuario puede confiar habitualmente.\n\nPor lo demás, la responsabilidad queda excluida en la medida legalmente permitida.';

  @override
  String get termsS12Title => '12. Disponibilidad de la app';

  @override
  String get termsS12Body =>
      'Nos esforzamos por un funcionamiento fiable de la app.\n\nSin embargo, no garantizamos un uso ininterrumpido, sin errores o disponible en todo momento.\n\nLa disponibilidad puede verse limitada en particular por:\n\n• Trabajos de mantenimiento\n• Fallos técnicos\n• Actualizaciones\n• Cambios en el sistema operativo\n• Requisitos de las tiendas de aplicaciones\n• Fallos en proveedores externos\n• Fuerza mayor';

  @override
  String get termsS13Title => '13. Proveedores externos';

  @override
  String get termsS13Body =>
      'Para determinadas funciones se pueden usar proveedores externos, en particular:\n\n• Apple App Store\n• Google Play\n• Firebase\n• Otros proveedores de servicios técnicos, en su caso\n\nPara los servicios y sistemas de estos proveedores externos se aplican además sus respectivas condiciones de uso y privacidad.\n\nEn la medida en que lo permita la ley, no somos responsables de fallos o interrupciones que estén dentro del ámbito de responsabilidad de proveedores externos.';

  @override
  String get termsS14Title => '14. Obligaciones del usuario';

  @override
  String get termsS14Body =>
      'El usuario se compromete a usar la app únicamente de forma lícita.\n\nEn particular, está prohibido:\n\n• El uso abusivo de la app\n• La manipulación de la app\n• El uso de accesos automatizados sin autorización\n• La introducción de contenidos ilícitos\n• La vulneración de derechos de terceros';

  @override
  String get termsS15Title => '15. Cambios en la app';

  @override
  String get termsS15Body =>
      'Podemos seguir desarrollando, mejorando, modificando o adaptando funciones individuales de la app, en la medida en que sea razonable para los usuarios.\n\nEsto puede ser necesario en particular para:\n\n• Mejorar la seguridad\n• Corregir errores\n• Adaptarse a sistemas operativos\n• Implementar requisitos legales\n• Introducir nuevas funciones\n• Eliminar funciones que ya no se admiten';

  @override
  String get termsS16Title => '16. Cambios en estos términos';

  @override
  String get termsS16Body =>
      'Podemos modificar estos términos cuando sea necesario por razones objetivas, en particular en caso de:\n\n• Cambios en las funciones de la app\n• Cambios en la situación legal\n• Cambios en los procesos técnicos\n• Adaptaciones a los requisitos de las tiendas de aplicaciones\n\nInformaremos a los usuarios de los cambios importantes de forma adecuada.';

  @override
  String get termsS17Title => '17. Privacidad';

  @override
  String get termsS17Body =>
      'La información sobre el tratamiento de datos personales se encuentra en nuestra política de privacidad.\n\nEstá disponible en la app en «Privacidad».';

  @override
  String get termsS18Title => '18. Ley aplicable';

  @override
  String get termsS18Body =>
      'Se aplica el derecho de la República Federal de Alemania, excluyendo la Convención de las Naciones Unidas sobre la Compraventa Internacional de Mercaderías.\n\nSi el usuario es consumidor y tiene su residencia habitual en otro Estado miembro de la Unión Europea, las disposiciones obligatorias de protección al consumidor de dicho Estado no se ven afectadas.';

  @override
  String get termsS19Title => '19. Resolución de disputas';

  @override
  String get termsS19Body =>
      'La Comisión Europea ofrece una plataforma de resolución de litigios en línea:\n\nhttps://ec.europa.eu/consumers/odr/\n\nNo estamos obligados ni dispuestos a participar en un procedimiento de resolución de disputas ante una junta de arbitraje de consumidores, salvo que la ley lo exija.';

  @override
  String get termsS20Title => '20. Disposiciones finales';

  @override
  String get termsS20Body =>
      'Si alguna disposición de estos términos resultara o llegara a ser inválida, la validez de las demás disposiciones no se verá afectada.\n\nEn lugar de la disposición inválida se aplicarán las disposiciones legales correspondientes.';

  @override
  String get termsS21Title => '21. Contacto';

  @override
  String get termsS21Body =>
      'Si tienes preguntas sobre estos términos, puedes contactarnos en:\n\nPhilipp Schaefer\nCortijo las padillas 2\n29749 Almayate\nEspaña\nEmail: appfactorymalaga@gmail.com';

  @override
  String get notificationChannelName => 'Recordatorios de plazos';

  @override
  String get notificationChannelDescription =>
      'Recordatorios de plazos importantes';

  @override
  String get notificationTestTitle => 'Prueba de FristFix';

  @override
  String get notificationTestBody => '¡Las notificaciones funcionan!';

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
    return '$typeLabel vence hoy. ($recurrenceLabel)';
  }

  @override
  String notificationDueToday(String typeLabel) {
    return '$typeLabel vence hoy.';
  }
}
