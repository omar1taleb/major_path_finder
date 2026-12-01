import 'package:flutter/material.dart';
import '../main.dart';
import 'register_screen.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _controllerEmail = TextEditingController();
  final TextEditingController _controllerPassword = TextEditingController();
  String _message = '';

  @override
  void dispose() {
    _controllerEmail.dispose();
    _controllerPassword.dispose();
    super.dispose();
  }

  void loginUser() {
    String email = _controllerEmail.text.trim();
    String password = _controllerPassword.text.trim();

    for (int i = emails.length - 1; i >= 0; i--) {
      if (emails[i] == email && passwords[i] == password) {
        setState(() {
          _message = '';
        });
        isDarkNotifier.value = darkModes[i];
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => const HomeScreen(),
            settings: RouteSettings(arguments: i),
          ),
        );
        return;
      }
    }

    setState(() {
      _message = 'Invalid email or password';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome to Major Path Finder'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 30),
            SizedBox(
              width: 250,
              height: 50,
              child: TextField(
                controller: _controllerEmail,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Email',
                ),
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: 250,
              height: 50,
              child: TextField(
                controller: _controllerPassword,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Password',
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                loginUser();
              },
              child: const Text('Login', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                isDarkNotifier.value = false;
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const HomeScreen(),
                    settings: const RouteSettings(arguments: -1),
                  ),
                );
              },
              child: const Text('Continue as guest', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const RegisterScreen()),
                );
              },
              child: const Text('Register', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 15),
            Text(_message, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}