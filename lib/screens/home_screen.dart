import 'package:flutter/material.dart';
import '../main.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final int index = ModalRoute.of(context)!.settings.arguments as int;

    String userName = index == -1 ? 'Guest' : names[index];
    String userTrack = index == -1 ? 'None' : tracks[index];
    bool userDarkMode = index == -1 ? false : darkModes[index];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text('Welcome $userName', style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 8),
            Text('Track: $userTrack | Dark mode: $userDarkMode', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 15),
            const Text('Recommended Majors:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Computer Science - Strong match 92%'),
            const Text('Engineer - Possible match 90%'),
            const Text('Business Administration - Possible match 71%'),
            const Text('LAW - Possible match 71%'),
            const Text('Science & Health - Possible match 60%'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Icon(Icons.navigate_before, size: 50),
            ),
          ],
        ),
      ),
    );
  }
}