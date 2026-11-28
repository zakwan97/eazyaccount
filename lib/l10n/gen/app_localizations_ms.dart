// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get appTitle => 'eazyAccounting';

  @override
  String get dashboardTitle => 'Papan Pemuka';

  @override
  String get accountTitle => 'Akaun';

  @override
  String get settingsTitle => 'Tetapan';

  @override
  String get languageLabel => 'Bahasa';

  @override
  String get actionSave => 'Simpan';

  @override
  String get actionCancel => 'Batal';

  @override
  String get actionDelete => 'Padam';

  @override
  String get actionEdit => 'Sunting';

  @override
  String get actionRetry => 'Cuba Lagi';

  @override
  String get income => 'Pendapatan';

  @override
  String get expense => 'Perbelanjaan';

  @override
  String get balance => 'Baki';

  @override
  String get transactions => 'Transaksi';

  @override
  String greeting(String name) {
    return 'Hai, $name';
  }

  @override
  String transactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transaksi',
      zero: 'Tiada transaksi',
    );
    return '$_temp0';
  }

  @override
  String amount(double value) {
    final intl.NumberFormat valueNumberFormat = intl.NumberFormat.currency(
        locale: localeName, symbol: 'RM ', decimalDigits: 2);
    final String valueString = valueNumberFormat.format(value);

    return '$valueString';
  }

  @override
  String lastUpdated(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Kemas kini terakhir $dateString';
  }

  @override
  String get errorGeneric => 'Sesuatu tidak kena. Sila cuba lagi.';

  @override
  String get actionOk => 'OK';

  @override
  String get errorTitle => 'Ralat';

  @override
  String get sessionExpiredTitle => 'Sesi tamat';

  @override
  String get sessionExpiredMessage =>
      'Sesi anda telah tamat. Sila log masuk semula.';
}
