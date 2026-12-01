import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

List<String> names = [];
List<String> emails = [];
List<String> passwords = [];
List<String> genders = [];
List<String> tracks = [];
List<bool> darkModes = [];

// Control app theme (false = Light, true = Dark)
ValueNotifier<bool> isDarkNotifier = ValueNotifier<bool>(false);

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isDarkNotifier,
      builder: (context, isDark, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Major Path Finder',
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
          home: const LoginScreen(),
        );
      },
    );
  }
}