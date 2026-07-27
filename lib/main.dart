import 'package:flutter/material.dart';
import 'package:min_yiun/presentation/pages/password_page.dart';

void main() {
  runApp(const ConfessionApp());
}

class ConfessionApp extends StatelessWidget {
  const ConfessionApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'For My Love',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFFFE4E1),
      ),
      home: const PasswordPage(),
    );
  }
}
