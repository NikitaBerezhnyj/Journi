// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String days_in_row(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jours de série',
      one: 'jour de série',
    );
    return '$_temp0';
  }

  @override
  String get saving => 'Enregistrement...';

  @override
  String get saved => 'Enregistré';

  @override
  String get freezeTitle => 'Protection de série';

  @override
  String get freezeAvailable => 'Protections restantes';

  @override
  String get freezeOutOf => 'sur 2';

  @override
  String get freezeRestoreNextLabel => 'Prochaine protection dans';

  @override
  String freezeDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '$count jour',
    );
    return '$_temp0';
  }

  @override
  String get freezeExplanation =>
      'Si vous manquez une journée, une protection préserve votre série.';

  @override
  String freezeRestoreExplanation(num days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'jours',
      one: 'jour',
    );
    return 'Écrivez $days $_temp0 de suite pour récupérer une protection.';
  }

  @override
  String get freezeBreakWarning =>
      'Si vous n’avez plus de protections et que vous manquez une journée, votre série est réinitialisée.';

  @override
  String get prompt_1 => 'Comment s’est passée votre journée ?';

  @override
  String get prompt_2 => 'Qu’est-ce qui vous a fait sourire ?';

  @override
  String get prompt_3 => 'Quelle a été la partie la plus difficile ?';

  @override
  String get prompt_4 => 'Quelle petite découverte avez-vous faite ?';

  @override
  String get prompt_5 =>
      'Qu’est-ce qui vous inspire de la gratitude aujourd’hui ?';

  @override
  String get prompt_6 => 'Quel moment mérite d’être gardé en mémoire ?';

  @override
  String get prompt_7 => 'Qu’avez-vous bien fait aujourd’hui ?';

  @override
  String get prompt_8 => 'Qu’aimeriez-vous changer à votre journée ?';

  @override
  String get prompt_9 => 'Décrivez votre humeur en quelques mots.';

  @override
  String get prompt_10 => 'Quelle surprise la journée vous a-t-elle réservée ?';

  @override
  String get prompt_11 => 'De quoi pouvez-vous vous féliciter aujourd’hui ?';

  @override
  String get prompt_12 => 'Qu’est-ce qui vous a pris le plus d’énergie ?';

  @override
  String get prompt_13 => 'Qu’est-ce qui vous a redonné de l’énergie ?';

  @override
  String get prompt_14 => 'Quel petit pas en avant avez-vous fait ?';

  @override
  String get prompt_15 => 'Qu’avez-vous encore remis à plus tard ?';

  @override
  String get prompt_16 => 'Qu’est-ce qui a le plus compté aujourd’hui ?';

  @override
  String get prompt_17 => 'Avec qui avez-vous le plus aimé parler ?';

  @override
  String get prompt_18 => 'Quelle émotion a dominé votre journée ?';

  @override
  String get prompt_19 => 'Qu’est-ce qui a rendu cette journée spéciale ?';

  @override
  String get prompt_20 => 'Quelle pensée revenait sans cesse ?';

  @override
  String get prompt_21 => 'Quelle petite attention vous êtes-vous accordée ?';

  @override
  String get prompt_22 => 'De quoi est-il temps de vous détacher ?';

  @override
  String get prompt_23 => 'Qu’est-ce que cette journée vous a appris ?';

  @override
  String get prompt_24 => 'Qu’est-ce qui vous a apporté un moment de paix ?';

  @override
  String get prompt_25 => 'Qu’est-ce qui vous a donné la force de continuer ?';

  @override
  String get prompt_26 => 'Qu’avez-vous compris sur vous-même ?';

  @override
  String get prompt_27 => 'Quel a été le moment le plus agréable ?';

  @override
  String get prompt_28 => 'De quoi vous souviendrez-vous dans un an ?';

  @override
  String get prompt_29 => 'Qu’est-ce qui vous a causé le plus de stress ?';

  @override
  String get prompt_30 =>
      'Qu’avez-vous fait malgré votre manque de motivation ?';

  @override
  String get dayWritten => 'entrée écrite';

  @override
  String get dayFrozen => 'protection utilisée';

  @override
  String get dayEmpty => 'aucune entrée';

  @override
  String get dayToday => 'aujourd’hui';

  @override
  String freezeIndicatorLabel(int count) {
    return 'Protections restantes : $count sur 2';
  }

  @override
  String get loadDiaryError => 'Impossible de charger votre journal.';

  @override
  String get loadEntryError => 'Impossible d’ouvrir cette entrée.';

  @override
  String get notSaved => 'Non enregistré';

  @override
  String get exitSaveError =>
      'Impossible d’enregistrer votre entrée. Appuyez à nouveau sur retour pour quitter sans enregistrer.';

  @override
  String get writeToday => 'Écrire aujourd’hui';

  @override
  String get continueToday => 'Continuer l’entrée du jour';

  @override
  String get statusStart =>
      'Écrivez aujourd’hui pour lancer une nouvelle série';

  @override
  String get statusKeep => 'Écrivez aujourd’hui pour garder votre série';

  @override
  String get statusDone => 'C’est fait pour aujourd’hui. À demain';

  @override
  String get remindersLabel => 'Rappels';

  @override
  String get reminderDaily => 'Rappel quotidien';

  @override
  String get reminderDailyHint =>
      'Un rappel à cette heure si vous n’avez pas encore écrit';

  @override
  String get reminderTime => 'Heure';

  @override
  String get notificationsBlocked =>
      'Les notifications de Journi sont désactivées. Activez-les dans les réglages du téléphone.';

  @override
  String get yourDiaryLabel => 'Votre journal';

  @override
  String get exportDiary => 'Exporter le journal';

  @override
  String get exportDiaryHint => 'Sauvegarde, Markdown ou texte';

  @override
  String get exportEmpty => 'Aucune entrée à exporter pour l’instant';

  @override
  String get exportFailed => 'Impossible d’exporter votre journal';

  @override
  String get exportFormatTitle => 'Exporter en';

  @override
  String get exportBackup => 'Sauvegarde Journi (.json)';

  @override
  String get exportBackupHint =>
      'Toutes les entrées et jours protégés, à réimporter';

  @override
  String get exportMarkdown => 'Markdown (.md)';

  @override
  String get exportMarkdownHint =>
      'Pour Obsidian et les autres applis de notes';

  @override
  String get exportText => 'Texte brut (.txt)';

  @override
  String get exportTextHint => 'Lisible partout';

  @override
  String get importDiary => 'Importer une sauvegarde';

  @override
  String get importDiaryHint =>
      'Ajouter des entrées depuis une sauvegarde Journi';

  @override
  String importDone(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Texte ajouté à $count jours',
      one: 'Texte ajouté à $count jour',
      zero: 'Rien de nouveau dans cette sauvegarde',
    );
    return '$_temp0';
  }

  @override
  String get importInvalid =>
      'Ce fichier n’est pas une sauvegarde Journi. Choisissez un fichier .json exporté depuis Journi.';

  @override
  String get importFailed => 'Impossible d’importer le fichier';

  @override
  String get importConfirmAction => 'Importer';

  @override
  String get importConfirmTitle => 'Importer une sauvegarde ?';

  @override
  String get importConfirmContent =>
      'Les entrées du fichier sont ajoutées à votre journal. Rien n’est supprimé : si un jour contient déjà du texte, celui du fichier est ajouté à la suite.';

  @override
  String get privacyLabel => 'Confidentialité';

  @override
  String get appLock => 'Verrouillage de l’app';

  @override
  String get appLockHint => 'Demander un code PIN à l’ouverture de Journi';

  @override
  String get changePin => 'Modifier le code PIN';

  @override
  String get unlockWithFingerprint => 'Déverrouiller avec l’empreinte';

  @override
  String get lockEnterPin => 'Saisissez votre code PIN';

  @override
  String get lockWrongPin => 'Code PIN incorrect. Réessayez.';

  @override
  String get lockCreatePin => 'Créez un code PIN à 4 chiffres';

  @override
  String get lockRepeatPin => 'Saisissez-le une deuxième fois';

  @override
  String get lockPinMismatch => 'Les codes ne correspondent pas. Recommencez.';

  @override
  String get lockForgetWarning =>
      'Un code oublié ne peut pas être réinitialisé, choisissez-en un dont vous vous souviendrez.';

  @override
  String get lockBiometricReason => 'Déverrouillez Journi';

  @override
  String get useFingerprint => 'Utiliser l’empreinte';

  @override
  String get searchTooltip => 'Rechercher dans les entrées';

  @override
  String get searchHint => 'Rechercher dans vos entrées';

  @override
  String get searchStart =>
      'Tapez un mot pour retrouver les jours où vous en avez parlé.';

  @override
  String get searchNothingYet =>
      'Rien à chercher pour l’instant. Écrivez votre première entrée, elle apparaîtra ici.';

  @override
  String searchNoResults(String query) {
    return 'Aucune entrée ne mentionne « $query ».';
  }

  @override
  String get reminderOfferTitle => 'Un rappel demain ?';

  @override
  String get reminderOfferBody =>
      'Journi ne vous le rappelle que les jours où vous n’avez pas encore écrit.';

  @override
  String get reminderOfferAccept => 'Me le rappeler';

  @override
  String reminderOfferSet(String time) {
    return 'Rappel prévu à $time.';
  }

  @override
  String get offerDecline => 'Pas maintenant';

  @override
  String get offerInSettings => 'Vous le retrouverez dans les Paramètres.';

  @override
  String get lockOfferTitle => 'Gardez-le privé';

  @override
  String get lockOfferBody =>
      'Ajoutez un code PIN : personne d’autre ne pourra ouvrir votre journal.';

  @override
  String get lockOfferAccept => 'Créer un code PIN';

  @override
  String get lockOfferDone =>
      'Journi vous demandera le code PIN à l’ouverture.';

  @override
  String get fingerprintOfferTitle => 'Utiliser aussi l’empreinte ?';

  @override
  String get fingerprintOfferBody =>
      'Ouvrez Journi d’une simple touche, sans taper le code.';

  @override
  String get backupOfferTitle => 'Gardez une copie';

  @override
  String get backupOfferBody =>
      'Journi n’a ni compte ni synchronisation : gardez une sauvegarde que vous pourrez réimporter.';

  @override
  String get backupOfferAccept => 'Enregistrer une copie';

  @override
  String get reminderChannelName => 'Rappels de Journi';

  @override
  String get reminderChannelDescription =>
      'Rappels quotidiens pour écrire vos pensées dans Journi';

  @override
  String get reminder24hTitle => 'Que s’est-il passé aujourd’hui ?';

  @override
  String get reminder24hBody => 'Notez une pensée avant de l’oublier';

  @override
  String get reminderEveningTitle => 'La journée touche à sa fin';

  @override
  String get reminderEveningBody => 'Prenez un moment pour laisser une note';

  @override
  String get reminderFreezeWarningTitle => 'Protégez votre série';

  @override
  String get reminderFreezeWarningBody =>
      'Écrivez quelque chose aujourd’hui avant que votre protection ne soit utilisée';

  @override
  String get reminderStreakLostTitle => 'Il est temps de repartir à zéro';

  @override
  String get reminderStreakLostBody =>
      'Votre série a été réinitialisée, mais aujourd’hui est le jour idéal pour en commencer une nouvelle';

  @override
  String get restoreOfferTitle => 'Vous avez une sauvegarde ?';

  @override
  String get restoreOfferBody =>
      'Ajoutez les entrées d’une sauvegarde Journi et reprenez là où tout s’est arrêté.';

  @override
  String get restoreOfferAccept => 'Choisir un fichier';
}
