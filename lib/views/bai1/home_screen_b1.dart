import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: Center(
        child: ElevatedButton( // Nút bấm để điều hướng đến AboutScreen
          onPressed: () {
            Navigator.pushNamed(context, '/about'); // Điều hướng đến AboutScreen
          },
          child: Text("Go to About"),// Nút bấm để điều hướng đến AboutScreen
        ),
      ),
    );
  }
}
