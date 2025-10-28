import 'package:auth_crud_user/domain/entities/user_data.dart';

abstract class UserRepository {
  Future<List<UserData>> getUsers();
  Future<UserData> getUser(String id);
  Future<UserData> createUser(UserData user);
  Future<UserData> updateUser(UserData user);
  Future<void> deleteUser(String id);
}