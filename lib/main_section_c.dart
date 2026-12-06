import 'package:flutter/material.dart';
import 'screens/capstone_food_bookmarks.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SectionCApp());
}

class SectionCApp extends StatelessWidget {
  const SectionCApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Section C: Mini Capstone — Offline Food Bookmarks',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepOrange,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const MiniCapstoneHomeScreen(),
        '/mini_capstone_detail': (context) => const MiniCapstoneDetailScreen(),
      },
    );
  }
}
