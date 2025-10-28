import 'package:auth_crud_user/domain/entities/user_data.dart';
import 'package:auth_crud_user/domain/usecases/users/delete_user_use_case.dart';
import 'package:auth_crud_user/domain/usecases/users/get_users_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'user_list_event.dart';
part 'user_list_state.dart';

class UserListBloc extends Bloc<UserListEvent, UserListState> {
  final GetUsersUseCase getUsersUseCase;
  final DeleteUserUseCase deleteUserUseCase;

  UserListBloc({
    required this.getUsersUseCase,
    required this.deleteUserUseCase,
  }) : super(UserListInitial()) {
    on<LoadUsers>(_onLoadUsers);
    on<DeleteUser>(_onDeleteUser);
    on<RefreshUsers>(_onRefreshUsers);
  }

  Future<void> _onLoadUsers(LoadUsers event, Emitter<UserListState> emit) async {
    emit(UserListLoading());
    try {
      final users = await getUsersUseCase();
      if (users.isEmpty) {
        emit(UserListEmpty());
      } else {
        emit(UserListLoaded(users: users));
      }
    } catch (e) {
      emit(UserListError(message: 'Error al cargar usuarios: $e'));
    }
  }

  Future<void> _onDeleteUser(DeleteUser event, Emitter<UserListState> emit) async {
    final currentState = state;
    if (currentState is UserListLoaded) {
      try {
        await deleteUserUseCase(event.userId);
        final updatedUsers = currentState.users.where((user) => user.id != event.userId).toList();
        
        if (updatedUsers.isEmpty) {
          emit(UserListEmpty());
        } else {
          emit(UserListLoaded(users: updatedUsers));
        }
      } catch (e) {
        emit(UserListError(message: 'Error al eliminar usuario: $e'));
        // Restaurar estado anterior después de un error
        emit(currentState);
      }
    }
  }

  Future<void> _onRefreshUsers(RefreshUsers event, Emitter<UserListState> emit) async {
    final currentState = state;
    if (currentState is UserListLoaded) {
      emit(UserListLoading());
    }
    add(LoadUsers());
  }
}