import 'package:flutter/material.dart';
import 'package:trail_a/Models/auth_model.dart';
import 'package:trail_a/Services/auth_services.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? authModel;
  Future<bool> SignUp({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    final sign = await AuthServices.ShgnUprequest(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );
    authModel = sign;
    notifyListeners();
    return sign.status;
  }

  Future<bool> Login({required String email, required String password}) async {
    final log = await AuthServices.Loginrequest(
      email: email,

      password: password,
    );
    authModel = log;
    notifyListeners();
    return log.status;
  }
}
