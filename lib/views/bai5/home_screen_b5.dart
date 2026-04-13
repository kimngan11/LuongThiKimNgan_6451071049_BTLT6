import 'package:flutter/material.dart';
import 'pick_color_screen.dart';

class HomeScreenBai5 extends StatefulWidget {
  const HomeScreenBai5({super.key});

  @override
  State<HomeScreenBai5> createState() => _HomeScreenBai5State();
}

class _HomeScreenBai5State extends State<HomeScreenBai5> {
  Color selectedColor = Colors.grey;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pick Color")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 100, height: 100, color: selectedColor),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text("Pick Color"),
              onPressed: () async {
                final color = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => PickColorScreen()),
                );

                if (color != null) {
                  setState(() {
                    selectedColor = color;
                  });
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
