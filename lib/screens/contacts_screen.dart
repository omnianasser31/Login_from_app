import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import 'login_screen.dart';

/// الصفحة اللي بعد اللوجين (استبدلها بصفحتك لو عندك صفحة تانية).
class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  static const List<List<String>> _contacts = [
    ['Salma Hassan', '0100 000 0001'],
    ['Youssef Adel', '0100 000 0002'],
    ['Malak Samir', '0100 000 0003'],
    ['Omar Tarek', '0100 000 0004'],
    ['Jana Mahmoud', '0100 000 0005'],
    ['Karim Ashraf', '0100 000 0006'],
    ['Nada Sherif', '0100 000 0007'],
    ['Ziad Hany', '0100 000 0008'],
    ['Habiba Wael', '0100 000 0009'],
    ['Mostafa Kamel', '0100 000 0010'],
  ];

  static const List<Color> _colors = [
    AppColors.red,
    AppColors.purple,
    AppColors.pink,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.purple,
        foregroundColor: Colors.white,
        title: const Text('Contact App'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.red,
        foregroundColor: Colors.white,
        onPressed: () {},
        child: const Icon(Icons.person_add),
      ),
      body: ListView.separated(
        itemCount: _contacts.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, i) {
          final color = _colors[i % _colors.length];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: color,
              child: Text(
                _contacts[i][0][0],
                style: const TextStyle(color: Colors.white),
              ),
            ),
            title: Text(_contacts[i][0]),
            subtitle: Text(_contacts[i][1], textDirection: TextDirection.ltr),
            trailing: Icon(Icons.phone, color: color),
          );
        },
      ),
    );
  }
}
