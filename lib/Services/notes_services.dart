import 'package:dio/dio.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:trail_a/Models/nites_model.dart';

class NotesServices {
  static Dio dio = Dio();
  static Future<NitesModel> GetAll() async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? tok = await pref.getString("token");

      Response response = await dio.get(
        "https://notesapiapp.runasp.net/api/Notes",
        options: Options(headers: {"Authorization": "Bearer $tok"}),
      );
      return NitesModel.fromjson(response.data);
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("Error In getAll ${other.toString()}");
    }
  }

  static Future<void> Postrquest({
    required String title,
    required String description,
  }) async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? tok = await pref.getString("token");

      await dio.post(
        "https://notesapiapp.runasp.net/api/Notes",
                data: {"title": title, "description": description},

        options: Options(headers: {"Authorization": "Bearer $tok"}),
      );
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("Error In getAll ${other.toString()}");
    }
  }

  static Future<void> Deleterquest({required int id}) async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? tok = await pref.getString("token");

      await dio.delete(
        "https://notesapiapp.runasp.net/api/Notes/$id",
        options: Options(headers: {"Authorization": "Bearer $tok"}),
      );
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("Error In getAll ${other.toString()}");
    }
  }
}
