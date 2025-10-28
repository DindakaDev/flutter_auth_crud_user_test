import 'dart:ui';

import 'package:auth_crud_user/app/di/injector.dart';
import 'package:auth_crud_user/domain/entities/login_response.dart';
import 'package:auth_crud_user/domain/usecases/login/login_user_use_case.dart';
import 'package:stacked/stacked.dart';
import '../../../core/app_strings.dart';

class LoginViewModel extends BaseViewModel {
  final LoginUserUseCase _loginUser = sl<LoginUserUseCase>();

  // Variables reactivas
  String _email = '';
  String _password = '';
  String _errorMessage = '';
  LoginResponse? _loginData;

  // Getters
  String get email => _email;
  String get password => _password;
  String get errorMessage => _errorMessage;
  LoginResponse? get loginData => _loginData;
  bool get hasError => _errorMessage.isNotEmpty;
  bool get canSubmit => _email.isNotEmpty && _password.isNotEmpty;

  // Setters que notifican a la UI
  void setEmail(String value) {
    _email = value;
    _clearError();
    notifyListeners();
  }

  void setPassword(String value) {
    _password = value;
    _clearError();
    notifyListeners();
  }

  void _clearError() {
    if (_errorMessage.isNotEmpty) {
      _errorMessage = '';
      notifyListeners();
    }
  }

  bool get isEmailValid {
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return regex.hasMatch(_email);
  }

  bool get isFormValid {
    if (_email.isEmpty || _password.isEmpty) {
      _errorMessage = AppStrings.authFillAllFields;
      notifyListeners();
      return false;
    }

    if (!isEmailValid) {
      _errorMessage = AppStrings.authEmailError;
      notifyListeners();
      return false;
    }

    return true;
  }

  // Método de login
  Future<void> login(VoidCallback onNavigate) async {
    if (!isFormValid) return;
    _clearError();
    setBusy(true);

    try {
      final result = await _loginUser(_email, _password);
      _loginData = result;
      onNavigate();
    } catch (e) {
      _errorMessage = _parseError(e);
      notifyListeners();
    } finally {
      setBusy(false);
    }
  }

  String _parseError(dynamic error) {
    if (error is String) return error;

    if (error.toString().contains('network') ||
        error.toString().contains('socket')) {
      return 'Error de conexión';
    }

    if (error.toString().contains('timeout')) {
      return 'Tiempo de espera agotado';
    }

    return error.toString();
  }

  void clearForm() {
    _email = '';
    _password = '';
    _errorMessage = '';
    _loginData = null;
    notifyListeners();
  }

  void logout() {
    _loginData = null;
    _email = '';
    _password = '';
    notifyListeners();
  }
}
