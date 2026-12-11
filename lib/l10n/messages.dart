import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import 'app_localizations.dart';

extension LocalizedContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this) ?? _english;
}

final _english = lookupAppLocalizations(const Locale('en'));
final _kiswahili = lookupAppLocalizations(const Locale('sw'));

/// For display formatters and validators that do not own a widget context.
AppLocalizations get messages =>
    Intl.getCurrentLocale().startsWith('sw') ? _kiswahili : _english;

/// Translate known wire values for display only. Unknown values are left
/// intact, so a newer server can still supply useful information.
extension CodeLabels on AppLocalizations {
  String codeLabel(String code) => switch (code) {
        'owner' => owner,
        'manager' => manager,
        'rider' => rider,
        'distributor' => distributor,
        'receiver' => receiver,
        'female' => female,
        'male' => male,
        'owned' => owned,
        'rented' => rented,
        'company' => company,
        'other' => otherOption,
        'active' => active,
        'pending' => pending,
        'approved' => approved,
        'paid' => paid,
        'processing' => processing,
        'completed' => completed,
        'cancelled' => cancelled,
        'failed' => failed,
        'expired' => expired,
        'refunded' => refunded,
        'success' => success,
        'error' => error,
        'clickpesa' => clickpesa,
        'cash' => cash,
        'manual' => manual,
        'daily' => daily,
        'weekly' => weekly,
        'biweekly' => biweekly,
        'monthly' => monthly,
        'monday' => monday,
        'tuesday' => tuesday,
        'wednesday' => wednesday,
        'thursday' => thursday,
        'friday' => friday,
        'saturday' => saturday,
        'sunday' => sunday,
        'fuel' => fuel,
        'salary' => salary,
        'rent' => rent,
        'utilities' => utilities,
        'supplies' => supplies,
        'maintenance' => maintenance,
        'transport_provider' => transportProvider,
        _ => code,
      };
}

/// Locale-sensitive date formatting that does not require async `intl`
/// symbol initialization in widgets or tests.
extension LocalizedDates on AppLocalizations {
  String monthName(int month) => switch (month) {
        1 => january,
        2 => february,
        3 => march,
        4 => april,
        5 => may,
        6 => june,
        7 => july,
        8 => august,
        9 => september,
        10 => october,
        11 => november,
        12 => december,
        _ => month.toString(),
      };

  String weekdayName(int weekday) => switch (weekday) {
        DateTime.monday => monday,
        DateTime.tuesday => tuesday,
        DateTime.wednesday => wednesday,
        DateTime.thursday => thursday,
        DateTime.friday => friday,
        DateTime.saturday => saturday,
        DateTime.sunday => sunday,
        _ => weekday.toString(),
      };

  String shortMonthName(int month) => switch (month) {
        1 => januaryShort,
        2 => februaryShort,
        3 => marchShort,
        4 => aprilShort,
        5 => mayShort,
        6 => juneShort,
        7 => julyShort,
        8 => augustShort,
        9 => septemberShort,
        10 => octoberShort,
        11 => novemberShort,
        12 => decemberShort,
        _ => month.toString(),
      };

  String formatDate(DateTime date) =>
      '${date.day} ${shortMonthName(date.month)} ${date.year}';

  String formatLongDate(DateTime date) =>
      '${weekdayName(date.weekday)}, ${date.day} ${shortMonthName(date.month)} ${date.year}';

  String formatMonthDay(DateTime date) =>
      '${date.day} ${shortMonthName(date.month)}';

  String formatDateTime(DateTime date, {bool separator = false}) {
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');
    return '${formatDate(date)}${separator ? ' · ' : ' '}$hour:$minute';
  }

  String formatMonthDayTime(DateTime date) {
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');
    return '${formatMonthDay(date)} · $hour:$minute';
  }
}
