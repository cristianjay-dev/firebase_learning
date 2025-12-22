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
        
        inputDecorationTheme: InputDecorationTheme(
          fillColor: ColorPalletes.white,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 12.0,
            horizontal: 16.0,
          ),
          hintStyle: TextStyle(
            color: ColorPalletes.textLight,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide(
              color: ColorPalletes.textField,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide(
              color: ColorPalletes.primaryColor,
              width: 1.5,
            ),
            ),
        ),
        fontFamily: 'Poppins',
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: ColorPalletes.backgroundColor
      ),
      home: LoginPage(),
    );
  }
}
