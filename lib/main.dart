import 'package:flutter/material.dart';
import 'pages/juice_order_page.dart';

void main() {
  runApp(const JuiceBarApp());
}

class JuiceBarApp extends StatelessWidget {
  const JuiceBarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Juice Bar',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.green),
      home: const JuiceOrderPage(),
    );
  }
}
