import 'package:flutter/material.dart';

class PickColorScreen extends StatelessWidget {
  PickColorScreen({super.key});

  final List<Color> colors = [Colors.red, Colors.blue, Colors.green];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select Color")),
      body: ListView.builder(
        itemCount: colors.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Container(height: 50, color: colors[index]),
            onTap: () {
              Navigator.pop(context, colors[index]);
            },
          );
        },
      ),
    );
  }
}
