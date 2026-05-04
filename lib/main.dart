import 'package:flutter/material.dart';
import 'package:untitled/screens/create_post_screen.dart';
import 'package:untitled/screens/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CreatePostScreen(),
    );
  }
}
