import '../../repository/auth_repository.dart';
import '../base_view_model.dart';

/// Simple VM: a couple of fields, so no separate State class.
///
/// Other VMs that need to log out get a `logout` callback injected in
/// `providerAssets()` instead of importing this VM.
class AuthViewModel extends BaseViewModel {
  AuthViewModel({AuthRepository? repository})
      : _repository = repository ?? AuthRepository();

  final AuthRepository _repository;

  bool _isLoggingOut = false;
  bool get isLoggingOut => _isLoggingOut;

  /// Clears the local session. A failure is ignored on purpose: this runs
  /// after a session expired, when the server call is expected to fail.
  Future<void> logout() async {
    if (_isLoggingOut) return;
    _isLoggingOut = true;
    notifyListeners();
    await _repository.signOut();
    _isLoggingOut = false;
    notifyListeners();
  }
}
