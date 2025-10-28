part of 'user_form_bloc.dart';

abstract class UserFormEvent extends Equatable {
  const UserFormEvent();

  @override
  List<Object> get props => [];
}

class LoadUser extends UserFormEvent {}

class NameChanged extends UserFormEvent {
  final String name;

  const NameChanged(this.name);

  @override
  List<Object> get props => [name];
}

class AgeChanged extends UserFormEvent {
  final String age;

  const AgeChanged(this.age);

  @override
  List<Object> get props => [age];
}

class SubmitUser extends UserFormEvent {}

class ResetForm extends UserFormEvent {}