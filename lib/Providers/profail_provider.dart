import 'package:flutter/material.dart';
import 'package:trail_a/Models/profail_model.dart';
import 'package:trail_a/Services/user_profail_Services.dart';

class ProfailProvider extends ChangeNotifier {
  User? user;
  Future<void> GetUserData() async {
    user = await UserProfailServices.GetUser();
    notifyListeners();
  }

  Future<void> UpdateUserData({
    required String name,
    required String email,
    required String phone,
  }) async {
    user = await UserProfailServices.PutRequest(
      email: email,
      name: name,
      phone: phone,
    );
    notifyListeners();
  }
}
