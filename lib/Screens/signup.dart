import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trail_a/Providers/auth_provider.dart';
import 'package:trail_a/Screens/login.dart';
import 'package:trail_a/Widgets/custom_txtfild.dart';

class Signup extends StatelessWidget {
  new({super.key});
  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController phone = TextEditingController();
  GlobalKey<FormState> globalKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final object = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: globalKey,
        child: Column(
          crossAxisAlignment: .center,
          mainAxisAlignment: .center,
          children: [
            CircleAvatar(
              radius: 75,
              backgroundImage: AssetImage("lib/picture/screeen.png"),
            ),
            SizedBox(height: 16),
            Text(
              "Create Account",
              style: TextStyle(fontWeight: .bold, fontSize: 25),
            ),
            SizedBox(height: 6),
            CustomTxtfild(text: "Name", Picon: Icons.person, controller: name),
            SizedBox(height: 6),
            CustomTxtfild(text: "Email", Picon: Icons.email, controller: email),
            SizedBox(height: 6),
            CustomTxtfild(text: "Phone", Picon: Icons.phone, controller: phone),
            SizedBox(height: 6),
            CustomTxtfild(
              text: "Password",
              Picon: Icons.lock,
              controller: password,
              Sicon: Icons.visibility_off,
              isabbsoc: false,
            ),

            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                if (globalKey.currentState!.validate()) {
                  // if (password.text != Copassword.text) {
                  //   ScaffoldMessenger.of(context)
                  //       .showSnackBar(SnackBar(content: Text("Not Mach")));
                  // } else {
                  //   return;
                  // }

                  print(name.text);
                  print(email.text);
                  print(phone.text);
                  print(password.text);
                  final succes = await object.SignUp(
                    name: name.text,
                    email: email.text,
                    phone: phone.text,
                    password: password.text,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Center(
                        child: Text("${object.authModel?.message}"),
                      ),
                      backgroundColor: succes ? Colors.greenAccent : Colors.red,
                    ),
                  );
                  if (succes) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    );
                  }
                }
              },
              child: Text("SignUp"),
            ),

            Row(
              crossAxisAlignment: .center,
              mainAxisAlignment: .center,
              children: [
                Text("Already Have account ?"),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    );
                  },
                  child: Text(
                    "Login",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 7, 31, 149),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
