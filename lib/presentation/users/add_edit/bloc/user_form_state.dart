part of 'user_form_bloc.dart';

abstract class UserFormState extends Equatable {
  const UserFormState();

  @override
  List<Object> get props => [];
}

class UserFormInitial extends UserFormState {}

class UserFormLoading extends UserFormState {}

class UserFormLoaded extends UserFormState {
  final UserData? user;
  final String name;
  final String age;

  const UserFormLoaded({
    this.user,
    required this.name,
    required this.age,
  });

  UserFormLoaded copyWith({
    UserData? user,
    String? name,
    String? age,
  }) {
    return UserFormLoaded(
      user: user ?? this.user,
      name: name ?? this.name,
      age: age ?? this.age,
    );
  }

  @override
  List<Object> get props => [name, age, user ?? ''];
}

class UserFormSubmitting extends UserFormState {}

class UserFormSuccess extends UserFormState {
  final UserData user;

  const UserFormSuccess({required this.user});

  @override
  List<Object> get props => [user];
}

class UserFormError extends UserFormState {
  final String message;

  const UserFormError({required this.message});

  @override
  List<Object> get props => [message];
}