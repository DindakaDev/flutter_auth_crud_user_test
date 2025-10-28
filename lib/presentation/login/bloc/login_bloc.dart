import 'package:auth_crud_user/core/app_strings.dart';
import 'package:auth_crud_user/domain/entities/login_response.dart';
import 'package:auth_crud_user/domain/usecases/login/login_user_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUserUseCase loginUser;

  LoginBloc(this.loginUser) : super(LoginInitial()) {
    on<LoginEmailChanged>(_onEmailChanged);
    on<LoginPasswordChanged>(_onPasswordChanged);
    on<LoginSubmitted>(_onSubmitted);
    on<LoginRequested>(_onLoginRequested);
  }

  String _email = '';
  String _password = '';

  void _onEmailChanged(LoginEmailChanged event, Emitter<LoginState> emit) {
    _email = event.email;
    emit(LoginInitial());
  }

  void _onPasswordChanged(
    LoginPasswordChanged event,
    Emitter<LoginState> emit,
  ) {
    _password = event.password;
    emit(LoginInitial());
  }

  void _onSubmitted(LoginSubmitted event, Emitter<LoginState> emit) {
    if (_email.isEmpty || _password.isEmpty) {
      emit(LoginError(AppStrings.authFillAllFields));
      return;
    }
    if(!isValidEmail(_email)){
      emit(LoginError(AppStrings.authEmailError));
      return;
    }
    add(LoginRequested(email: _email, password: _password));
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoading());
    try {
      final loginData = await loginUser(event.email, event.password);
      emit(LoginSuccess(loginData));
    } catch (e) {
      emit(LoginError(e.toString()));
    }
  }

  bool isValidEmail(String email) {
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return regex.hasMatch(email);
  }
}
