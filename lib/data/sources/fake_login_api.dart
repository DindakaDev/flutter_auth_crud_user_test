import 'dart:async';

import 'package:auth_crud_user/core/errors/error_mapper.dart';
import 'package:auth_crud_user/domain/entities/login_response.dart';

class FakeLoginApi {
  Future<LoginResponse> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));

    if (email == "valid@gmail.com" && password == "1234") {
      return LoginResponse(token: "Bearer 123123jnin=");
    } else {
      throw ErrorMapper.fromStatusCode(404, message: "Usuario no encontrado");
    }
  }
}
