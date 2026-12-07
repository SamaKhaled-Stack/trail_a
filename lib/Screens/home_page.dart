import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trail_a/Providers/notise_provider.dart';
import 'package:trail_a/Screens/add.dart';
import 'package:trail_a/Screens/user_profail.dart';
import 'package:trail_a/Widgets/custom_notes.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: .centerDocked,
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(30),
        ),
        backgroundColor: Colors.teal,
        onPressed: () {
          showModalBottomSheet(context: context, builder: (context) => Add());
        },
        child: Icon(Icons.add, color: Colors.white),
      ),
      appBar: AppBar(),
      backgroundColor: Colors.teal,
      body: Column(
        children: [
          Row(
            children: [
              Icon(Icons.checklist_outlined, color: Colors.white, size: 75),
              Text("Notes", style: TextStyle(color: Colors.white)),
              SizedBox(width: 1100),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => UserProfail()),
                  );
                },
                icon: Icon(Icons.person, color: Colors.white),
              ),
            ],
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white,
            ),
            width: 500,
            height: 500,
            child: Consumer<NotiseProvider>(
              builder: (context, value, child) {
                final data = value.notise?.notes;
                if (data == null) {
                  value.GetAll();
                  return Center(child: CircularProgressIndicator());
                } else {
                  return Expanded(
                    child: ListView.builder(
                      itemBuilder: (context, index) =>
                          CustomNotes(nots: data[index]),
                      itemCount: data.length,
                    ),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
