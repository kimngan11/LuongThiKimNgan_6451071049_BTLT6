import 'package:flutter/material.dart';
import 'product.dart';
import 'detail_screen_b4.dart';

class HomeScreenBai4 extends StatelessWidget {
  const HomeScreenBai4({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Product> products = [
      Product(name: "iPhone", price: 1000),
      Product(name: "Samsung", price: 900),
      Product(name: "Xiaomi", price: 500),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Product List")),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          var p = products[index];
          return Card(
            child: ListTile(
              title: Text(p.name),
              subtitle: Text("\$${p.price}"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailScreenBai4(product: p),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
