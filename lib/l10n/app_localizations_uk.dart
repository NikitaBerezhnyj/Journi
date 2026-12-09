// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String days_in_row(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'днів поспіль',
      many: 'днів поспіль',
      few: 'дні поспіль',
      one: 'день поспіль',
    );
    return '$_temp0';
  }

  @override
  String get saving => 'Зберігаю...';

  @override
  String get saved => 'Збережено';

  @override
  String get freezeTitle => 'Заморозка серії';

  @override
  String get freezeAvailable => 'Заморозок залишилось';

  @override
  String get freezeOutOf => 'із 2';

  @override
  String get freezeRestoreNextLabel => 'Наступна заморозка повернеться через';

  @override
  String freezeDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count днів',
      many: '$count днів',
      few: '$count дні',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String get freezeExplanation =>
      'Якщо пропустиш день, заморозка збереже серію.';

  @override
  String freezeRestoreExplanation(num days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'днів',
      many: 'днів',
      few: 'дні',
      one: 'день',
    );
    return 'Пиши $days $_temp0 поспіль, щоб повернути одну заморозку.';
  }

  @override
  String get freezeBreakWarning =>
      'Якщо заморозок не лишилось і ти пропустиш день, серія почнеться з нуля.';

  @override
  String get prompt_1 => 'Як минув твій день?';

  @override
  String get prompt_2 => 'Що сьогодні викликало посмішку?';

  @override
  String get prompt_3 => 'Що сьогодні було найважчим?';

  @override
  String get prompt_4 => 'Яке маленьке відкриття було сьогодні?';

  @override
  String get prompt_5 => 'За що сьогодні хочеться подякувати?';

  @override
  String get prompt_6 => 'Який момент хочеться запам\'ятати?';

  @override
  String get prompt_7 => 'У чому ти сьогодні молодець?';

  @override
  String get prompt_8 => 'Що б хотілося змінити в цьому дні?';

  @override
  String get prompt_9 => 'Опиши свій настрій прямо зараз.';

  @override
  String get prompt_10 => 'Що сьогодні здивувало тебе?';

  @override
  String get prompt_11 => 'Чим ти сьогодні пишаєшся?';

  @override
  String get prompt_12 => 'Що сьогодні виснажило найбільше?';

  @override
  String get prompt_13 => 'Що сьогодні зарядило енергією?';

  @override
  String get prompt_14 => 'Який маленький крок уперед був сьогодні?';

  @override
  String get prompt_15 => 'Що весь час відкладалося на потім?';

  @override
  String get prompt_16 => 'Що сьогодні було найважливішим?';

  @override
  String get prompt_17 => 'З ким було приємно поспілкуватися?';

  @override
  String get prompt_18 => 'Яке почуття сьогодні було найсильнішим?';

  @override
  String get prompt_19 => 'Що зробило цей день особливим?';

  @override
  String get prompt_20 => 'Яка думка крутилася в голові?';

  @override
  String get prompt_21 => 'Чим сьогодні вдалося себе потішити?';

  @override
  String get prompt_22 => 'Що з сьогоднішнього дня варто відпустити?';

  @override
  String get prompt_23 => 'Чого тебе навчив цей день?';

  @override
  String get prompt_24 => 'Що сьогодні дало трохи спокою?';

  @override
  String get prompt_25 => 'Що допомогло тобі не зупинятися?';

  @override
  String get prompt_26 => 'Що сьогодні вдалося зрозуміти про себе?';

  @override
  String get prompt_27 => 'Яка хвилина була найприємнішою?';

  @override
  String get prompt_28 => 'Про що ти згадаєш через рік?';

  @override
  String get prompt_29 => 'Що тебе сьогодні найбільше напружило?';

  @override
  String get prompt_30 => 'Що вдалося зробити попри лінь?';

  @override
  String get dayWritten => 'запис є';

  @override
  String get dayFrozen => 'використано заморозку';

  @override
  String get dayEmpty => 'без запису';

  @override
  String get dayToday => 'сьогодні';

  @override
  String freezeIndicatorLabel(int count) {
    return 'Заморозок залишилось: $count із 2';
  }

  @override
  String get loadDiaryError => 'Не вдалося завантажити щоденник.';

  @override
  String get loadEntryError => 'Не вдалося відкрити запис.';

  @override
  String get notSaved => 'Не збережено';

  @override
  String get exitSaveError =>
      'Не вдалося зберегти запис. Натисни «Назад» ще раз, щоб вийти без збереження.';

  @override
  String get writeToday => 'Написати сьогодні';

  @override
  String get continueToday => 'Продовжити сьогоднішній запис';

  @override
  String get statusStart => 'Напиши сьогодні, щоб почати нову серію';

  @override
  String get statusKeep => 'Напиши сьогодні, щоб не перервати серію';

  @override
  String get statusDone => 'На сьогодні все. До завтра';

  @override
  String get remindersLabel => 'Нагадування';

  @override
  String get reminderDaily => 'Щоденне нагадування';

  @override
  String get reminderDailyHint =>
      'Нагадаю в цей час, якщо сьогодні ще немає запису';

  @override
  String get reminderTime => 'Час';

  @override
  String get notificationsBlocked =>
      'Сповіщення для Journi вимкнені. Увімкни їх у налаштуваннях телефона.';

  @override
  String get yourDiaryLabel => 'Твій щоденник';

  @override
  String get exportDiary => 'Експортувати щоденник';

  @override
  String get exportDiaryHint => 'Резервна копія, Markdown або текст';

  @override
  String get exportEmpty => 'Поки немає записів для експорту';

  @override
  String get exportFailed => 'Не вдалося експортувати щоденник';

  @override
  String get exportFormatTitle => 'Експортувати як';

  @override
  String get exportBackup => 'Резервна копія Journi (.json)';

  @override
  String get exportBackupHint =>
      'Усі записи й заморожені дні, щоб імпортувати назад';

  @override
  String get exportMarkdown => 'Markdown (.md)';

  @override
  String get exportMarkdownHint =>
      'Для Obsidian та інших застосунків для нотаток';

  @override
  String get exportText => 'Простий текст (.txt)';

  @override
  String get exportTextHint => 'Читається будь-де';

  @override
  String get importDiary => 'Імпортувати копію';

  @override
  String get importDiaryHint => 'Додати записи з резервної копії Journi';

  @override
  String importDone(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Додано текст до $count дня',
      many: 'Додано текст до $count днів',
      few: 'Додано текст до $count днів',
      one: 'Додано текст до $count дня',
      zero: 'У цій копії немає нового',
    );
    return '$_temp0';
  }

  @override
  String get importInvalid =>
      'Це не резервна копія Journi. Обери файл .json, експортований із Journi.';

  @override
  String get importFailed => 'Не вдалося імпортувати файл';

  @override
  String get importConfirmAction => 'Імпортувати';

  @override
  String get importConfirmTitle => 'Імпортувати копію?';

  @override
  String get importConfirmContent =>
      'Записи з файлу додадуться до щоденника. Нічого не видалиться: якщо за день уже є текст, текст із файлу допишеться після нього.';

  @override
  String get privacyLabel => 'Приватність';

  @override
  String get appLock => 'Блокування застосунку';

  @override
  String get appLockHint => 'Питати PIN-код під час відкриття Journi';

  @override
  String get changePin => 'Змінити PIN-код';

  @override
  String get unlockWithFingerprint => 'Розблоковувати відбитком пальця';

  @override
  String get lockEnterPin => 'Введи PIN-код';

  @override
  String get lockWrongPin => 'Неправильний PIN-код. Спробуй ще раз.';

  @override
  String get lockCreatePin => 'Придумай PIN-код із 4 цифр';

  @override
  String get lockRepeatPin => 'Введи його ще раз';

  @override
  String get lockPinMismatch => 'PIN-коди не збігаються. Почни спочатку.';

  @override
  String get lockForgetWarning =>
      'Забутий PIN-код не можна скинути, тож обери такий, який запам’ятаєш.';

  @override
  String get lockBiometricReason => 'Розблокуй Journi';

  @override
  String get useFingerprint => 'Використати відбиток пальця';

  @override
  String get searchTooltip => 'Пошук записів';

  @override
  String get searchHint => 'Шукати в записах';

  @override
  String get searchStart =>
      'Введи слово, щоб знайти записи, де воно згадується.';

  @override
  String get searchNothingYet =>
      'Поки що нема чого шукати. Напиши перший запис, і він з’явиться тут.';

  @override
  String searchNoResults(String query) {
    return 'Жоден запис не згадує «$query».';
  }

  @override
  String get reminderOfferTitle => 'Нагадати завтра?';

  @override
  String get reminderOfferBody =>
      'Journi нагадує лише в дні, коли запису ще немає.';

  @override
  String get reminderOfferAccept => 'Нагадувати';

  @override
  String reminderOfferSet(String time) {
    return 'Нагадаю о $time.';
  }

  @override
  String get offerDecline => 'Не зараз';

  @override
  String get offerInSettings => 'Це завжди можна знайти в налаштуваннях.';

  @override
  String get lockOfferTitle => 'Тільки для тебе';

  @override
  String get lockOfferBody =>
      'Додай PIN-код, і щоденник відкриватиметься лише тобі.';

  @override
  String get lockOfferAccept => 'Задати PIN-код';

  @override
  String get lockOfferDone => 'Journi питатиме PIN-код під час відкриття.';

  @override
  String get fingerprintOfferTitle => 'Додати відбиток пальця?';

  @override
  String get fingerprintOfferBody =>
      'Відкривай Journi дотиком, без введення PIN-коду.';

  @override
  String get backupOfferTitle => 'Збережи копію';

  @override
  String get backupOfferBody =>
      'У Journi немає акаунта чи синхронізації, тож збережи резервну копію, яку можна імпортувати знову.';

  @override
  String get backupOfferAccept => 'Зберегти копію';

  @override
  String get reminderChannelName => 'Нагадування від Journi';

  @override
  String get reminderChannelDescription =>
      'Щоденні нагадування про записи у твоєму щоденнику Journi';

  @override
  String get reminder24hTitle => 'Що сьогодні відбулося?';

  @override
  String get reminder24hBody =>
      'Запиши хоча б одну думку, поки вона не забулася';

  @override
  String get reminderEveningTitle => 'День уже добігає кінця';

  @override
  String get reminderEveningBody => 'Знайди час, щоб залишити запис';

  @override
  String get reminderFreezeWarningTitle => 'Захисти свою серію';

  @override
  String get reminderFreezeWarningBody =>
      'Зроби запис сьогодні, поки діє заморозка';

  @override
  String get reminderStreakLostTitle => 'Час почати з чистого аркуша';

  @override
  String get reminderStreakLostBody =>
      'Серія обнулилася, але сьогодні ідеальний день, щоб почати нову';

  @override
  String get restoreOfferTitle => 'Є копія?';

  @override
  String get restoreOfferBody =>
      'Додай записи з резервної копії Journi і продовжуй там, де все закінчилось.';

  @override
  String get restoreOfferAccept => 'Обрати файл';
}
