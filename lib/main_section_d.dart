import 'package:flutter/material.dart';
import 'screens/section_d_ai_demo.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SectionDApp());
}

class SectionDApp extends StatelessWidget {
  const SectionDApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Section D: AI SQLite Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blueGrey,
      ),
      home: const SectionDAiDemoScreen(),
    );
  }
}
