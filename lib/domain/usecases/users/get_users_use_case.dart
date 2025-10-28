import 'package:auth_crud_user/domain/entities/user_data.dart';
import 'package:auth_crud_user/domain/repositories/user_repository.dart';

class GetUsersUseCase {
  final UserRepository repository;

  GetUsersUseCase(this.repository);

  Future<List<UserData>> call() async {
    return await repository.getUsers();
  }
}