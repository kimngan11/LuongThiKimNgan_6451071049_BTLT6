import 'package:flutter/material.dart';
import 'product.dart';

class DetailScreenBai4 extends StatelessWidget {
  final Product product;

  const DetailScreenBai4({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Name: ${product.name}", style: const TextStyle(fontSize: 20)),
            Text(
              "Price: \$${product.price}",
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
