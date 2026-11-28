import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../l10n/l10n.dart';
import '../../model/company/company_model.dart';
import '../../utils/app_sizer.dart';
import '../../utils/constant.dart';
import '../../utils/responsive.dart';
import '../../viewmodel/auth/auth_view_model.dart';
import '../../viewmodel/company/company_view_model.dart';
import '../base_stateful_page.dart';

/// The signed-in user, their company and role, language, and log out.
class ProfilePage extends BaseStatefulPage {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends BaseStatefulState<ProfilePage> {
  @override
  PreferredSizeWidget? appbar() => AppBar(title: Text(context.l10n.profileTitle));

  @override
  Widget body() {
    final l10n = context.l10n;
    final auth = context.read<AuthViewModel>();
    final state = context.watch<CompanyViewModel>().state;
    final company = state.company;
    final isLoggingOut = context.select<AuthViewModel, bool>((vm) => vm.isLoggingOut);
    final locale = Localizations.localeOf(context).toLanguageTag();

    return ListView(
      padding: EdgeInsets.all(AppSizer.sp16),
      children: [
        ResponsiveCenter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.person_outline),
                      title: Text(auth.fullName ?? auth.email ?? l10n.anonymousUser),
                      subtitle: auth.fullName != null ? Text(auth.email ?? '') : null,
                    ),
                    if (company != null) ...[
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.business_outlined),
                        title: Text(company.name),
                        subtitle: Text([
                          if (company.registrationNo != null) company.registrationNo,
                          '${l10n.fiscalYearStartLabel}: '
                              '${DateFormat.MMMM(locale).format(DateTime(2000, company.fiscalYearStartMonth))}',
                        ].join('\n')),
                        isThreeLine: company.registrationNo != null,
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.badge_outlined),
                        title: Text(l10n.roleLabel),
                        trailing: Text(_roleLabel(context, state.role)),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(height: AppSizer.sp16),
              Card(
                child: ValueListenableBuilder<Locale?>(
                  valueListenable: localeController,
                  builder: (context, chosen, _) => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: EdgeInsets.fromLTRB(AppSizer.sp16, AppSizer.sp12, AppSizer.sp16, 0),
                        child: Text(l10n.languageLabel,
                            style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
                      ),
                      RadioGroup<String>(
                        groupValue: chosen?.languageCode ?? _systemLanguage,
                        onChanged: (v) =>
                            localeController.value = v == null || v == _systemLanguage ? null : Locale(v),
                        child: Column(
                          children: [
                            for (final (value, label) in [
                              (_systemLanguage, l10n.languageSystem),
                              ('en', l10n.languageEnglish),
                              ('ms', l10n.languageMalay),
                            ])
                              RadioListTile<String>(
                                value: value,
                                title: Text(label),
                                activeColor: CustomColors.actionPrimaryDefault,
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: AppSizer.sp24),
              // Logging out an anonymous dev user would orphan its company.
              if (auth.skipLogin)
                Text(
                  l10n.skipLoginNotice,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(color: CustomColors.textWarning),
                )
              else
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: CustomColors.actionCriticalDefault,
                    side: const BorderSide(color: CustomColors.borderCritical),
                    minimumSize: Size.fromHeight(AppSizer.sp48),
                  ),
                  onPressed: isLoggingOut ? null : () => context.read<AuthViewModel>().logout(),
                  icon: const Icon(Icons.logout),
                  label: Text(l10n.actionLogout),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Radio value for "follow the device language" (`localeController` = null).
const String _systemLanguage = 'system';

String _roleLabel(BuildContext context, MemberRole role) => switch (role) {
      MemberRole.owner => context.l10n.roleOwner,
      MemberRole.accountant => context.l10n.roleAccountant,
      MemberRole.viewer || MemberRole.unknown => context.l10n.roleViewer,
    };
