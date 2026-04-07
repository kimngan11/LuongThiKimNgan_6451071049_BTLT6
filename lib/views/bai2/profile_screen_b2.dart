import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final username = ModalRoute.of(context)?.settings.arguments as String?;// Lấy dữ liệu username từ arguments khi điều hướng

    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Center(
        child: Text(
          "Hello, ${username ?? "Unknown"}",// Hiển thị tên người dùng hoặc "Unknown" nếu không có dữ liệu
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
