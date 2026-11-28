import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../l10n/l10n.dart';
import '../../model/network/error_model.dart';
import '../../model/network/my_response.dart';
import '../../utils/app_sizer.dart';
import '../../utils/constant.dart';
import '../../viewmodel/company/company_view_model.dart';
import '../base_stateful_page.dart';
import '../home/home_shell.dart';
import 'company_setup_page.dart';

/// After sign-in: loads the user's company, then shows the app, or the
/// setup page when the user has no company yet.
class CompanyGate extends StatefulWidget {
  const CompanyGate({super.key});

  @override
  State<CompanyGate> createState() => _CompanyGateState();
}

class _CompanyGateState extends State<CompanyGate> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // Sign-out already reset this VM (see providerAssets), so the first
      // frame never shows the previous user's company.
      context.read<CompanyViewModel>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final (hasCompany, hasLoaded) = context.select<CompanyViewModel, (bool, bool)>(
      (vm) => (vm.state.company != null, vm.state.hasLoaded),
    );
    if (hasCompany) return const HomeShell();
    if (hasLoaded) return const CompanySetupPage();
    return const _CompanyLoadPage();
  }
}

/// Spinner while loading; a retry button if loading failed.
class _CompanyLoadPage extends BaseStatefulPage {
  const _CompanyLoadPage();

  @override
  State<_CompanyLoadPage> createState() => _CompanyLoadPageState();
}

class _CompanyLoadPageState extends BaseStatefulState<_CompanyLoadPage> {
  ErrorModel? _urgentErrorObservable;

  @override
  ErrorModel? urgentError() => _urgentErrorObservable;

  @override
  Widget body() {
    _urgentErrorObservable = context.select<CompanyViewModel, ErrorModel>((vm) => vm.urgentError);
    final response = context.select<CompanyViewModel, MyResponse<dynamic, dynamic>>((vm) => vm.response);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || response.status != ResponseStatus.ERROR) return;
      showErrorAlertDialog<void>(response: response);
      context.read<CompanyViewModel>().consumed();
    });

    final failed = context.select<CompanyViewModel, bool>((vm) => vm.state.loadFailed);
    if (!failed) return const Center(child: CircularProgressIndicator());

    final l10n = context.l10n;
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSizer.sp24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_outlined, size: AppSizer.sp48, color: CustomColors.iconDefault),
            SizedBox(height: AppSizer.sp12),
            Text(l10n.companyLoadFailed, textAlign: TextAlign.center),
            SizedBox(height: AppSizer.sp16),
            OutlinedButton(
              onPressed: () => context.read<CompanyViewModel>().load(),
              child: Text(l10n.actionRetry),
            ),
          ],
        ),
      ),
    );
  }
}
