import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trail_a/Providers/notise_provider.dart';

class Add extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final object = context.read<NotiseProvider>();
    final title = TextEditingController();
    final Descreption = TextEditingController();
    return Column(
      mainAxisSize: .min,
      children: [
        Row(
          children: [
            SizedBox(width: 40),
            Text("Add New Note"),
            SizedBox(width: 40),
            IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.backspace_sharp),
            ),
          ],
        ),
        SizedBox(height: 10),
        TextField(
          controller: title,
          decoration: InputDecoration(
            labelText: "Title",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
          ),
        ),
        SizedBox(height: 6),
        TextField(
          controller: Descreption,
          decoration: InputDecoration(
            labelText: "Descreption",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
          ),
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                onPressed: () {
                  object.Add(title: title.text, description: Descreption.text);
                },
                child: Text("Add", style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
