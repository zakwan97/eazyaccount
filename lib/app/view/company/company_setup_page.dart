import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../l10n/l10n.dart';
import '../../model/network/error_model.dart';
import '../../model/network/my_response.dart';
import '../../utils/app_sizer.dart';
import '../../viewmodel/auth/auth_view_model.dart';
import '../../viewmodel/company/company_view_model.dart';
import '../base_stateful_page.dart';
import '../widgets/form_fields.dart';

/// First sign-in: create the company (the user becomes its owner).
class CompanySetupPage extends BaseStatefulPage {
  const CompanySetupPage({super.key});

  @override
  State<CompanySetupPage> createState() => _CompanySetupPageState();
}

class _CompanySetupPageState extends BaseStatefulState<CompanySetupPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _regNo = TextEditingController();
  int _startMonth = 1;
  ErrorModel? _urgentErrorObservable;

  @override
  void dispose() {
    _name.dispose();
    _regNo.dispose();
    super.dispose();
  }

  @override
  ErrorModel? urgentError() => _urgentErrorObservable;

  @override
  PreferredSizeWidget? appbar() => AppBar(
        title: Text(context.l10n.companySetupTitle),
        actions: [
          if (!context.read<AuthViewModel>().skipLogin)
            TextButton(
              onPressed: () => context.read<AuthViewModel>().logout(),
              child: Text(
                context.l10n.actionLogout,
                style: const TextStyle(color: Colors.white),
              ),
            ),
        ],
      );

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    context.read<CompanyViewModel>().create(
          name: _name.text,
          registrationNo: _regNo.text,
          fiscalYearStartMonth: _startMonth,
        );
  }

  @override
  Widget body() {
    _urgentErrorObservable = context.select<CompanyViewModel, ErrorModel>((vm) => vm.urgentError);
    final response = context.select<CompanyViewModel, MyResponse<dynamic, dynamic>>((vm) => vm.response);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || response.status != ResponseStatus.ERROR) return;
      showErrorAlertDialog<void>(response: response);
      context.read<CompanyViewModel>().consumed();
    });

    final isBusy = context.select<CompanyViewModel, bool>((vm) => vm.state.isSaving || vm.state.isLoading);
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final gap = SizedBox(height: AppSizer.sp16);

    return AuthCard(
      title: l10n.companySetupTitle,
      subtitle: l10n.companySetupSubtitle,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: _name,
              decoration: appInputDecoration(label: l10n.companyNameLabel),
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              maxLength: 200,
              validator: Validators.required(context),
            ),
            gap,
            TextFormField(
              controller: _regNo,
              decoration: appInputDecoration(label: l10n.registrationNoLabel),
              textInputAction: TextInputAction.done,
              maxLength: 50,
            ),
            gap,
            DropdownButtonFormField<int>(
              initialValue: _startMonth,
              decoration: appInputDecoration(label: l10n.fiscalYearStartLabel),
              items: [
                for (var m = 1; m <= 12; m++)
                  DropdownMenuItem(
                    value: m,
                    child: Text(DateFormat.MMMM(locale).format(DateTime(2000, m))),
                  ),
              ],
              onChanged: isBusy ? null : (m) => setState(() => _startMonth = m ?? 1),
            ),
            SizedBox(height: AppSizer.sp24),
            PrimaryButton(label: l10n.actionCreateCompany, isBusy: isBusy, onPressed: _submit),
          ],
        ),
      ),
    );
  }
}
