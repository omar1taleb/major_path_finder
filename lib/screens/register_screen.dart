import 'package:flutter/material.dart';
import '../main.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _controllerName = TextEditingController();
  final TextEditingController _controllerEmail = TextEditingController();
  final TextEditingController _controllerPassword = TextEditingController();

  String _gender = 'Male';
  String _track = '';
  bool _darkMode = false;
  String _status = '';

  @override
  void dispose() {
    _controllerName.dispose();
    _controllerEmail.dispose();
    _controllerPassword.dispose();
    super.dispose();
  }

  void saveUser() {
    setState(() {
      if (_controllerName.text.trim() == '' ||
          _controllerEmail.text.trim() == '' ||
          _controllerPassword.text.trim() == '') {
        _status = 'Please fill all fields';
        return;
      }

      names.add(_controllerName.text.trim());
      emails.add(_controllerEmail.text.trim());
      passwords.add(_controllerPassword.text.trim());
      genders.add(_gender);
      tracks.add(_track);
      darkModes.add(_darkMode);

      _controllerName.clear();
      _controllerEmail.clear();
      _controllerPassword.clear();
      _status = 'Registered';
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
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 15),
              SizedBox(
                width: 250,
                height: 50,
                child: TextField(
                  controller: _controllerName,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Full Name',
                  ),
                ),
              ),
              const SizedBox(height: 10),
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
              const SizedBox(height: 10),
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
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Gender: ', style: TextStyle(fontSize: 16)),
                  Radio(
                    value: 'Male',
                    groupValue: _gender,
                    onChanged: (val) {
                      setState(() {
                        _gender = val as String;
                      });
                    },
                  ),
                  const Text('Male'),
                  Radio(
                    value: 'Female',
                    groupValue: _gender,
                    onChanged: (val) {
                      setState(() {
                        _gender = val as String;
                      });
                    },
                  ),
                  const Text('Female'),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Bac Track: ', style: TextStyle(fontSize: 16)),
                  DropdownMenu<String>(
                    width: 150,
                    initialSelection: 'SV',
                    onSelected: (val) {
                      setState(() {
                        _track = val ?? 'SV';
                      });
                    },
                    dropdownMenuEntries: const [
                      DropdownMenuEntry(value: 'SV', label: 'SV'),
                      DropdownMenuEntry(value: 'SG', label: 'SG'),
                      DropdownMenuEntry(value: 'LH', label: 'LH'),
                      DropdownMenuEntry(value: 'SE', label: 'SE'),
                      DropdownMenuEntry(value: 'BT3', label: 'BT3'),
                      DropdownMenuEntry(value: 'TS', label: 'TS'),
                      DropdownMenuEntry(value: 'LT', label: 'LT'),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Dark mode', style: TextStyle(fontSize: 16)),
                  Checkbox(
                    value: _darkMode,
                    onChanged: (bool? val) {
                      setState(() {
                        _darkMode = val ?? false;
                        isDarkNotifier.value = _darkMode;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  saveUser();
                },
                child: const Text('Register', style: TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 8),
              Text(_status, style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Icon(Icons.navigate_before, size: 40),
              ),
            ],
          ),
        ),
      ),
    );
  }
}