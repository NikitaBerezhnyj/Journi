// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String days_in_row(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'day streak',
      one: 'day streak',
    );
    return '$_temp0';
  }

  @override
  String get saving => 'Saving...';

  @override
  String get saved => 'Saved';

  @override
  String get freezeTitle => 'Streak freeze';

  @override
  String get freezeAvailable => 'Freezes left';

  @override
  String get freezeOutOf => 'out of 2';

  @override
  String get freezeRestoreNextLabel => 'Next freeze comes back in';

  @override
  String freezeDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '$count day',
    );
    return '$_temp0';
  }

  @override
  String get freezeExplanation =>
      'If you miss a day, a freeze keeps your streak going.';

  @override
  String freezeRestoreExplanation(num days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return 'Write $days $_temp0 in a row to earn a freeze back.';
  }

  @override
  String get freezeBreakWarning =>
      'If you run out of freezes and miss a day, your streak resets.';

  @override
  String get prompt_1 => 'How was your day?';

  @override
  String get prompt_2 => 'What brought a smile to your face?';

  @override
  String get prompt_3 => 'What was the toughest part?';

  @override
  String get prompt_4 => 'What\'s a small discovery you made?';

  @override
  String get prompt_5 => 'What are you grateful for today?';

  @override
  String get prompt_6 => 'What moment is worth holding onto?';

  @override
  String get prompt_7 => 'What did you do well today?';

  @override
  String get prompt_8 => 'What would you change about today?';

  @override
  String get prompt_9 => 'Describe your mood in a few words.';

  @override
  String get prompt_10 => 'What caught you off guard today?';

  @override
  String get prompt_11 => 'What are you proud of today?';

  @override
  String get prompt_12 => 'What drained your battery the most?';

  @override
  String get prompt_13 => 'What gave you a burst of energy?';

  @override
  String get prompt_14 => 'What tiny step forward did you take?';

  @override
  String get prompt_15 => 'What did you keep putting off?';

  @override
  String get prompt_16 => 'What part of today mattered most?';

  @override
  String get prompt_17 => 'Who was good to talk to today?';

  @override
  String get prompt_18 => 'What feeling ran your day?';

  @override
  String get prompt_19 => 'What made today feel special?';

  @override
  String get prompt_20 => 'What thought was on repeat?';

  @override
  String get prompt_21 => 'What nice thing did you do for yourself?';

  @override
  String get prompt_22 => 'What are you ready to let go of?';

  @override
  String get prompt_23 => 'What did today teach you?';

  @override
  String get prompt_24 => 'What brought you a moment of peace?';

  @override
  String get prompt_25 => 'What kept you going?';

  @override
  String get prompt_26 => 'What did you realize about yourself?';

  @override
  String get prompt_27 => 'What was the most pleasant minute?';

  @override
  String get prompt_28 => 'What will you look back on in a year?';

  @override
  String get prompt_29 => 'What caused you the most stress?';

  @override
  String get prompt_30 => 'What did you do despite feeling lazy?';

  @override
  String get dayWritten => 'entry written';

  @override
  String get dayFrozen => 'freeze used';

  @override
  String get dayEmpty => 'no entry';

  @override
  String get dayToday => 'today';

  @override
  String freezeIndicatorLabel(int count) {
    return 'Freezes left: $count out of 2';
  }

  @override
  String get loadDiaryError => 'Couldn\'t load your diary.';

  @override
  String get loadEntryError => 'Couldn\'t open this entry.';

  @override
  String get notSaved => 'Not saved';

  @override
  String get exitSaveError =>
      'Couldn\'t save your entry. Press back again to leave without saving.';

  @override
  String get writeToday => 'Write today';

  @override
  String get continueToday => 'Continue today\'s entry';

  @override
  String get statusStart => 'Write today to start a new streak';

  @override
  String get statusKeep => 'Write today to keep your streak going';

  @override
  String get statusDone => 'Done for today. See you tomorrow';

  @override
  String get remindersLabel => 'Reminders';

  @override
  String get reminderDaily => 'Daily reminder';

  @override
  String get reminderDailyHint =>
      'A nudge at this time if you haven\'t written yet';

  @override
  String get reminderTime => 'Time';

  @override
  String get notificationsBlocked =>
      'Notifications are off for Journi. Turn them on in your phone\'s settings.';

  @override
  String get yourDiaryLabel => 'Your diary';

  @override
  String get exportDiary => 'Export diary';

  @override
  String get exportDiaryHint => 'Back up, or save as Markdown or text';

  @override
  String get exportEmpty => 'There are no entries to export yet';

  @override
  String get exportFailed => 'Couldn\'t export your diary';

  @override
  String get exportFormatTitle => 'Export as';

  @override
  String get exportBackup => 'Journi backup (.json)';

  @override
  String get exportBackupHint =>
      'Every entry and frozen day, ready to import back';

  @override
  String get exportMarkdown => 'Markdown (.md)';

  @override
  String get exportMarkdownHint => 'For Obsidian and other notes apps';

  @override
  String get exportText => 'Plain text (.txt)';

  @override
  String get exportTextHint => 'Readable anywhere';

  @override
  String get importDiary => 'Import backup';

  @override
  String get importDiaryHint => 'Add entries from a Journi backup file';

  @override
  String importDone(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Added writing to $count days',
      one: 'Added writing to $count day',
      zero: 'This backup has nothing new',
    );
    return '$_temp0';
  }

  @override
  String get importInvalid =>
      'That file isn\'t a Journi backup. Pick a .json file exported from Journi.';

  @override
  String get importFailed => 'Couldn\'t import the file';

  @override
  String get importConfirmAction => 'Import';

  @override
  String get importConfirmTitle => 'Import a backup?';

  @override
  String get importConfirmContent =>
      'Entries from the file are added to your diary. Nothing is deleted: if a day already has writing, the file’s text goes after it.';

  @override
  String get privacyLabel => 'Privacy';

  @override
  String get appLock => 'App lock';

  @override
  String get appLockHint => 'Ask for a PIN when you open Journi';

  @override
  String get changePin => 'Change PIN';

  @override
  String get unlockWithFingerprint => 'Unlock with fingerprint';

  @override
  String get lockEnterPin => 'Enter your PIN';

  @override
  String get lockWrongPin => 'Wrong PIN. Try again.';

  @override
  String get lockCreatePin => 'Create a 4-digit PIN';

  @override
  String get lockRepeatPin => 'Enter it once more';

  @override
  String get lockPinMismatch => 'The PINs didn\'t match. Start again.';

  @override
  String get lockForgetWarning =>
      'A forgotten PIN can\'t be reset, so pick one you\'ll remember.';

  @override
  String get lockBiometricReason => 'Unlock Journi';

  @override
  String get useFingerprint => 'Use fingerprint';

  @override
  String get searchTooltip => 'Search entries';

  @override
  String get searchHint => 'Search your entries';

  @override
  String get searchStart => 'Type a word to find the days you wrote about it.';

  @override
  String get searchNothingYet =>
      'Nothing to search yet. Write your first entry and it will show up here.';

  @override
  String searchNoResults(String query) {
    return 'No entries mention “$query”.';
  }

  @override
  String get reminderOfferTitle => 'Want a nudge tomorrow?';

  @override
  String get reminderOfferBody =>
      'Journi reminds you only on days you haven\'t written yet.';

  @override
  String get reminderOfferAccept => 'Remind me';

  @override
  String reminderOfferSet(String time) {
    return 'Reminder set for $time.';
  }

  @override
  String get offerDecline => 'Not now';

  @override
  String get offerInSettings => 'You\'ll find this in Settings anytime.';

  @override
  String get lockOfferTitle => 'Keep it private';

  @override
  String get lockOfferBody => 'Add a PIN so only you can open your diary.';

  @override
  String get lockOfferAccept => 'Set a PIN';

  @override
  String get lockOfferDone => 'Journi will ask for your PIN when you open it.';

  @override
  String get fingerprintOfferTitle => 'Use your fingerprint too?';

  @override
  String get fingerprintOfferBody =>
      'Open Journi with a touch instead of typing the PIN.';

  @override
  String get backupOfferTitle => 'Keep a copy';

  @override
  String get backupOfferBody =>
      'Journi has no account or sync, so keep a backup you can import again.';

  @override
  String get backupOfferAccept => 'Save a copy';

  @override
  String get reminderChannelName => 'Reminders from Journi';

  @override
  String get reminderChannelDescription =>
      'Daily reminders to write down your thoughts in Journi';

  @override
  String get reminder24hTitle => 'What happened today?';

  @override
  String get reminder24hBody =>
      'Write down a thought before it slips your mind';

  @override
  String get reminderEveningTitle => 'Day is almost over';

  @override
  String get reminderEveningBody => 'Take a moment to leave a note';

  @override
  String get reminderFreezeWarningTitle => 'Protect your streak';

  @override
  String get reminderFreezeWarningBody =>
      'Write something today before your freeze runs out';

  @override
  String get reminderStreakLostTitle => 'Time to start fresh';

  @override
  String get reminderStreakLostBody =>
      'Your streak reset, but today is the perfect day for a new one';

  @override
  String get restoreOfferTitle => 'Have a backup?';

  @override
  String get restoreOfferBody =>
      'Add the entries from a Journi backup file and carry on.';

  @override
  String get restoreOfferAccept => 'Choose file';
}
