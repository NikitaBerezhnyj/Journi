import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:journi/core/utils/date_utils.dart';
import 'package:journi/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

void main() {
  setUpAll(initializeDateFormatting);

  test('names the weekday in the app language, capitalised', () {
    final monday = DateTime(2026, 12, 7);

    expect(
      [
        for (final code in ['en', 'uk', 'es', 'fr'])
          getWeekday(monday, lookupAppLocalizations(Locale(code))),
      ],
      ['Mon', 'Пн', 'Lun', 'Lun.'],
    );
  });
}
