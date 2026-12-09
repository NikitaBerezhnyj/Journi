import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_uk.dart';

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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('uk'),
  ];

  /// No description provided for @days_in_row.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{day streak} other{day streak}}'**
  String days_in_row(num count);

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get saving;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @freezeTitle.
  ///
  /// In en, this message translates to:
  /// **'Streak freeze'**
  String get freezeTitle;

  /// No description provided for @freezeAvailable.
  ///
  /// In en, this message translates to:
  /// **'Freezes left'**
  String get freezeAvailable;

  /// No description provided for @freezeOutOf.
  ///
  /// In en, this message translates to:
  /// **'out of 2'**
  String get freezeOutOf;

  /// No description provided for @freezeRestoreNextLabel.
  ///
  /// In en, this message translates to:
  /// **'Next freeze comes back in'**
  String get freezeRestoreNextLabel;

  /// No description provided for @freezeDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} day} other{{count} days}}'**
  String freezeDays(num count);

  /// No description provided for @freezeExplanation.
  ///
  /// In en, this message translates to:
  /// **'If you miss a day, a freeze keeps your streak going.'**
  String get freezeExplanation;

  /// No description provided for @freezeRestoreExplanation.
  ///
  /// In en, this message translates to:
  /// **'Write {days} {days, plural, one{day} other{days}} in a row to earn a freeze back.'**
  String freezeRestoreExplanation(num days);

  /// No description provided for @freezeBreakWarning.
  ///
  /// In en, this message translates to:
  /// **'If you run out of freezes and miss a day, your streak resets.'**
  String get freezeBreakWarning;

  /// No description provided for @prompt_1.
  ///
  /// In en, this message translates to:
  /// **'How was your day?'**
  String get prompt_1;

  /// No description provided for @prompt_2.
  ///
  /// In en, this message translates to:
  /// **'What brought a smile to your face?'**
  String get prompt_2;

  /// No description provided for @prompt_3.
  ///
  /// In en, this message translates to:
  /// **'What was the toughest part?'**
  String get prompt_3;

  /// No description provided for @prompt_4.
  ///
  /// In en, this message translates to:
  /// **'What\'s a small discovery you made?'**
  String get prompt_4;

  /// No description provided for @prompt_5.
  ///
  /// In en, this message translates to:
  /// **'What are you grateful for today?'**
  String get prompt_5;

  /// No description provided for @prompt_6.
  ///
  /// In en, this message translates to:
  /// **'What moment is worth holding onto?'**
  String get prompt_6;

  /// No description provided for @prompt_7.
  ///
  /// In en, this message translates to:
  /// **'What did you do well today?'**
  String get prompt_7;

  /// No description provided for @prompt_8.
  ///
  /// In en, this message translates to:
  /// **'What would you change about today?'**
  String get prompt_8;

  /// No description provided for @prompt_9.
  ///
  /// In en, this message translates to:
  /// **'Describe your mood in a few words.'**
  String get prompt_9;

  /// No description provided for @prompt_10.
  ///
  /// In en, this message translates to:
  /// **'What caught you off guard today?'**
  String get prompt_10;

  /// No description provided for @prompt_11.
  ///
  /// In en, this message translates to:
  /// **'What are you proud of today?'**
  String get prompt_11;

  /// No description provided for @prompt_12.
  ///
  /// In en, this message translates to:
  /// **'What drained your battery the most?'**
  String get prompt_12;

  /// No description provided for @prompt_13.
  ///
  /// In en, this message translates to:
  /// **'What gave you a burst of energy?'**
  String get prompt_13;

  /// No description provided for @prompt_14.
  ///
  /// In en, this message translates to:
  /// **'What tiny step forward did you take?'**
  String get prompt_14;

  /// No description provided for @prompt_15.
  ///
  /// In en, this message translates to:
  /// **'What did you keep putting off?'**
  String get prompt_15;

  /// No description provided for @prompt_16.
  ///
  /// In en, this message translates to:
  /// **'What part of today mattered most?'**
  String get prompt_16;

  /// No description provided for @prompt_17.
  ///
  /// In en, this message translates to:
  /// **'Who was good to talk to today?'**
  String get prompt_17;

  /// No description provided for @prompt_18.
  ///
  /// In en, this message translates to:
  /// **'What feeling ran your day?'**
  String get prompt_18;

  /// No description provided for @prompt_19.
  ///
  /// In en, this message translates to:
  /// **'What made today feel special?'**
  String get prompt_19;

  /// No description provided for @prompt_20.
  ///
  /// In en, this message translates to:
  /// **'What thought was on repeat?'**
  String get prompt_20;

  /// No description provided for @prompt_21.
  ///
  /// In en, this message translates to:
  /// **'What nice thing did you do for yourself?'**
  String get prompt_21;

  /// No description provided for @prompt_22.
  ///
  /// In en, this message translates to:
  /// **'What are you ready to let go of?'**
  String get prompt_22;

  /// No description provided for @prompt_23.
  ///
  /// In en, this message translates to:
  /// **'What did today teach you?'**
  String get prompt_23;

  /// No description provided for @prompt_24.
  ///
  /// In en, this message translates to:
  /// **'What brought you a moment of peace?'**
  String get prompt_24;

  /// No description provided for @prompt_25.
  ///
  /// In en, this message translates to:
  /// **'What kept you going?'**
  String get prompt_25;

  /// No description provided for @prompt_26.
  ///
  /// In en, this message translates to:
  /// **'What did you realize about yourself?'**
  String get prompt_26;

  /// No description provided for @prompt_27.
  ///
  /// In en, this message translates to:
  /// **'What was the most pleasant minute?'**
  String get prompt_27;

  /// No description provided for @prompt_28.
  ///
  /// In en, this message translates to:
  /// **'What will you look back on in a year?'**
  String get prompt_28;

  /// No description provided for @prompt_29.
  ///
  /// In en, this message translates to:
  /// **'What caused you the most stress?'**
  String get prompt_29;

  /// No description provided for @prompt_30.
  ///
  /// In en, this message translates to:
  /// **'What did you do despite feeling lazy?'**
  String get prompt_30;

  /// No description provided for @dayWritten.
  ///
  /// In en, this message translates to:
  /// **'entry written'**
  String get dayWritten;

  /// No description provided for @dayFrozen.
  ///
  /// In en, this message translates to:
  /// **'freeze used'**
  String get dayFrozen;

  /// No description provided for @dayEmpty.
  ///
  /// In en, this message translates to:
  /// **'no entry'**
  String get dayEmpty;

  /// No description provided for @dayToday.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get dayToday;

  /// No description provided for @freezeIndicatorLabel.
  ///
  /// In en, this message translates to:
  /// **'Freezes left: {count} out of 2'**
  String freezeIndicatorLabel(int count);

  /// No description provided for @loadDiaryError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your diary.'**
  String get loadDiaryError;

  /// No description provided for @loadEntryError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open this entry.'**
  String get loadEntryError;

  /// No description provided for @notSaved.
  ///
  /// In en, this message translates to:
  /// **'Not saved'**
  String get notSaved;

  /// No description provided for @exitSaveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your entry. Press back again to leave without saving.'**
  String get exitSaveError;

  /// No description provided for @writeToday.
  ///
  /// In en, this message translates to:
  /// **'Write today'**
  String get writeToday;

  /// No description provided for @continueToday.
  ///
  /// In en, this message translates to:
  /// **'Continue today\'s entry'**
  String get continueToday;

  /// No description provided for @statusStart.
  ///
  /// In en, this message translates to:
  /// **'Write today to start a new streak'**
  String get statusStart;

  /// No description provided for @statusKeep.
  ///
  /// In en, this message translates to:
  /// **'Write today to keep your streak going'**
  String get statusKeep;

  /// No description provided for @statusDone.
  ///
  /// In en, this message translates to:
  /// **'Done for today. See you tomorrow'**
  String get statusDone;

  /// No description provided for @remindersLabel.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get remindersLabel;

  /// No description provided for @reminderDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder'**
  String get reminderDaily;

  /// No description provided for @reminderDailyHint.
  ///
  /// In en, this message translates to:
  /// **'A nudge at this time if you haven\'t written yet'**
  String get reminderDailyHint;

  /// No description provided for @reminderTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get reminderTime;

  /// No description provided for @notificationsBlocked.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off for Journi. Turn them on in your phone\'s settings.'**
  String get notificationsBlocked;

  /// No description provided for @yourDiaryLabel.
  ///
  /// In en, this message translates to:
  /// **'Your diary'**
  String get yourDiaryLabel;

  /// No description provided for @exportDiary.
  ///
  /// In en, this message translates to:
  /// **'Export diary'**
  String get exportDiary;

  /// No description provided for @exportDiaryHint.
  ///
  /// In en, this message translates to:
  /// **'Back up, or save as Markdown or text'**
  String get exportDiaryHint;

  /// No description provided for @exportEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no entries to export yet'**
  String get exportEmpty;

  /// No description provided for @exportFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t export your diary'**
  String get exportFailed;

  /// No description provided for @exportFormatTitle.
  ///
  /// In en, this message translates to:
  /// **'Export as'**
  String get exportFormatTitle;

  /// No description provided for @exportBackup.
  ///
  /// In en, this message translates to:
  /// **'Journi backup (.json)'**
  String get exportBackup;

  /// No description provided for @exportBackupHint.
  ///
  /// In en, this message translates to:
  /// **'Every entry and frozen day, ready to import back'**
  String get exportBackupHint;

  /// No description provided for @exportMarkdown.
  ///
  /// In en, this message translates to:
  /// **'Markdown (.md)'**
  String get exportMarkdown;

  /// No description provided for @exportMarkdownHint.
  ///
  /// In en, this message translates to:
  /// **'For Obsidian and other notes apps'**
  String get exportMarkdownHint;

  /// No description provided for @exportText.
  ///
  /// In en, this message translates to:
  /// **'Plain text (.txt)'**
  String get exportText;

  /// No description provided for @exportTextHint.
  ///
  /// In en, this message translates to:
  /// **'Readable anywhere'**
  String get exportTextHint;

  /// No description provided for @importDiary.
  ///
  /// In en, this message translates to:
  /// **'Import backup'**
  String get importDiary;

  /// No description provided for @importDiaryHint.
  ///
  /// In en, this message translates to:
  /// **'Add entries from a Journi backup file'**
  String get importDiaryHint;

  /// No description provided for @importDone.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{This backup has nothing new} one{Added writing to {count} day} other{Added writing to {count} days}}'**
  String importDone(num count);

  /// No description provided for @importInvalid.
  ///
  /// In en, this message translates to:
  /// **'That file isn\'t a Journi backup. Pick a .json file exported from Journi.'**
  String get importInvalid;

  /// No description provided for @importFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t import the file'**
  String get importFailed;

  /// No description provided for @importConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get importConfirmAction;

  /// No description provided for @importConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Import a backup?'**
  String get importConfirmTitle;

  /// No description provided for @importConfirmContent.
  ///
  /// In en, this message translates to:
  /// **'Entries from the file are added to your diary. Nothing is deleted: if a day already has writing, the file’s text goes after it.'**
  String get importConfirmContent;

  /// No description provided for @privacyLabel.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacyLabel;

  /// No description provided for @appLock.
  ///
  /// In en, this message translates to:
  /// **'App lock'**
  String get appLock;

  /// No description provided for @appLockHint.
  ///
  /// In en, this message translates to:
  /// **'Ask for a PIN when you open Journi'**
  String get appLockHint;

  /// No description provided for @changePin.
  ///
  /// In en, this message translates to:
  /// **'Change PIN'**
  String get changePin;

  /// No description provided for @unlockWithFingerprint.
  ///
  /// In en, this message translates to:
  /// **'Unlock with fingerprint'**
  String get unlockWithFingerprint;

  /// No description provided for @lockEnterPin.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN'**
  String get lockEnterPin;

  /// No description provided for @lockWrongPin.
  ///
  /// In en, this message translates to:
  /// **'Wrong PIN. Try again.'**
  String get lockWrongPin;

  /// No description provided for @lockCreatePin.
  ///
  /// In en, this message translates to:
  /// **'Create a 4-digit PIN'**
  String get lockCreatePin;

  /// No description provided for @lockRepeatPin.
  ///
  /// In en, this message translates to:
  /// **'Enter it once more'**
  String get lockRepeatPin;

  /// No description provided for @lockPinMismatch.
  ///
  /// In en, this message translates to:
  /// **'The PINs didn\'t match. Start again.'**
  String get lockPinMismatch;

  /// No description provided for @lockForgetWarning.
  ///
  /// In en, this message translates to:
  /// **'A forgotten PIN can\'t be reset, so pick one you\'ll remember.'**
  String get lockForgetWarning;

  /// No description provided for @lockBiometricReason.
  ///
  /// In en, this message translates to:
  /// **'Unlock Journi'**
  String get lockBiometricReason;

  /// No description provided for @useFingerprint.
  ///
  /// In en, this message translates to:
  /// **'Use fingerprint'**
  String get useFingerprint;

  /// No description provided for @searchTooltip.
  ///
  /// In en, this message translates to:
  /// **'Search entries'**
  String get searchTooltip;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search your entries'**
  String get searchHint;

  /// No description provided for @searchStart.
  ///
  /// In en, this message translates to:
  /// **'Type a word to find the days you wrote about it.'**
  String get searchStart;

  /// No description provided for @searchNothingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing to search yet. Write your first entry and it will show up here.'**
  String get searchNothingYet;

  /// No description provided for @searchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No entries mention “{query}”.'**
  String searchNoResults(String query);

  /// No description provided for @reminderOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'Want a nudge tomorrow?'**
  String get reminderOfferTitle;

  /// No description provided for @reminderOfferBody.
  ///
  /// In en, this message translates to:
  /// **'Journi reminds you only on days you haven\'t written yet.'**
  String get reminderOfferBody;

  /// No description provided for @reminderOfferAccept.
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get reminderOfferAccept;

  /// No description provided for @reminderOfferSet.
  ///
  /// In en, this message translates to:
  /// **'Reminder set for {time}.'**
  String reminderOfferSet(String time);

  /// No description provided for @offerDecline.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get offerDecline;

  /// No description provided for @offerInSettings.
  ///
  /// In en, this message translates to:
  /// **'You\'ll find this in Settings anytime.'**
  String get offerInSettings;

  /// No description provided for @lockOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep it private'**
  String get lockOfferTitle;

  /// No description provided for @lockOfferBody.
  ///
  /// In en, this message translates to:
  /// **'Add a PIN so only you can open your diary.'**
  String get lockOfferBody;

  /// No description provided for @lockOfferAccept.
  ///
  /// In en, this message translates to:
  /// **'Set a PIN'**
  String get lockOfferAccept;

  /// No description provided for @lockOfferDone.
  ///
  /// In en, this message translates to:
  /// **'Journi will ask for your PIN when you open it.'**
  String get lockOfferDone;

  /// No description provided for @fingerprintOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'Use your fingerprint too?'**
  String get fingerprintOfferTitle;

  /// No description provided for @fingerprintOfferBody.
  ///
  /// In en, this message translates to:
  /// **'Open Journi with a touch instead of typing the PIN.'**
  String get fingerprintOfferBody;

  /// No description provided for @backupOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep a copy'**
  String get backupOfferTitle;

  /// No description provided for @backupOfferBody.
  ///
  /// In en, this message translates to:
  /// **'Journi has no account or sync, so keep a backup you can import again.'**
  String get backupOfferBody;

  /// No description provided for @backupOfferAccept.
  ///
  /// In en, this message translates to:
  /// **'Save a copy'**
  String get backupOfferAccept;

  /// No description provided for @reminderChannelName.
  ///
  /// In en, this message translates to:
  /// **'Reminders from Journi'**
  String get reminderChannelName;

  /// No description provided for @reminderChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Daily reminders to write down your thoughts in Journi'**
  String get reminderChannelDescription;

  /// No description provided for @reminder24hTitle.
  ///
  /// In en, this message translates to:
  /// **'What happened today?'**
  String get reminder24hTitle;

  /// No description provided for @reminder24hBody.
  ///
  /// In en, this message translates to:
  /// **'Write down a thought before it slips your mind'**
  String get reminder24hBody;

  /// No description provided for @reminderEveningTitle.
  ///
  /// In en, this message translates to:
  /// **'Day is almost over'**
  String get reminderEveningTitle;

  /// No description provided for @reminderEveningBody.
  ///
  /// In en, this message translates to:
  /// **'Take a moment to leave a note'**
  String get reminderEveningBody;

  /// No description provided for @reminderFreezeWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Protect your streak'**
  String get reminderFreezeWarningTitle;

  /// No description provided for @reminderFreezeWarningBody.
  ///
  /// In en, this message translates to:
  /// **'Write something today before your freeze runs out'**
  String get reminderFreezeWarningBody;

  /// No description provided for @reminderStreakLostTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to start fresh'**
  String get reminderStreakLostTitle;

  /// No description provided for @reminderStreakLostBody.
  ///
  /// In en, this message translates to:
  /// **'Your streak reset, but today is the perfect day for a new one'**
  String get reminderStreakLostBody;

  /// No description provided for @restoreOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'Have a backup?'**
  String get restoreOfferTitle;

  /// No description provided for @restoreOfferBody.
  ///
  /// In en, this message translates to:
  /// **'Add the entries from a Journi backup file and carry on.'**
  String get restoreOfferBody;

  /// No description provided for @restoreOfferAccept.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get restoreOfferAccept;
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
      <String>['en', 'es', 'fr', 'uk'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'uk':
      return AppLocalizationsUk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
