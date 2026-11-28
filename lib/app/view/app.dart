import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import 'dashboard/user_dashboard_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Locale?>(
        valueListenable: localeController,
        builder: (context, locale, _) => MaterialApp(
          onGenerateTitle: (context) => context.l10n.appTitle,
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F2A22)),
            useMaterial3: true,
          ),
          home: const UserDashboardPage(),
        ),
      );
}
