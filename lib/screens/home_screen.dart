import 'package:flutter/material.dart';
import '../main.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final int index = ModalRoute.of(context)!.settings.arguments as int;

    String userName = index == -1 ? 'Guest' : (student[index]['name'] ?? 'Student');
    String rawTrack = index == -1 ? '' : (student[index]['track'] ?? '');
    String userTrack = rawTrack.isEmpty ? 'None' : rawTrack;

    var majors = [
      'Computer Science - Possible match 78%',
      'Business Administration - Possible match 75%',
      'Engineering - Possible match 72%',
      'Law - Possible match 70%',
    ];

    if (rawTrack == 'SV') {
      majors = [
        'Medicine & Health Sciences - Strong match 94%',
        'Pharmacy / Lab Sciences - Strong match 89%',
        'Biology & Biochemistry - Strong match 85%',
        'Computer Science - Possible match 75%',
        'Nutrition & Dietetics - Possible match 72%',
      ];
    } else if (rawTrack == 'SG') {
      majors = [
        'Engineering - Strong match 93%',
        'Computer Science - Strong match 91%',
        'Architecture - Strong match 84%',
        'Mathematics / Data Science - Strong match 82%',
        'Finance & Quantitative Econ - Possible match 74%',
      ];
    } else if (rawTrack == 'SE') {
      majors = [
        'Business Administration - Strong match 92%',
        'Economics - Strong match 90%',
        'Accounting & Finance - Strong match 87%',
        'Marketing & Management - Strong match 83%',
        'Management Information Systems - Possible match 76%',
      ];
    } else if (rawTrack == 'LH') {
      majors = [
        'Law - Strong match 92%',
        'International Relations / Political Science - Strong match 88%',
        'Media & Communication - Strong match 85%',
        'Psychology - Strong match 80%',
        'Education & Languages - Possible match 78%',
      ];
    } else if (rawTrack == 'BT3') {
      majors = [
        'Accounting & Auditing - Strong match 91%',
        'Business & Commerce - Strong match 87%',
        'Banking & Finance - Strong match 84%',
        'Supply Chain & Logistics - Possible match 75%',
      ];
    } else if (rawTrack == 'TS') {
      majors = [
        'Software & IT Systems - Strong match 92%',
        'Industrial & Technical Engineering - Strong match 86%',
        'Networking & Cybersecurity - Strong match 84%',
        'Project & Operations Management - Possible match 74%',
      ];
    } else if (rawTrack == 'LT') {
      majors = [
        'Literature & Languages - Strong match 90%',
        'Journalism & Media - Strong match 86%',
        'Translation - Strong match 84%',
        'Education & Humanities - Possible match 80%',
      ];
    }

    return ValueListenableBuilder<bool>(
      valueListenable: isDarkNotifier,
      builder: (context, isDark, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Home'),
            centerTitle: true,
            actions: [
              Row(
                children: [
                  const Text('Dark'),
                  Checkbox(
                    value: isDark,
                    onChanged: (bool? val) {
                      bool newValue = val ?? false;
                      isDarkNotifier.value = newValue;
                      if (index != -1) {
                        darkModes[index] = newValue;
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
          body: Center(
            child: Column(
              children: [
                const SizedBox(height: 20),
                Text('Welcome $userName', style: const TextStyle(fontSize: 22)),
                const SizedBox(height: 8),
                Text(
                  'Track: $userTrack ',
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 15),
                const Text(
                  'Recommended Majors:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                for (var major in majors)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Text(major.toString()),
                  ),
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
      },
    );
  }
}