import 'package:btlt6/menu.dart';
import 'package:btlt6/views/bai1/about_screen_b1.dart';
import 'package:btlt6/views/bai1/home_screen_b1.dart';
import 'package:btlt6/views/bai2/home_screen_b2.dart';
import 'package:btlt6/views/bai2/profile_screen_b2.dart';
import 'package:btlt6/views/bai3/home_screen.dart';
import 'package:btlt6/views/bai4/home_screen_b4.dart';
import 'package:btlt6/views/bai5/pick_color_screen.dart';
import 'package:flutter/material.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',// Đặt route ban đầu là menu

      routes: {
        // menu
        '/': (context) => const MenuScreen(),// Định nghĩa route cho MenuScreen

        // bài 1
        '/bai1': (context) => HomeScreen(),// Định nghĩa route cho HomeScreen của bài 1
        '/about': (context) => AboutScreen(),// Định nghĩa route cho AboutScreen của bài 1

        // bài 2
        '/bai2': (context) => const HomeScreenBai2(),// Định nghĩa route cho HomeScreen của bài 2
        '/profile': (context) => const ProfileScreen(),// Định nghĩa route cho ProfileScreen của bài 2

        '/bai3': (context) => const HomeScreenBai3(),

        '/bai4': (context) => const HomeScreenBai4(),

        '/bai5': (context) => PickColorScreen(),
      },
    );
  }
}
