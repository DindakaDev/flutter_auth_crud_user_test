import 'package:auth_crud_user/core/app_strings.dart';
import 'package:auth_crud_user/presentation/users/add_edit/bloc/user_form_bloc.dart';
import 'package:auth_crud_user/presentation/users/list/bloc/user_list_bloc.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

class UserAddEditScreen extends StatelessWidget {
  //Route Add User
  static const routeAdd = '/add';
  static const nameAdd = 'addUser';

  //Route Edit User
  static const routeEdit = '/edit/:id';
  static const nameEdit = 'edit';

  final String? id;
  
  const UserAddEditScreen({super.key, this.id});

  @override
  Widget build(BuildContext context) {
     return BlocProvider(
      create: (context) => GetIt.I<UserFormBloc>(param1: id)..add(LoadUser()),
      child: Scaffold(
        appBar: AppBar(
          title: Text(id == null ? AppStrings.usersAddTitle : AppStrings.usersEditTitle),
        ),
        body: const _UserForm(),
      ),
    );
  }
}

class _UserForm extends StatelessWidget {
  const _UserForm();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UserFormBloc, UserFormState>(
      listener: (context, state) {
        if (state is UserFormSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(AppStrings.usersSavedSuccess)),
          );
          Navigator.of(context).pop();
          
          // Actualizar la lista de usuarios
          context.read<UserListBloc>().add(RefreshUsers());
        }
        
        if (state is UserFormError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: _buildForm(context, state),
        );
      },
    );
  }

  Widget _buildForm(BuildContext context, UserFormState state) {
    if (state is UserFormLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Form(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(
            decoration: InputDecoration(
              labelText: AppStrings.usersNameLabel,
              hintText: AppStrings.usersNameHint,
              border: OutlineInputBorder(),
            ),
            onChanged: (value) {
              context.read<UserFormBloc>().add(NameChanged(value));
            },
            initialValue: state is UserFormLoaded ? state.name : '',
          ),
          const SizedBox(height: 16),
          TextFormField(
            decoration: InputDecoration(
              labelText: AppStrings.usersAgeLabel,
              hintText: AppStrings.usersAgeHint,
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
            onChanged: (value) {
              context.read<UserFormBloc>().add(AgeChanged(value));
            },
            initialValue: state is UserFormLoaded ? state.age : '',
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: state is UserFormLoaded && 
                        state.name.isNotEmpty && 
                        state.age.isNotEmpty &&
                        state is! UserFormSubmitting
                  ? () {
                      context.read<UserFormBloc>().add(SubmitUser());
                    }
                  : null,
              child: state is UserFormSubmitting
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : Text(AppStrings.commonSave),
            ),
          ),
        ],
      ),
    );
  }
}