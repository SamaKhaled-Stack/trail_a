class NitesModel {
  final List<Notes> notes;

  new({required this.notes});

  factory NitesModel.fromjson(Map json) {
    final templist = json["notes"]
        .map<Notes>(
          (item) => Notes(
            id: item["id"],
            title: item["title"],
            description: item["description"],
            date: item["date"],
          ),
        )
        .toList();
    return NitesModel(notes: templist);
  }
}

class Notes {
  final int id;
  final String title;
  final String description;
  final String date;

  new({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
  });
}
