import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trail_a/Providers/auth_provider.dart';
import 'package:trail_a/Screens/home_page.dart';
import 'package:trail_a/Widgets/custom_txtfild.dart';

class Login extends StatelessWidget {
  new({super.key});

  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();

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
              "Notes App",
              style: TextStyle(fontWeight: .bold, fontSize: 25),
            ),
            SizedBox(height: 6),
            CustomTxtfild(text: "Email", Picon: Icons.email, controller: email),
            SizedBox(height: 6),

            CustomTxtfild(
              text: "Password",
              Picon: Icons.lock,
              controller: password,
              Sicon: Icons.visibility_off,
              isabbsoc: true,
            ),

            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                if (globalKey.currentState!.validate()) {
                  final succes = await object.Login(
                    email: email.text,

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
                      MaterialPageRoute(builder: (context) => HomePage()),
                    );
                  }
                }
              },
              child: Text("Login"),
            ),

            Row(
              crossAxisAlignment: .center,
              mainAxisAlignment: .center,
              children: [
                Text("Don't Have account ?"),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    );
                  },
                  child: Text(
                    "SigUp",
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
