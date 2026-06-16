import 'package:flutter/material.dart';
import 'screen/  login_screen.dart';


void main() {
  runApp(const ITHelpdeskApp());
}

class ITHelpdeskApp extends StatelessWidget {
  const ITHelpdeskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen (), // Class names must match login_screen.dart exactly
    );
  }
}