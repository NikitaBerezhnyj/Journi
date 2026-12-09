// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String days_in_row(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días seguidos',
      one: 'día seguido',
    );
    return '$_temp0';
  }

  @override
  String get saving => 'Guardando...';

  @override
  String get saved => 'Guardado';

  @override
  String get freezeTitle => 'Congelación de racha';

  @override
  String get freezeAvailable => 'Congelaciones restantes';

  @override
  String get freezeOutOf => 'de 2';

  @override
  String get freezeRestoreNextLabel => 'La siguiente vuelve en';

  @override
  String freezeDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '$count día',
    );
    return '$_temp0';
  }

  @override
  String get freezeExplanation =>
      'Si te saltas un día, una congelación salva tu racha.';

  @override
  String freezeRestoreExplanation(num days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return 'Escribe $days $_temp0 seguidos para recuperar una congelación.';
  }

  @override
  String get freezeBreakWarning =>
      'Si te quedas sin congelaciones y fallas un día, tu racha vuelve a cero.';

  @override
  String get prompt_1 => '¿Cómo te fue hoy?';

  @override
  String get prompt_2 => '¿Qué te sacó una sonrisa?';

  @override
  String get prompt_3 => '¿Qué fue lo más duro de hoy?';

  @override
  String get prompt_4 => '¿Qué pequeño descubrimiento hiciste?';

  @override
  String get prompt_5 => '¿Qué agradeces hoy?';

  @override
  String get prompt_6 => '¿Qué momento vale la pena recordar?';

  @override
  String get prompt_7 => '¿En qué lo has clavado hoy?';

  @override
  String get prompt_8 => '¿Qué cambiarías de este día?';

  @override
  String get prompt_9 => 'Describe tu humor en pocas palabras.';

  @override
  String get prompt_10 => '¿Qué te pilló por sorpresa hoy?';

  @override
  String get prompt_11 => '¿Qué te enorgullece de hoy?';

  @override
  String get prompt_12 => '¿Qué te agotó la batería hoy?';

  @override
  String get prompt_13 => '¿Qué te dio un subidón de energía?';

  @override
  String get prompt_14 => '¿Qué pasito hacia adelante diste hoy?';

  @override
  String get prompt_15 => '¿Qué estuviste posponiendo hoy?';

  @override
  String get prompt_16 => '¿Qué fue lo que más importó hoy?';

  @override
  String get prompt_17 => '¿Con quién fue agradable hablar?';

  @override
  String get prompt_18 => '¿Qué emoción te acompañó más?';

  @override
  String get prompt_19 => '¿Qué hizo especial a este día?';

  @override
  String get prompt_20 => '¿Qué pensamiento te rondó la cabeza?';

  @override
  String get prompt_21 => '¿Qué detalle bonito hiciste por ti?';

  @override
  String get prompt_22 => '¿Qué es hora de dejar ir?';

  @override
  String get prompt_23 => '¿Qué te enseñó el día de hoy?';

  @override
  String get prompt_24 => '¿Qué te ha dado un momento de paz?';

  @override
  String get prompt_25 => '¿Qué te ayudó a seguir?';

  @override
  String get prompt_26 => '¿Qué has descubierto sobre ti hoy?';

  @override
  String get prompt_27 => '¿Cuál fue el minuto más agradable?';

  @override
  String get prompt_28 => '¿Qué recordarás de hoy en un año?';

  @override
  String get prompt_29 => '¿Qué te causó más estrés hoy?';

  @override
  String get prompt_30 => '¿Qué lograste hacer a pesar de la pereza?';

  @override
  String get dayWritten => 'entrada escrita';

  @override
  String get dayFrozen => 'congelación usada';

  @override
  String get dayEmpty => 'sin entrada';

  @override
  String get dayToday => 'hoy';

  @override
  String freezeIndicatorLabel(int count) {
    return 'Congelaciones restantes: $count de 2';
  }

  @override
  String get loadDiaryError => 'No se pudo cargar tu diario.';

  @override
  String get loadEntryError => 'No se pudo abrir esta entrada.';

  @override
  String get notSaved => 'No guardado';

  @override
  String get exitSaveError =>
      'No se pudo guardar tu entrada. Pulsa atrás otra vez para salir sin guardar.';

  @override
  String get writeToday => 'Escribir hoy';

  @override
  String get continueToday => 'Seguir con la entrada de hoy';

  @override
  String get statusStart => 'Escribe hoy para empezar una nueva racha';

  @override
  String get statusKeep => 'Escribe hoy para mantener tu racha';

  @override
  String get statusDone => 'Listo por hoy. Hasta mañana';

  @override
  String get remindersLabel => 'Recordatorios';

  @override
  String get reminderDaily => 'Recordatorio diario';

  @override
  String get reminderDailyHint => 'Un aviso a esta hora si aún no has escrito';

  @override
  String get reminderTime => 'Hora';

  @override
  String get notificationsBlocked =>
      'Las notificaciones de Journi están desactivadas. Actívalas en los ajustes del teléfono.';

  @override
  String get yourDiaryLabel => 'Tu diario';

  @override
  String get exportDiary => 'Exportar diario';

  @override
  String get exportDiaryHint => 'Copia de seguridad, Markdown o texto';

  @override
  String get exportEmpty => 'Todavía no hay entradas para exportar';

  @override
  String get exportFailed => 'No se pudo exportar tu diario';

  @override
  String get exportFormatTitle => 'Exportar como';

  @override
  String get exportBackup => 'Copia de Journi (.json)';

  @override
  String get exportBackupHint =>
      'Todas las entradas y días congelados, para volver a importar';

  @override
  String get exportMarkdown => 'Markdown (.md)';

  @override
  String get exportMarkdownHint => 'Para Obsidian y otras apps de notas';

  @override
  String get exportText => 'Texto plano (.txt)';

  @override
  String get exportTextHint => 'Se lee en cualquier sitio';

  @override
  String get importDiary => 'Importar copia';

  @override
  String get importDiaryHint => 'Añadir entradas desde una copia de Journi';

  @override
  String importDone(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se añadió texto a $count días',
      one: 'Se añadió texto a $count día',
      zero: 'Esta copia no tiene nada nuevo',
    );
    return '$_temp0';
  }

  @override
  String get importInvalid =>
      'Ese archivo no es una copia de Journi. Elige un archivo .json exportado desde Journi.';

  @override
  String get importFailed => 'No se pudo importar el archivo';

  @override
  String get importConfirmAction => 'Importar';

  @override
  String get importConfirmTitle => '¿Importar una copia?';

  @override
  String get importConfirmContent =>
      'Las entradas del archivo se añaden a tu diario. No se borra nada: si un día ya tiene texto, el del archivo va después.';

  @override
  String get privacyLabel => 'Privacidad';

  @override
  String get appLock => 'Bloqueo de la app';

  @override
  String get appLockHint => 'Pedir un PIN al abrir Journi';

  @override
  String get changePin => 'Cambiar PIN';

  @override
  String get unlockWithFingerprint => 'Desbloquear con huella';

  @override
  String get lockEnterPin => 'Introduce tu PIN';

  @override
  String get lockWrongPin => 'PIN incorrecto. Inténtalo de nuevo.';

  @override
  String get lockCreatePin => 'Crea un PIN de 4 dígitos';

  @override
  String get lockRepeatPin => 'Introdúcelo otra vez';

  @override
  String get lockPinMismatch => 'Los PIN no coinciden. Empieza de nuevo.';

  @override
  String get lockForgetWarning =>
      'Un PIN olvidado no se puede restablecer, así que elige uno que recuerdes.';

  @override
  String get lockBiometricReason => 'Desbloquea Journi';

  @override
  String get useFingerprint => 'Usar huella';

  @override
  String get searchTooltip => 'Buscar entradas';

  @override
  String get searchHint => 'Busca en tus entradas';

  @override
  String get searchStart =>
      'Escribe una palabra para encontrar los días en que hablaste de ello.';

  @override
  String get searchNothingYet =>
      'Aún no hay nada que buscar. Escribe tu primera entrada y aparecerá aquí.';

  @override
  String searchNoResults(String query) {
    return 'Ninguna entrada menciona «$query».';
  }

  @override
  String get reminderOfferTitle => '¿Te avisamos mañana?';

  @override
  String get reminderOfferBody =>
      'Journi solo te avisa los días en que aún no has escrito.';

  @override
  String get reminderOfferAccept => 'Avisarme';

  @override
  String reminderOfferSet(String time) {
    return 'Te avisaremos a las $time.';
  }

  @override
  String get offerDecline => 'Ahora no';

  @override
  String get offerInSettings =>
      'Lo encontrarás en Configuración cuando quieras.';

  @override
  String get lockOfferTitle => 'Mantenlo privado';

  @override
  String get lockOfferBody =>
      'Añade un PIN para que solo tú puedas abrir tu diario.';

  @override
  String get lockOfferAccept => 'Crear un PIN';

  @override
  String get lockOfferDone => 'Journi te pedirá el PIN al abrirlo.';

  @override
  String get fingerprintOfferTitle => '¿Usar también tu huella?';

  @override
  String get fingerprintOfferBody =>
      'Abre Journi con un toque, sin escribir el PIN.';

  @override
  String get backupOfferTitle => 'Guarda una copia';

  @override
  String get backupOfferBody =>
      'Journi no tiene cuenta ni sincronización, así que guarda una copia que puedas volver a importar.';

  @override
  String get backupOfferAccept => 'Guardar copia';

  @override
  String get reminderChannelName => 'Recordatorios de Journi';

  @override
  String get reminderChannelDescription =>
      'Recordatorios diarios para escribir tus pensamientos en Journi';

  @override
  String get reminder24hTitle => '¿Qué pasó hoy?';

  @override
  String get reminder24hBody =>
      'Anota un pensamiento antes de que se te olvide';

  @override
  String get reminderEveningTitle => 'El día ya termina';

  @override
  String get reminderEveningBody => 'Tómate un momento para dejar una nota';

  @override
  String get reminderFreezeWarningTitle => 'Protege tu racha';

  @override
  String get reminderFreezeWarningBody =>
      'Escribe algo hoy antes de que termine tu congelación';

  @override
  String get reminderStreakLostTitle => 'Hora de empezar de cero';

  @override
  String get reminderStreakLostBody =>
      'Tu racha se reinició, pero hoy es el día ideal para una nueva';

  @override
  String get restoreOfferTitle => '¿Tienes una copia?';

  @override
  String get restoreOfferBody =>
      'Añade las entradas de una copia de Journi y continúa donde lo dejaste.';

  @override
  String get restoreOfferAccept => 'Elegir archivo';
}
