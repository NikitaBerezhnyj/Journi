import 'package:intl/intl.dart';
import 'package:journi/l10n/app_localizations.dart';

String dateKey(DateTime date) => date.toIso8601String().substring(0, 10);

String getWeekday(DateTime date, AppLocalizations t) =>
    _capitalized(DateFormat.E(t.localeName).format(date));

String formatMonth(DateTime date, AppLocalizations t) {
  final m = DateFormat.yMMMM(t.localeName).format(date);
  return _capitalized(m);
}

String formatFullDate(DateTime date, AppLocalizations t) {
  final formatted = DateFormat('d MMM yyyy', t.localeName).format(date);
  return _capitalized(formatted);
}

String _capitalized(String s) => s[0].toUpperCase() + s.substring(1);
