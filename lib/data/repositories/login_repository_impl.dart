import 'package:auth_crud_user/data/models/authorization_data.dart';
import 'package:auth_crud_user/domain/entities/login_response.dart';
import 'package:auth_crud_user/domain/repositories/login_repository.dart';

import '../sources/fake_login_api.dart';

class LoginRepositoryImpl implements LoginRepository {
  final FakeLoginApi api;

  LoginRepositoryImpl(this.api);

  @override
  Future<LoginResponse> login(String email, String password) async {
    try {
      final resp = await api.login(email, password);
      saveToken(resp.token);
      return resp;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> saveToken(String token) {
    authorization.token = token;
    return Future.value();
  }
}
