import 'package:flutter/material.dart';
import 'screens/task1_restaurant_detail.dart';
import 'screens/task2_address_form.dart';
import 'screens/task3_favourites.dart';
import 'screens/task4_orders.dart';
import 'screens/capstone_food_bookmarks.dart';
import 'screens/section_d_ai_demo.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FoodDeliveryAssessmentApp());
}

class FoodDeliveryAssessmentApp extends StatelessWidget {
  const FoodDeliveryAssessmentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'M6-A1 Local Storage & Offline DB',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          brightness: Brightness.light,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const AssessmentDashboardScreen(),
        '/task1_home': (context) => const Task1HomeScreen(),
        '/task1_detail': (context) => const Task1DetailScreen(),
        '/task2_form': (context) => const Task2AddressFormScreen(),
        '/task3_favourites': (context) => const Task3FavouritesScreen(),
        '/task4_place_order': (context) => const Task4PlaceOrderScreen(),
        '/task4_my_orders': (context) => const Task4MyOrdersScreen(),
        '/mini_capstone': (context) => const MiniCapstoneHomeScreen(),
        '/mini_capstone_detail': (context) => const MiniCapstoneDetailScreen(),
        '/section_d_ai_demo': (context) => const SectionDAiDemoScreen(),
      },
    );
  }
}

/// Central Assessment Dashboard to launch any Task or Capstone section
class AssessmentDashboardScreen extends StatelessWidget {
  const AssessmentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('M6-A1 Assessment Dashboard'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Card(
            color: Colors.deepOrangeAccent,
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Icon(Icons.local_pizza, size: 48, color: Colors.white),
                  SizedBox(height: 8),
                  Text(
                    'Smart Services Food Delivery',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Module 6 — Local Storage & Offline Database',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Section B Tasks Header
          const Text(
            'Section B: Practical Coding Tasks',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          _buildTaskCard(
            context,
            title: 'Task 1: Restaurant Detail Navigation',
            subtitle: 'Route arguments & two-screen navigation',
            icon: Icons.navigation,
            color: Colors.deepOrange,
            route: '/task1_home',
          ),
          _buildTaskCard(
            context,
            title: 'Task 2: Delivery Address Form',
            subtitle: 'Form validation & summary display',
            icon: Icons.assignment_turned_in,
            color: Colors.teal,
            route: '/task2_form',
          ),
          _buildTaskCard(
            context,
            title: 'Task 3: Restaurant Favourites',
            subtitle: 'Bottom nav, gesture detection & state',
            icon: Icons.favorite,
            color: Colors.indigo,
            route: '/task3_favourites',
          ),
          _buildTaskCard(
            context,
            title: 'Task 4: Saved Orders (SQLite)',
            subtitle: 'SQLite CRUD persistence & immediate refresh',
            icon: Icons.storage,
            color: Colors.purple,
            route: '/task4_place_order',
          ),

          const SizedBox(height: 16),
          // Section C Mini Capstone Header
          const Text(
            'Section C: Mini Capstone Project',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          _buildTaskCard(
            context,
            title: 'Offline Food Bookmarks Capstone',
            subtitle: 'Browse, Saved SQLite Bookmarks & Details',
            icon: Icons.bookmark,
            color: Colors.deepOrange,
            route: '/mini_capstone',
          ),

          const SizedBox(height: 16),
          // Section D AI-Augmented Learning Header
          const Text(
            'Section D: AI-Augmented Learning',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          _buildTaskCard(
            context,
            title: 'AI SQLite Code Demo & Debug Fix',
            subtitle: 'Seed check, dialog update, async delete fix',
            icon: Icons.psychology,
            color: Colors.blueGrey,
            route: '/section_d_ai_demo',
          ),
        ],
      ),
    );
  }

  Widget _buildTaskCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required String route,
  }) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => Navigator.pushNamed(context, route),
      ),
    );
  }
}
