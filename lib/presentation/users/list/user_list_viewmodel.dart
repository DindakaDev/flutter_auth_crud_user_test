import 'package:auth_crud_user/app/di/injector.dart';
import 'package:auth_crud_user/domain/entities/user_data.dart';
import 'package:auth_crud_user/domain/usecases/users/delete_user_use_case.dart';
import 'package:auth_crud_user/domain/usecases/users/get_users_use_case.dart';
import 'package:stacked/stacked.dart';

class UserListViewModel extends BaseViewModel {
  final GetUsersUseCase _getUsersUseCase = sl<GetUsersUseCase>();
  final DeleteUserUseCase _deleteUserUseCase = sl<DeleteUserUseCase>();


  // Variables reactivas
  List<UserData> _users = [];
  String _errorMessage = '';
  bool _hasError = false;
  bool _isEmpty = false;

  // Getters
  List<UserData> get users => _users;
  String get errorMessage => _errorMessage;
  bool get hasError => _hasError;
  bool get isEmpty => _isEmpty;
  bool get hasUsers => _users.isNotEmpty && !_hasError && !_isEmpty;

  // Inicialización
  Future<void> initialize() async {
    await loadUsers();
  }

  // Cargar usuarios
  Future<void> loadUsers() async {
    setBusy(true);
    _clearError();
    
    try {
      final usersList = await _getUsersUseCase();
      _users = usersList;
      _isEmpty = usersList.isEmpty;
      _hasError = false;
      notifyListeners();
    } catch (e) {
      _hasError = true;
      _errorMessage = 'Error al cargar usuarios: $e';
      notifyListeners();
    } finally {
      setBusy(false);
    }
  }

  // Refrescar usuarios
  Future<void> refreshUsers() async {
    await loadUsers();
  }

  // Eliminar usuario
  Future<void> deleteUser(String userId) async {
    setBusy(true);
    
    try {
      await _deleteUserUseCase(userId);
      // Actualizar lista localmente
      _users = _users.where((user) => user.id != userId).toList();
      _isEmpty = _users.isEmpty;
      notifyListeners();
    } catch (e) {
      _hasError = true;
      _errorMessage = 'Error al eliminar usuario: $e';
      notifyListeners();
    } finally {
      setBusy(false);
    }
  }

  void _clearError() {
    if (_hasError) {
      _hasError = false;
      _errorMessage = '';
    }
  }
}