import 'package:flutter/material.dart';
import 'screens/task3_favourites.dart';

void main() {
  runApp(const Task3App());
}

class Task3App extends StatelessWidget {
  const Task3App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task 3: Restaurant Favourites',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const Task3FavouritesScreen(),
    );
  }
}
