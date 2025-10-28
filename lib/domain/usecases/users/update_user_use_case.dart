import 'package:auth_crud_user/domain/entities/user_data.dart';
import 'package:auth_crud_user/domain/repositories/user_repository.dart';

class UpdateUserUseCase {
  final UserRepository repository;

  UpdateUserUseCase(this.repository);

  Future<UserData> call(UserData user) async {
    return await repository.updateUser(user);
  }
}