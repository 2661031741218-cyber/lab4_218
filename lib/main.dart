// lib/main.dart
import 'package:flutter/material.dart';
import 'screen/friend_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Friends App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: FriendScreen(),
    );
  }
}
