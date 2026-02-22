import 'package:flutter/material.dart';
import 'package:belajarflutterr/ui/welcome_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title : "Aplikasi Flutter Pertama",
      debugShowCheckedModeBanner: false,
      home: WelcomePage(),
    );
  }
}
