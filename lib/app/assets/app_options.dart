import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../viewmodel/auth/auth_view_model.dart';
import '../viewmodel/dashboard/dashboard_view_model.dart';

/// Every app-wide ViewModel, registered once above `MaterialApp`.
///
/// Register each VM type once only. When a VM needs another VM, inject a
/// callback that resolves it lazily, e.g.
/// `create: (context) => FooViewModel(logout: () => context.read<AuthViewModel>().logout())`.
List<SingleChildWidget> providerAssets() => [
      ChangeNotifierProvider(create: (_) => AuthViewModel()),
      ChangeNotifierProvider(create: (_) => DashboardViewModel()),
    ];
