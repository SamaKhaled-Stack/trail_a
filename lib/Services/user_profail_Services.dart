import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trail_a/Models/profail_model.dart';

class UserProfailServices {
  static Dio dio = Dio();
  static Future<User> GetUser() async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? tok = await pref.getString("token");
      Response response = await dio.get(
        "https://notesapiapp.runasp.net/api/Profile",
        options: Options(headers: {"Authorization": "Bearer $tok"}),
      );
      return User.fromjson(response.data);
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("Error in GetUser Data ${other.toString()}");
    }
  }

  static Future<User> PutRequest({
    required String name,
    required String email,
    required String phone,
  }) async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? tok = await pref.getString("token");
      Response response = await dio.put(
        data: {"name": name, "email": email, "phone": phone},
        "https://notesapiapp.runasp.net/api/Profile",
        options: Options(headers: {"Authorization": "Bearer $tok"}),
      );
      return User.fromjson(response.data);
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("Error in Put Data ${other.toString()}");
    }
  }
}
