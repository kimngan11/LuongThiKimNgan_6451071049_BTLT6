import 'package:flutter/material.dart';

class HomeScreenBai2 extends StatefulWidget {
  const HomeScreenBai2({super.key});

  @override
  State<HomeScreenBai2> createState() => _HomeScreenBai2State();
}

class _HomeScreenBai2State extends State<HomeScreenBai2> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _controller = TextEditingController();// Controller để lấy dữ liệu từ TextField

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home - Bài 2")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _controller,
                decoration: const InputDecoration(
                  labelText: "Nhập tên người dùng",
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Tên không được để trống";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.pushNamed(// Điều hướng đến ProfileScreen và truyền dữ liệu username
                      context,
                      '/profile',// Đường dẫn đến ProfileScreen
                      arguments: _controller.text,// Truyền tên người dùng làm argument
                    );
                  }
                },
                child: const Text("Go to Profile"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
