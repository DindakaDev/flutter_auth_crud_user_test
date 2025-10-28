import 'package:auth_crud_user/domain/entities/user_data.dart';
import 'package:auth_crud_user/domain/usecases/users/create_user_use_case.dart';
import 'package:auth_crud_user/domain/usecases/users/get_user_use_case.dart';
import 'package:auth_crud_user/domain/usecases/users/update_user_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'user_form_event.dart';
part 'user_form_state.dart';

class UserFormBloc extends Bloc<UserFormEvent, UserFormState> {
  final GetUserUseCase getUserUseCase;
  final CreateUserUseCase createUserUseCase;
  final UpdateUserUseCase updateUserUseCase;
  final String? userId;

  UserFormBloc({
    required this.getUserUseCase,
    required this.createUserUseCase,
    required this.updateUserUseCase,
    this.userId,
  }) : super(UserFormInitial()) {
    on<LoadUser>(_onLoadUser);
    on<NameChanged>(_onNameChanged);
    on<AgeChanged>(_onAgeChanged);
    on<SubmitUser>(_onSubmitUser);
    on<ResetForm>(_onResetForm);
  }

  Future<void> _onLoadUser(LoadUser event, Emitter<UserFormState> emit) async {
    if (userId != null) {
      emit(UserFormLoading());
      try {
        final user = await getUserUseCase(userId!);
        emit(UserFormLoaded(
          user: user,
          name: user.name,
          age: user.age.toString(),
        ));
      } catch (e) {
        emit(UserFormError(message: 'Error al cargar usuario: $e'));
      }
    } else {
      emit(UserFormInitial());
    }
  }

  void _onNameChanged(NameChanged event, Emitter<UserFormState> emit) {
    final currentState = state;
    if (currentState is UserFormLoaded) {
      emit(currentState.copyWith(name: event.name));
    } else if (currentState is UserFormInitial) {
      emit(UserFormLoaded(name: event.name, age: ''));
    }
  }

  void _onAgeChanged(AgeChanged event, Emitter<UserFormState> emit) {
    final currentState = state;
    if (currentState is UserFormLoaded) {
      emit(currentState.copyWith(age: event.age));
    } else if (currentState is UserFormInitial) {
      emit(UserFormLoaded(name: '', age: event.age));
    }
  }

  Future<void> _onSubmitUser(SubmitUser event, Emitter<UserFormState> emit) async {
    final currentState = state;
    if (currentState is UserFormLoaded) {
      // Validaciones
      if (currentState.name.isEmpty) {
        emit(UserFormError(message: 'El nombre es requerido'));
        emit(currentState);
        return;
      }

      if (currentState.age.isEmpty) {
        emit(UserFormError(message: 'La edad es requerida'));
        emit(currentState);
        return;
      }

      final age = int.tryParse(currentState.age);
      if (age == null || age <= 0) {
        emit(UserFormError(message: 'La edad debe ser un número válido'));
        emit(currentState);
        return;
      }

      emit(UserFormSubmitting());

      try {
        UserData user;
        if (userId != null) {
          user = UserData(
            id: userId!,
            name: currentState.name,
            age: age,
            createdAt: currentState.user!.createdAt,
            updatedAt: DateTime.now(),
          );
          await updateUserUseCase(user);
        } else {
          user = UserData(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            name: currentState.name,
            age: age,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          );
          await createUserUseCase(user);
        }
        emit(UserFormSuccess(user: user));
      } catch (e) {
        emit(UserFormError(message: 'Error al guardar usuario: $e'));
        emit(currentState);
      }
    }
  }

  void _onResetForm(ResetForm event, Emitter<UserFormState> emit) {
    emit(UserFormInitial());
  }
}