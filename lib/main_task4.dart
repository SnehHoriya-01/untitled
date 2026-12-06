import 'package:flutter/material.dart';
import 'screens/task4_orders.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const Task4App());
}

class Task4App extends StatelessWidget {
  const Task4App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task 4: Saved Orders (SQLite)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.purple,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const Task4PlaceOrderScreen(),
        '/task4_my_orders': (context) => const Task4MyOrdersScreen(),
      },
    );
  }
}
