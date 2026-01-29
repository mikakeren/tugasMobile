import 'package:flutter/material.dart';
import 'pages/login.dart';
import 'pages/home.dart';
import 'pages/menu.dart';
import 'pages/about.dart';
import 'pages/review.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      routes: {
        '/login': (context) => LoginPage(),
        '/home': (context) => HomePage(),
        '/menu': (context) => MenuPage(),
        '/about': (context) => AboutPage(),
        '/review': (context) => ReviewPage(),
      },
    );
  }
}
