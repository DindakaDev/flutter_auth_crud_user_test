import 'dart:ui';

import 'package:auth_crud_user/app/di/injector.dart';
import 'package:auth_crud_user/domain/entities/user_data.dart';
import 'package:auth_crud_user/domain/usecases/users/create_user_use_case.dart';
import 'package:auth_crud_user/domain/usecases/users/get_user_use_case.dart';
import 'package:auth_crud_user/domain/usecases/users/update_user_use_case.dart';
import 'package:stacked/stacked.dart';
import '../../../core/app_strings.dart';

class UserAddEditViewModel extends BaseViewModel {
  final GetUserUseCase _getUserUseCase = sl<GetUserUseCase>();
  final CreateUserUseCase _createUserUseCase  = sl<CreateUserUseCase>();
  final UpdateUserUseCase _updateUserUseCase = sl<UpdateUserUseCase>();
  
  
  final String? userId;

  UserAddEditViewModel({this.userId});

  // Variables reactivas
  UserData? _user;
  String _name = '';
  String _age = '';
  String _errorMessage = '';

  // Getters
  UserData? get user => _user;
  String get name => _name;
  String get age => _age;
  String get errorMessage => _errorMessage;
  bool get hasError => _errorMessage.isNotEmpty;
  bool get isEditing => userId != null;
  bool get canSubmit => _name.isNotEmpty && _age.isNotEmpty && !hasError;
  
  String get screenTitle => isEditing 
      ? AppStrings.usersEditTitle 
      : AppStrings.usersAddTitle;

  // Inicialización
  Future<void> initialize() async {
    if (isEditing) {
      await _loadUser();
    }
  }

  // Cargar usuario para edición
  Future<void> _loadUser() async {
    setBusy(true);
    
    try {
      _user = await _getUserUseCase(userId!);
      _name = _user!.name;
      _age = _user!.age.toString();
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Error al cargar usuario: $e';
      notifyListeners();
    } finally {
      setBusy(false);
    }
  }

  // Setters
  void setName(String value) {
    _name = value.trim();
    _clearError();
    notifyListeners();
  }

  void setAge(String value) {
    _age = value.trim();
    _clearError();
    notifyListeners();
  }

  // Validaciones
  bool get isNameValid => _name.isNotEmpty;
  bool get isAgeValid {
    if (_age.isEmpty) return false;
    final ageValue = int.tryParse(_age);
    return ageValue != null && ageValue > 0;
  }

  // Validar formulario completo
  String? _validateForm() {
    if (!isNameValid) {
      return 'El nombre es requerido';
    }
    
    if (_age.isEmpty) {
      return 'La edad es requerida';
    }

    if (!isAgeValid) {
      return 'La edad debe ser un número válido';
    }

    return null;
  }

  // Enviar formulario
  Future<void> submitForm(VoidCallback onSuccess) async {
    final validationError = _validateForm();
    if (validationError != null) {
      _errorMessage = validationError;
      notifyListeners();
      return;
    }

    setBusy(true);

    try {
      UserData userData;
      final ageValue = int.parse(_age);

      if (isEditing) {
        userData = UserData(
          id: userId!,
          name: _name,
          age: ageValue,
          createdAt: _user!.createdAt,
          updatedAt: DateTime.now(),
        );
        await _updateUserUseCase(userData);
      } else {
        userData = UserData(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: _name,
          age: ageValue,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        await _createUserUseCase(userData);
      }

      onSuccess();

    } catch (e) {
      _errorMessage = 'Error al guardar usuario: $e';
      notifyListeners();
    } finally {
      setBusy(false);
    }
  }

  // Resetear formulario
  void resetForm() {
    _name = '';
    _age = '';
    _errorMessage = '';
    _user = null;
    notifyListeners();
  }

  void _clearError() {
    if (_errorMessage.isNotEmpty) {
      _errorMessage = '';
    }
  }
}