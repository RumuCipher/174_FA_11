import 'package:assignment11_app/pages/profile_page.dart';
import 'package:assignment11_app/pages/settings_page.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(const Assignment11App());
}

class Assignment11App extends StatelessWidget {
  const Assignment11App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Assignment 11',
      theme: ThemeData(useMaterial3: true),

      //home: const ProfilePage(), 
      home: const SettingsPage(),
    );
  }
}