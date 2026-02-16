import 'package:flutter/material.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const BusinessFlowApp());
}

class BusinessFlowApp extends StatelessWidget {
  const BusinessFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Business Flow App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}
