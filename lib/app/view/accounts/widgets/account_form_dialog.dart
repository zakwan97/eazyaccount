import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../l10n/l10n.dart';
import '../../../model/account/account_model.dart';
import '../../../model/network/error_model.dart';
import '../../../utils/app_sizer.dart';
import '../../../utils/constant.dart';
import '../../../viewmodel/accounts/chart_of_accounts_view_model.dart';
import '../../widgets/form_fields.dart';
import 'account_labels.dart';

/// Create or edit an account. Saves through [ChartOfAccountsViewModel] and
/// stays open on failure so the input isn't lost. Pops `true` when saved.
class AccountFormDialog extends StatefulWidget {
  const AccountFormDialog({this.account, super.key});

  /// Null to create a new account.
  final AccountModel? account;

  static Future<bool?> show(BuildContext context, {AccountModel? account}) => showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (_) => AccountFormDialog(account: account),
      );

  @override
  State<AccountFormDialog> createState() => _AccountFormDialogState();
}

class _AccountFormDialogState extends State<AccountFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _code;
  late final TextEditingController _name;
  late final TextEditingController _description;
  late AccountType _type;
  late bool _isContra;
  late bool _isActive;
  String? _error;

  bool get _isEdit => widget.account != null;

  @override
  void initState() {
    super.initState();
    final a = widget.account;
    _code = TextEditingController(text: a?.code ?? '');
    _name = TextEditingController(text: a?.name ?? '');
    _description = TextEditingController(text: a?.description ?? '');
    _type = a?.type ?? AccountType.asset;
    _isContra = a?.isContra ?? false;
    _isActive = a?.isActive ?? true;
  }

  @override
  void dispose() {
    _code.dispose();
    _name.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _error = null);
    final vm = context.read<ChartOfAccountsViewModel>();
    final res = await vm.save(
      AccountDraft(
        code: _code.text,
        name: _name.text,
        type: _type,
        isContra: _isContra,
        description: _description.text,
        isActive: _isActive,
      ),
      existing: widget.account,
    );
    if (!mounted) return;
    if (res.isComplete) {
      Navigator.of(context).pop(true);
    } else if (vm.urgentError.isUrgent) {
      Navigator.of(context).pop(false); // the page shows "session expired"
    } else {
      setState(() => _error = errorMessageOf(res.error));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isSaving = context.select<ChartOfAccountsViewModel, bool>((vm) => vm.state.isSaving);
    final normalSide = _isContra ? _type.normalBalance.opposite : _type.normalBalance;
    final gap = SizedBox(height: AppSizer.sp16);
    final error = _error;

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizer.sp16)),
      title: Text(_isEdit ? l10n.editAccountTitle : l10n.addAccountTitle),
      content: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 320, maxWidth: 480),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (error != null) ...[
                  Container(
                    padding: EdgeInsets.all(AppSizer.sp12),
                    decoration: BoxDecoration(
                      color: CustomColors.surfaceCriticalSubdued,
                      borderRadius: BorderRadius.circular(AppSizer.sp8),
                      border: Border.all(color: CustomColors.lightRedBorder),
                    ),
                    child: Text(error, style: const TextStyle(color: CustomColors.textCritcal)),
                  ),
                  gap,
                ],
                DropdownButtonFormField<AccountType>(
                  initialValue: _type,
                  decoration: appInputDecoration(label: l10n.accountTypeLabel),
                  items: [
                    for (final t in AccountType.values)
                      DropdownMenuItem(value: t, child: Text(t.label(context))),
                  ],
                  onChanged: isSaving ? null : (t) => setState(() => _type = t ?? _type),
                ),
                gap,
                TextFormField(
                  controller: _code,
                  decoration: appInputDecoration(label: l10n.accountCodeLabel),
                  textInputAction: TextInputAction.next,
                  maxLength: 20,
                  validator: Validators.code(context),
                ),
                SizedBox(height: AppSizer.sp8),
                TextFormField(
                  controller: _name,
                  decoration: appInputDecoration(label: l10n.accountNameLabel),
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  maxLength: 200,
                  validator: Validators.required(context),
                ),
                SizedBox(height: AppSizer.sp8),
                TextFormField(
                  controller: _description,
                  decoration: appInputDecoration(label: l10n.descriptionLabel),
                  maxLines: 2,
                  maxLength: 500,
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _isContra,
                  activeThumbColor: CustomColors.actionPrimaryDefault,
                  title: Text(l10n.contraAccountLabel),
                  subtitle: Text(l10n.normalBalanceHint(normalSide.label(context))),
                  onChanged: isSaving ? null : (v) => setState(() => _isContra = v),
                ),
                if (_isEdit)
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _isActive,
                    activeThumbColor: CustomColors.actionPrimaryDefault,
                    title: Text(l10n.activeLabel),
                    onChanged: isSaving ? null : (v) => setState(() => _isActive = v),
                  ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: isSaving ? null : () => Navigator.of(context).pop(false),
          child: Text(l10n.actionCancel),
        ),
        TextButton(
          onPressed: isSaving ? null : _save,
          child: isSaving
              ? SizedBox.square(dimension: AppSizer.sp18, child: const CircularProgressIndicator(strokeWidth: 2))
              : Text(l10n.actionSave),
        ),
      ],
    );
  }
}
