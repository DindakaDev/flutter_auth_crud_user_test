import 'package:auth_crud_user/domain/entities/login_response.dart';

abstract class LoginRepository {
  Future<LoginResponse> login(String email, String password);
  Future<void> saveToken(String token);
}
