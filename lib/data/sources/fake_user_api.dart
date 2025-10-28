import 'package:auth_crud_user/domain/entities/user_data.dart';

import '../../../../core/errors/error_mapper.dart';

class FakeUserApi {
  final List<UserData> _users = [
  ];
  int _nextId = 1;

  Future<void> _simulateNetworkDelay() async {
    await Future.delayed(const Duration(milliseconds: 800));
    
    final random = DateTime.now().millisecond;
    if (random % 7 == 0) {
      throw ErrorMapper.fromStatusCode(500, message: 'Servicio no disponible temporalmente');
    }
  }

  Future<List<UserData>> getUsers() async {  
    if(_users.isNotEmpty) {
      return List.from(_users);
    }
    await _simulateNetworkDelay();
    
    if (_users.isEmpty || DateTime.now().second % 10 == 0) {
      return [];
    }
    
    return List.from(_users);
  }

  Future<UserData> getUser(String id) async {
    await _simulateNetworkDelay();

    final user = _users.firstWhere(
      (user) => user.id == id,
      orElse: () => throw ErrorMapper.fromStatusCode(404, message: 'Usuario no encontrado'),
    );
    
    return user;
  }

  Future<UserData> createUser(UserData user) async {
    await _simulateNetworkDelay();

    final newUser = UserData(
      id: _nextId.toString(),
      name: user.name,
      age: user.age,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    
    _users.add(newUser);
    _nextId++;
    
    return newUser;
  }

  Future<UserData> updateUser(UserData user) async {
    await _simulateNetworkDelay();

    final index = _users.indexWhere((u) => u.id == user.id);
    if (index == -1) {
      throw ErrorMapper.fromStatusCode(404, message: 'Usuario no encontrado para actualizar');
    }

    final updatedUser = UserData(
      id: user.id,
      name: user.name,
      age: user.age,
      createdAt: _users[index].createdAt,
      updatedAt: DateTime.now(),
    );
    
    _users[index] = updatedUser;
    return updatedUser;
  }

  Future<void> deleteUser(String id) async {
    await _simulateNetworkDelay();

    final index = _users.indexWhere((user) => user.id == id);
    if (index == -1) {
      throw ErrorMapper.fromStatusCode(404, message: 'Usuario no encontrado para eliminar');
    }

    _users.removeAt(index);
  }
}