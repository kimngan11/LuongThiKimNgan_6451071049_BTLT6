import 'package:flutter/material.dart';
import 'settings_screen.dart';

class HomeScreenBai3 extends StatelessWidget {
  const HomeScreenBai3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home - Bài 3")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(// Điều hướng đến SettingsScreen
              context,
              MaterialPageRoute(builder: (_) => const SettingsScreen()),// Điều hướng đến SettingsScreen
            );
          },
          child: const Text("Go to Settings"),
        ),
      ),
    );
  }
}
