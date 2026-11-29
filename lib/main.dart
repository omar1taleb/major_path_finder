import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

List<String> names = [];
List<String> emails = [];
List<String> passwords = [];
List<String> genders = [];
List<String> tracks = [];
List<bool> darkModes = [];

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Major Path Finder',
      home: LoginScreen(),
    );
  }
}