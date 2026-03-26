import 'package:flutter/material.dart';
import 'pages/login_page.dart';

void main() async{
  runApp(const MarriageApp());
}

class MarriageApp extends StatelessWidget {
  const MarriageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}
