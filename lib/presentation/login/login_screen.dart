import 'package:auth_crud_user/app/widgets/custom_field.dart';
import 'package:auth_crud_user/core/app_strings.dart';
import 'package:auth_crud_user/presentation/login/widgets/password_field.dart';
import 'package:auth_crud_user/presentation/users/user_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatelessWidget {
  static const route = '/login';
  static const name = 'login';
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Theme.of(context).primaryColor, body: _buildBody(context));
  }

  Widget? _buildBody(BuildContext context) {
    return SafeArea(
      minimum: EdgeInsets.only(top: 50),
      child: _loginForm(context),
    );
  }

  Widget _loginForm(BuildContext context) {
    return Container(
      height: double.infinity,
      margin: EdgeInsets.only(top: 120.0),
      padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 40.0),      
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),      
        ),
        color: Colors.white
      ),
      child: Form(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppStrings.authLoginTitle,
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 30),
            ),
            SizedBox(height: 20.0),
            CustomField(
              label: AppStrings.authEmailLabel,
              hint: AppStrings.authEmailHint,
            ),
            PasswordField(
              label: AppStrings.authPasswordLabel,
              hint: AppStrings.authPasswordHint
            ),
            SizedBox(height: 20.0),
            SizedBox(
              width: double.infinity,
              child: FilledButton(onPressed: () {
                context.go(UserListScreen.route);
              }, child: Text(AppStrings.authButtonEnter)),
            ),
          ],
        ),
      ),
    );
  }
}
