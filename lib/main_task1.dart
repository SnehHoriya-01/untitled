import 'package:flutter/material.dart';
import 'screens/task1_restaurant_detail.dart';

void main() {
  runApp(const Task1App());
}

class Task1App extends StatelessWidget {
  const Task1App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task 1: Restaurant Detail Navigation',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepOrange,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const Task1HomeScreen(),
        '/task1_detail': (context) => const Task1DetailScreen(),
      },
    );
  }
}
