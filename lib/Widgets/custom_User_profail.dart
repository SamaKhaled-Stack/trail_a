import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trail_a/Models/profail_model.dart';
import 'package:trail_a/Providers/profail_provider.dart';

class CustomUserProfail extends StatelessWidget {
  final User user;

  const new({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final object = context.read<ProfailProvider>();
    final name = TextEditingController(text: user.name);
    final email = TextEditingController(text: user.email);
    final phone = TextEditingController(text: user.phone);
    return Column(
      children: [
        Icon(
          Icons.account_circle,
          size: 150,
          color: const Color.fromARGB(255, 6, 17, 140),
        ),
        TextField(
          onChanged: (value) {
            value = name.text;
          },
          controller: name,
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.person),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
          ),
        ),

        SizedBox(height: 10),
        TextField(
          onChanged: (value) {
            value = email.text;
          },
          controller: email,
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.email),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
          ),
        ),
        SizedBox(height: 10),
        TextField(
          onChanged: (value) {
            value = phone.text;
          },
          controller: phone,
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.phone),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
          ),
        ),
        SizedBox(height: 16),
        ElevatedButton(
          onPressed: () async {
            await object.UpdateUserData(
              name: name.text,
              email: email.text,
              phone: phone.text,
            );
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text("Updated Succssfull!")));
          },
          child: Text("Update"),
        ),
      ],
    );
  }
}
