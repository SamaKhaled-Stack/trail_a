import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trail_a/Providers/auth_provider.dart';
import 'package:trail_a/Providers/notise_provider.dart';
import 'package:trail_a/Providers/profail_provider.dart';
import 'package:trail_a/Screens/signup.dart';

//new prancj
//update in Vscode
//updete in git
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => NotiseProvider()),
        ChangeNotifierProvider(create: (context) => ProfailProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: Signup(),
      ),
    );
  }
}
