import '../model/network/my_response.dart';
import '../service/auth_services.dart';

class AuthRepository {
  AuthRepository({AuthServices? services})
      : _services = services ?? AuthServices();

  final AuthServices _services;

  Future<MyResponse<void, dynamic>> signOut() async {
    final res = await _services.signOut();
    if (res.status != ResponseStatus.COMPLETE) return MyResponse.error(res.error);
    return MyResponse.complete(null);
  }
}
