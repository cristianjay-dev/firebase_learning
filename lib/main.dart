import 'package:flutter/material.dart';
import 'package:learning_firebase/constants/colors/color_palletes.dart';
import 'package:learning_firebase/features/auth/screens/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Firebase Learning',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: ColorPalletes.backgroundColor
      ),
      home: LoginPage(),
    );
  }
}
