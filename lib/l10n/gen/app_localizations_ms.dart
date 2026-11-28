// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get appTitle => 'EazyAccounting';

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

  @override
  String get chartOfAccountsTitle => 'Carta Akaun';

  @override
  String get navAccounts => 'Akaun';

  @override
  String get profileTitle => 'Profil';

  @override
  String get loginTitle => 'Log Masuk';

  @override
  String get loginSubtitle =>
      'Log masuk untuk mengurus buku akaun syarikat anda.';

  @override
  String get registerTitle => 'Daftar Akaun';

  @override
  String get registerSubtitle =>
      'Daftar dahulu, kemudian sediakan syarikat anda.';

  @override
  String get emailLabel => 'E-mel';

  @override
  String get passwordLabel => 'Kata laluan';

  @override
  String get confirmPasswordLabel => 'Sahkan kata laluan';

  @override
  String get fullNameLabel => 'Nama penuh';

  @override
  String get actionLogin => 'Log Masuk';

  @override
  String get actionRegister => 'Daftar Akaun';

  @override
  String get actionLogout => 'Log Keluar';

  @override
  String get noAccountPrompt => 'Belum mempunyai akaun?';

  @override
  String get actionSignUp => 'Daftar';

  @override
  String get haveAccountPrompt => 'Sudah mempunyai akaun?';

  @override
  String get checkEmailTitle => 'Sahkan e-mel anda';

  @override
  String checkEmailMessage(String email) {
    return 'Kami telah menghantar pautan pengesahan ke $email. Buka pautan itu, kemudian log masuk.';
  }

  @override
  String get validationRequired => 'Ruangan ini wajib diisi';

  @override
  String get validationEmail => 'Masukkan e-mel yang sah';

  @override
  String get validationPasswordLength => 'Gunakan sekurang-kurangnya 8 aksara';

  @override
  String get validationPasswordMatch => 'Kata laluan tidak sepadan';

  @override
  String get validationAccountCode =>
      'Gunakan 1–20 huruf, angka, titik atau sengkang';

  @override
  String get errorInvalidCredentials => 'E-mel atau kata laluan salah.';

  @override
  String get errorEmailNotConfirmed =>
      'Sila sahkan e-mel anda sebelum log masuk.';

  @override
  String get errorEmailTaken => 'Akaun dengan e-mel ini sudah wujud.';

  @override
  String get errorWeakPassword =>
      'Kata laluan ini terlalu lemah. Cuba yang lebih panjang.';

  @override
  String get errorTooManyAttempts =>
      'Terlalu banyak cubaan. Sila tunggu sebentar dan cuba lagi.';

  @override
  String get errorNetwork =>
      'Tidak dapat menghubungi pelayan. Semak sambungan anda.';

  @override
  String get errorNoPermission =>
      'Anda tidak mempunyai kebenaran untuk melakukan ini.';

  @override
  String get errorAlreadyHasCompany => 'Akaun anda sudah mempunyai syarikat.';

  @override
  String get errorAccountCodeTaken =>
      'Kod ini sudah digunakan oleh akaun lain.';

  @override
  String get errorAccountInUse =>
      'Akaun ini digunakan dalam catatan jurnal. Nyahaktifkannya sahaja.';

  @override
  String get companySetupTitle => 'Sediakan syarikat anda';

  @override
  String get companySetupSubtitle =>
      'Kami akan mencipta carta akaun standard yang boleh anda ubah kemudian.';

  @override
  String get companyNameLabel => 'Nama syarikat';

  @override
  String get registrationNoLabel => 'No. pendaftaran (pilihan)';

  @override
  String get fiscalYearStartLabel => 'Tahun kewangan bermula pada';

  @override
  String get actionCreateCompany => 'Cipta Syarikat';

  @override
  String get companyLoadFailed => 'Gagal memuatkan syarikat anda.';

  @override
  String get accountTypeAsset => 'Aset';

  @override
  String get accountTypeLiability => 'Liabiliti';

  @override
  String get accountTypeEquity => 'Ekuiti';

  @override
  String get accountTypeRevenue => 'Hasil';

  @override
  String get accountTypeExpense => 'Belanja';

  @override
  String get balanceDebit => 'Debit';

  @override
  String get balanceCredit => 'Kredit';

  @override
  String get contraLabel => 'Kontra';

  @override
  String get contraAccountLabel => 'Akaun kontra';

  @override
  String normalBalanceHint(String side) {
    return 'Baki normal: $side';
  }

  @override
  String get inactiveLabel => 'Tidak aktif';

  @override
  String get showInactiveLabel => 'Tunjuk tidak aktif';

  @override
  String get searchAccountsHint => 'Cari kod atau nama';

  @override
  String get accountCodeLabel => 'Kod';

  @override
  String get accountNameLabel => 'Nama akaun';

  @override
  String get accountTypeLabel => 'Jenis';

  @override
  String get descriptionLabel => 'Keterangan (pilihan)';

  @override
  String get activeLabel => 'Aktif';

  @override
  String get addAccountTitle => 'Akaun Baharu';

  @override
  String get editAccountTitle => 'Sunting Akaun';

  @override
  String get actionAddAccount => 'Tambah Akaun';

  @override
  String get actionDeactivate => 'Nyahaktif';

  @override
  String get actionActivate => 'Aktifkan';

  @override
  String get deleteAccountTitle => 'Padam akaun?';

  @override
  String deleteAccountMessage(String code, String name) {
    return 'Padam $code $name? Tindakan ini tidak boleh dibatalkan.';
  }

  @override
  String get accountSaved => 'Akaun disimpan';

  @override
  String get accountDeleted => 'Akaun dipadam';

  @override
  String get noAccountsFound => 'Tiada akaun yang sepadan dengan carian anda.';

  @override
  String accountCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count akaun',
    );
    return '$_temp0';
  }

  @override
  String get roleLabel => 'Peranan';

  @override
  String get roleOwner => 'Pemilik';

  @override
  String get roleAccountant => 'Akauntan';

  @override
  String get roleViewer => 'Pemerhati';

  @override
  String get companyLabel => 'Syarikat';

  @override
  String get viewOnlyNotice => 'Anda hanya mempunyai akses lihat sahaja.';

  @override
  String get languageSystem => 'Ikut peranti';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageMalay => 'Bahasa Melayu';

  @override
  String get journalTitle => 'Jurnal Am';

  @override
  String get navJournal => 'Jurnal';

  @override
  String get filterAll => 'Semua';

  @override
  String get filterDrafts => 'Draf';

  @override
  String get filterPosted => 'Dipos';

  @override
  String get statusDraft => 'Draf';

  @override
  String get entryTypeGeneral => 'Am';

  @override
  String get entryTypeAdjusting => 'Pelarasan';

  @override
  String get entryTypeClosing => 'Penutup';

  @override
  String get entryTypeReversing => 'Pembalikan';

  @override
  String reversedByLabel(String no) {
    return 'Dibalikkan oleh $no';
  }

  @override
  String reversesLabel(String no) {
    return 'Membalikkan $no';
  }

  @override
  String get newEntryTitle => 'Catatan Jurnal Baharu';

  @override
  String get editEntryTitle => 'Sunting Draf';

  @override
  String get actionNewEntry => 'Catatan Baharu';

  @override
  String get actionSaveDraft => 'Simpan Draf';

  @override
  String get actionPost => 'Pos';

  @override
  String get actionReverse => 'Balikkan';

  @override
  String get actionAddLine => 'Tambah Baris';

  @override
  String get actionLoadMore => 'Muat lagi';

  @override
  String get entryDateLabel => 'Tarikh';

  @override
  String get entryTypeLabel => 'Jenis catatan';

  @override
  String get referenceLabel => 'Rujukan (pilihan)';

  @override
  String get explanationLabel => 'Keterangan';

  @override
  String get explanationHint =>
      'cth. Pemilik melaburkan tunai ke dalam perniagaan';

  @override
  String get journalLinesLabel => 'Baris';

  @override
  String get accountLabel => 'Akaun';

  @override
  String get selectAccountHint => 'Pilih akaun';

  @override
  String get totalLabel => 'Jumlah';

  @override
  String differenceLabel(String amount) {
    return 'Tidak seimbang sebanyak $amount';
  }

  @override
  String get balancedLabel => 'Seimbang';

  @override
  String get postBlockerDescription => 'Tambah keterangan untuk mengepos.';

  @override
  String get postBlockerIncompleteLine =>
      'Setiap baris perlu akaun dan sama ada debit atau kredit.';

  @override
  String get postBlockerTooFewLines =>
      'Tambah sekurang-kurangnya dua baris untuk mengepos.';

  @override
  String get postBlockerUnbalanced =>
      'Jumlah debit mesti sama dengan jumlah kredit untuk mengepos.';

  @override
  String get validationAmount => 'Amaun tidak sah';

  @override
  String get postEntryTitle => 'Pos catatan ini?';

  @override
  String get postEntryMessage =>
      'Catatan yang telah dipos tidak boleh disunting atau dipadam. Untuk membetulkannya kemudian, balikkannya.';

  @override
  String get deleteDraftTitle => 'Padam draf?';

  @override
  String get deleteDraftMessage => 'Draf ini akan dibuang.';

  @override
  String reverseEntryTitle(String no) {
    return 'Balikkan $no?';
  }

  @override
  String reverseEntryMessage(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Catatan baharu dengan debit dan kredit ditukar akan dipos pada $dateString.';
  }

  @override
  String get actionChangeDate => 'Tukar tarikh';

  @override
  String get reversalDateHelp => 'Tarikh pembalikan';

  @override
  String get entrySaved => 'Draf disimpan';

  @override
  String entryPosted(String no) {
    return 'Dipos sebagai $no';
  }

  @override
  String entryReversed(String no) {
    return 'Pembalikan dipos sebagai $no';
  }

  @override
  String get entryDeleted => 'Draf dipadam';

  @override
  String get noEntries => 'Belum ada catatan jurnal.';

  @override
  String get noEntriesHint =>
      'Rekod transaksi pertama anda dengan Catatan Baharu.';

  @override
  String get errorEntryNotBalanced =>
      'Jumlah debit mesti sama dengan jumlah kredit.';

  @override
  String get errorEntryNeedsTwoLines =>
      'Catatan memerlukan sekurang-kurangnya dua baris.';

  @override
  String get errorEntryAlreadyPosted =>
      'Catatan ini telah dipos dan tidak boleh diubah.';

  @override
  String get errorEntryInactiveAccount =>
      'Salah satu akaun tidak aktif. Aktifkannya atau pilih akaun lain.';

  @override
  String get errorFiscalYearClosed =>
      'Tarikh itu jatuh dalam tahun kewangan yang telah ditutup.';

  @override
  String get errorEntryAlreadyReversed => 'Catatan ini telah dibalikkan.';

  @override
  String get errorEntryNotReversible =>
      'Hanya catatan am atau pelarasan yang telah dipos boleh dibalikkan.';

  @override
  String get errorReversalBeforeOriginal =>
      'Tarikh pembalikan tidak boleh sebelum catatan asal.';

  @override
  String get navReports => 'Laporan';

  @override
  String get reportsTitle => 'Laporan';

  @override
  String get ledgerTitle => 'Lejar Am';

  @override
  String get ledgerSubtitle =>
      'Catatan yang dipos bagi setiap akaun dengan baki berjalan';

  @override
  String get trialBalanceTitle => 'Imbangan Duga';

  @override
  String get trialBalanceSubtitle =>
      'Baki setiap akaun pada suatu tarikh; debit mesti sama dengan kredit';

  @override
  String get fromDateLabel => 'Dari';

  @override
  String get toDateLabel => 'Hingga';

  @override
  String get asOfDateLabel => 'Pada';

  @override
  String asAtDate(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Pada $dateString';
  }

  @override
  String get entryNoLabel => 'Catatan';

  @override
  String get balanceLabel => 'Baki';

  @override
  String get drShort => 'Dt';

  @override
  String get crShort => 'Kt';

  @override
  String get balanceBroughtForward => 'Baki b/b';

  @override
  String get balanceCarriedDown => 'Baki h/b';

  @override
  String get ledgerChooseAccount => 'Pilih akaun untuk melihat lejarnya.';

  @override
  String get ledgerNoActivity => 'Tiada catatan dipos dalam tempoh ini.';

  @override
  String get adjustedLabel => 'Terlaras';

  @override
  String get unadjustedLabel => 'Belum terlaras';

  @override
  String get hideZeroBalancesLabel => 'Sembunyi baki sifar';

  @override
  String get trialBalanceEmpty => 'Tiada catatan dipos sehingga tarikh ini.';

  @override
  String get trialBalanceAgrees => 'Jumlah sepadan';

  @override
  String trialBalanceDisagrees(String amount) {
    return 'Jumlah berbeza sebanyak $amount';
  }

  @override
  String get abnormalBalanceHint =>
      'Baki berada di sebelah bertentangan dengan baki normal akaun ini';

  @override
  String get netProfit => 'Untung bersih';

  @override
  String get netLoss => 'Rugi bersih';

  @override
  String get profitAndLossLabel => 'Untung rugi';

  @override
  String get financialPositionLabel => 'Kedudukan kewangan';

  @override
  String get accountingEquation => 'Aset = Liabiliti + Ekuiti + Untung bersih';

  @override
  String get recentEntriesTitle => 'Catatan jurnal terkini';

  @override
  String get noPostedEntries => 'Belum ada catatan yang dipos.';

  @override
  String get skipLoginSigningIn => 'Membuka aplikasi…';

  @override
  String get skipLoginNotice =>
      'Mod pembangunan: log masuk dilangkau dan anda menggunakan akaun tanpa nama.';

  @override
  String get anonymousUser => 'Pengguna tanpa nama';

  @override
  String get errorAnonymousDisabled =>
      'Log masuk tanpa nama dimatikan dalam Supabase. Hidupkan \"Allow anonymous sign-ins\" di Authentication → Sign In / Providers, atau tetapkan SKIP_LOGIN kepada false.';
}
