import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trail_a/Models/nites_model.dart';
import 'package:trail_a/Providers/notise_provider.dart';

class CustomNotes extends StatelessWidget {
  final Notes nots;

  const new({super.key, required this.nots});

  @override
  Widget build(BuildContext context) {
    final object = context.read<NotiseProvider>();
    return Card(
      elevation: 10,
      child: Container(
        width: double.infinity,
        height: 150,
        child: Column(
          children: [
            Text(nots.title),
            Row(
              children: [
                Text(nots.description),
                SizedBox(width: 300),
                IconButton(
                  onPressed: () async {
                    await object.Delete(id: nots.id);
                  },
                  icon: Icon(Icons.delete, color: Colors.red),
                ),
              ],
            ),
            SizedBox(height: 30),
            Row(children: [Icon(Icons.event), Text(nots.date)]),
          ],
        ),
      ),
    );
  }
}
