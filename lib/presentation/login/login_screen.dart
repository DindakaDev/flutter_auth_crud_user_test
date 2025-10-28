import 'package:auth_crud_user/app/di/injector.dart';
import 'package:auth_crud_user/app/widgets/custom_field.dart';
import 'package:auth_crud_user/core/app_strings.dart';
import 'package:auth_crud_user/presentation/login/bloc/login_bloc.dart';
import 'package:auth_crud_user/presentation/login/widgets/password_field.dart';
import 'package:auth_crud_user/presentation/users/list/user_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatelessWidget {
  static const route = '/login';
  static const name = 'login';

  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<LoginBloc>(),
      child: Scaffold(
        backgroundColor: Theme.of(context).primaryColor,
        body: _buildBody(context),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return SafeArea(
      minimum: const EdgeInsets.only(top: 50),
      child: _loginForm(context),
    );
  }

  Widget _loginForm(BuildContext context) {
    return BlocListener<LoginBloc, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          context.go(UserListScreen.route);
        }

        if (state is LoginError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        }
      },
      child: Container(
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
              _EmailField(),
              const SizedBox(height: 16.0),
              _PasswordField(),
              const SizedBox(height: 20.0),
              _LoginButton(),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmailField extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      builder: (context, state) {
        return CustomField(
          label: AppStrings.authEmailLabel,
          hint: AppStrings.authEmailHint,
          keyboardType: TextInputType.emailAddress,
          onChanged: (email) {
            context.read<LoginBloc>().add(LoginEmailChanged(email));
          },
          errorText: state is LoginError && state.message.contains('email')
              ? state.message
              : null,
        );
      },
    );
  }
}

class _PasswordField extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      builder: (context, state) {
        return PasswordField(
          label: AppStrings.authPasswordLabel,
          hint: AppStrings.authPasswordHint,
          onChanged: (password) {
            context.read<LoginBloc>().add(LoginPasswordChanged(password));
          },
          errorText: state is LoginError && state.message.contains('password')
              ? state.message
              : null,
        );
      },
    );
  }
}

class _LoginButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      builder: (context, state) {
        final isLoading = state is LoginLoading;
        final bloc = context.read<LoginBloc>();

        return SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: isLoading
                ? null
                : () {
                    bloc.add(LoginSubmitted());
                  },
            child: isLoading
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
      },
    );
  }
}
