import 'package:flutter/material.dart';

class CustomTxtfild extends StatelessWidget {
  final String text;
  final IconData Picon;
  final IconData? Sicon;
  TextEditingController controller = TextEditingController();
  final bool isabbsoc;

  new({
    super.key,
    required this.text,
    required this.Picon,
    this.Sicon,
    required this.controller,
    this.isabbsoc = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      height: 75,
      child: TextFormField(
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Enter the $text";
          }
          if (text == "Password" && value.length < 6) {
            return "The password Must be greter than 6";
          }
        },
        obscureText: isabbsoc,
        controller: controller,
        decoration: InputDecoration(
          labelText: text,
          suffixIcon: Icon(Sicon),
          prefixIcon: Icon(Picon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        ),
      ),
    );
  }
}
