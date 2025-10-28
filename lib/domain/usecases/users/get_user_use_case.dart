import 'package:auth_crud_user/domain/entities/user_data.dart';
import 'package:auth_crud_user/domain/repositories/user_repository.dart';

class GetUserUseCase {
  final UserRepository repository;

  GetUserUseCase(this.repository);

  Future<UserData> call(String id) async {
    return await repository.getUser(id);
  }
}