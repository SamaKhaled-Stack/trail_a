import 'package:flutter/material.dart';
import 'package:trail_a/Models/nites_model.dart';
import 'package:trail_a/Services/notes_services.dart';

class NotiseProvider extends ChangeNotifier {
  NitesModel? notise;
  Future<void> GetAll() async {
    notise = await NotesServices.GetAll();
    notifyListeners();
  }

  Future<void> Add({required String title, required String description}) async {
    await NotesServices.Postrquest(description: description, title: title);
    await GetAll();
  }

  Future<void> Delete({required int id}) async {
    await NotesServices.Deleterquest(id: id);
    await GetAll();
  }
}
