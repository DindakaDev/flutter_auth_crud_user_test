import 'package:auth_crud_user/app/widgets/custom_field.dart';
import 'package:auth_crud_user/core/app_strings.dart';
import 'package:auth_crud_user/presentation/login/widgets/password_field.dart';
import 'package:auth_crud_user/presentation/users/list/user_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:stacked/stacked.dart';
import 'login_viewmodel.dart';

class LoginScreen extends StatelessWidget {
  static const route = '/login';
  static const name = 'login';

  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<LoginViewModel>.nonReactive(
      viewModelBuilder: () => LoginViewModel(),
      builder: (context, model, child) {
        return Scaffold(
          backgroundColor: Theme.of(context).primaryColor,
          body: _buildBody(context, model),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, LoginViewModel model) {
    return SafeArea(
      minimum: const EdgeInsets.only(top: 50),
      child: _loginForm(context, model),
    );
  }

  Widget _loginForm(BuildContext context, LoginViewModel model) {
    return Container(
      height: double.infinity,
      margin: const EdgeInsets.only(top: 120.0),
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 40.0),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),
        color: Colors.white,
      ),
      child: Form(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppStrings.authLoginTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 30,
              ),
            ),
            const SizedBox(height: 20.0),
            _EmailField(model: model),
            const SizedBox(height: 16.0),
            _PasswordField(model: model),
            const SizedBox(height: 20.0),
            _LoginButton(model: model),
          ],
        ),
      ),
    );
  }
}

class _EmailField extends ViewModelWidget<LoginViewModel> {
  const _EmailField({required this.model});

  final LoginViewModel model;

  @override
  Widget build(BuildContext context, LoginViewModel model) {
    return CustomField(
      label: AppStrings.authEmailLabel,
      hint: AppStrings.authEmailHint,
      keyboardType: TextInputType.emailAddress,
      onChanged: model.setEmail,
      errorText: model.hasError && model.errorMessage.contains('email')
          ? model.errorMessage
          : null,
    );
  }
}

class _PasswordField extends ViewModelWidget<LoginViewModel> {
  const _PasswordField({required this.model});

  final LoginViewModel model;

  @override
  Widget build(BuildContext context, LoginViewModel model) {
    return PasswordField(
      label: AppStrings.authPasswordLabel,
      hint: AppStrings.authPasswordHint,
      onChanged: model.setPassword,
      errorText: model.hasError && model.errorMessage.contains('password')
          ? model.errorMessage
          : null,
    );
  }
}

class _LoginButton extends ViewModelWidget<LoginViewModel> {
  const _LoginButton({required this.model});

  final LoginViewModel model;

  @override
  Widget build(BuildContext context, LoginViewModel model) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: model.isBusy || !model.canSubmit ? null : (){
          model.login((){
            context.goNamed(UserListScreen.name);
          });
        },
        child: model.isBusy
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(AppStrings.authButtonEnter),
      ),
    );
  }
}