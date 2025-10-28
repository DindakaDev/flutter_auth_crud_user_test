import 'package:auth_crud_user/core/errors/error_mapper.dart';
import 'package:auth_crud_user/data/sources/fake_user_api.dart';
import 'package:auth_crud_user/domain/entities/user_data.dart';
import 'package:auth_crud_user/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final FakeUserApi fakeUserApi;

  UserRepositoryImpl(this.fakeUserApi);

  @override
  Future<List<UserData>> getUsers() async {
    try {
      final users = await fakeUserApi.getUsers();
      return users;
    } catch (e) {
      throw ErrorMapper.fromException(e);
    }
  }

  @override
  Future<UserData> getUser(String id) async {
    try {
      final user = await fakeUserApi.getUser(id);
      return user;
    } catch (e) {
      throw ErrorMapper.fromException(e);
    }
  }

  @override
  Future<UserData> createUser(UserData user) async {
    try {
      final createdUser = await fakeUserApi.createUser(user);
      return user;
    } catch (e) {
      throw ErrorMapper.fromException(e);
    }
  }

  @override
  Future<UserData> updateUser(UserData user) async {
    try {
      final updatedUser = await fakeUserApi.updateUser(user);
      return user;
    } catch (e) {
      throw ErrorMapper.fromException(e);
    }
  }

  @override
  Future<void> deleteUser(String id) async {
    try {
      await fakeUserApi.deleteUser(id);
    } catch (e) {
      throw ErrorMapper.fromException(e);
    }
  }
}