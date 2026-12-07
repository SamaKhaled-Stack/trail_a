import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trail_a/Models/auth_model.dart';

class AuthServices {
  static Dio dio = Dio();
  static Future<AuthModel> ShgnUprequest({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://notesapiapp.runasp.net/api/Auth/register",
        data: {
          "name": name,
          "email": email,
          "password": password,
          "phone": phone,
        },
      );

      return AuthModel.fromjson(response.data);
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("Error in SignUp ${other.toString()}");
    }
  }

  static Future<AuthModel> Loginrequest({
    required String email,

    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://notesapiapp.runasp.net/api/Auth/Login",
        data: {"email": email, "password": password},
      );
      AuthModel model = AuthModel.fromjson(response.data);
      if (model.status) {
        SharedPreferences pref = await SharedPreferences.getInstance();
        await pref.setString("token", model.data!["token"]);
      }
      return model;
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("Error in SignUp ${other.toString()}");
    }
  }
}
