import 'package:auth_crud_user/app/widgets/custom_field.dart';
import 'package:auth_crud_user/core/app_strings.dart';
import 'package:flutter/material.dart';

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
    return Scaffold(
      appBar: AppBar(
        title: Text(
          id == null ? AppStrings.usersAddTitle : AppStrings.usersEditTitle,
        ),
      ),
      body: _buildBody(context),
    );
  }

  Widget? _buildBody(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      child: _loginForm(context),
    );
  }

  Widget _loginForm(BuildContext context) {
    return Form(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomField(
            label: AppStrings.usersNameLabel,
            hint: AppStrings.usersNameHint,
          ),
          CustomField(
            label: AppStrings.usersAgeLabel,
            hint: AppStrings.usersAgeHint,
            keyboardType: TextInputType.number,
          ),
          SizedBox(height: 20.0),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {},
              child: Text(AppStrings.commonSave),
            ),
          ),
        ],
      ),
    );
  }
}
