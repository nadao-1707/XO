import 'package:flutter/material.dart';
import 'package:xo/game_ui.dart';
import 'package:xo/login.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Login.routeName,
      routes: {
        Login.routeName: (context) => Login(),
        Gameui.routeName: (context) => Gameui(),
      },
    );
  }
}
