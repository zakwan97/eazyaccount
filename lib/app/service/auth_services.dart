import '../model/network/my_response.dart';
import 'base_services.dart';

class AuthServices extends BaseServices {
  AuthServices({super.client});

  Future<MyResponse<dynamic, dynamic>> signOut() =>
      callAPI((client) => client.auth.signOut());
}
