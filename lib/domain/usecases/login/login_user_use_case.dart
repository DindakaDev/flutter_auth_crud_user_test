
import 'package:auth_crud_user/domain/entities/login_response.dart';
import 'package:auth_crud_user/domain/repositories/login_repository.dart';

class LoginUserUseCase {
  final LoginRepository repository;

  LoginUserUseCase(this.repository);

  Future<LoginResponse> call(String email, String password) {
    return repository.login(email, password);
  }
}