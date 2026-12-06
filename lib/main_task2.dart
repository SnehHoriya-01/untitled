import 'package:flutter/material.dart';
import 'screens/task2_address_form.dart';

void main() {
  runApp(const Task2App());
}

class Task2App extends StatelessWidget {
  const Task2App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task 2: Delivery Address Form',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
      ),
      home: const Task2AddressFormScreen(),
    );
  }
}
