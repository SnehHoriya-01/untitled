import 'package:flutter/material.dart';
import '../models/restaurant.dart';

/// Task 1: Restaurant Detail Navigation
/// Single-concept navigation with argument passing.

// Hardcoded sample data (at least 3 entries as required)
const List<Restaurant> sampleRestaurants = [
  Restaurant(
    id: 'r1',
    name: 'Bella Italia Bistro',
    cuisine: 'Italian & Pasta',
    rating: 4.8,
  ),
  Restaurant(
    id: 'r2',
    name: 'Sakura Sushi Bar',
    cuisine: 'Japanese & Asian',
    rating: 4.6,
  ),
  Restaurant(
    id: 'r3',
    name: 'Taco Fiesta Grill',
    cuisine: 'Mexican & Street Food',
    rating: 4.5,
  ),
  Restaurant(
    id: 'r4',
    name: 'The Burger Craft',
    cuisine: 'American & Shakes',
    rating: 4.7,
  ),
];

// Screen 1: Home List Screen
class Task1HomeScreen extends StatelessWidget {
  const Task1HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task 1: Restaurants'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: sampleRestaurants.length,
        padding: const EdgeInsets.all(12.0),
        itemBuilder: (context, index) {
          final restaurant = sampleRestaurants[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8.0),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.deepOrangeAccent,
                child: Icon(Icons.restaurant, color: Colors.white),
              ),
              title: Text(
                restaurant.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(restaurant.cuisine),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 20),
                  const SizedBox(width: 4),
                  Text(
                    restaurant.rating.toString(),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
              onTap: () {
                // Pass arguments via Navigator.push / pushNamed
                Navigator.pushNamed(
                  context,
                  '/task1_detail',
                  arguments: {
                    'name': restaurant.name,
                    'rating': restaurant.rating,
                    'cuisine': restaurant.cuisine,
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// Screen 2: Detail Screen receiving route arguments
class Task1DetailScreen extends StatelessWidget {
  const Task1DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Extract arguments passed from home screen
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    final String name = args?['name'] ?? 'Unknown Restaurant';
    final double rating = args?['rating'] ?? 0.0;
    final String cuisine = args?['cuisine'] ?? 'N/A';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Restaurant Details'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(
                Icons.restaurant_menu,
                size: 80,
                color: Colors.deepOrange,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Restaurant Name:',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const Divider(height: 32),
            Text(
              'Cuisine Type:',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              cuisine,
              style: const TextStyle(fontSize: 18),
            ),
            const Divider(height: 32),
            Text(
              'Rating:',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 28),
                const SizedBox(width: 8),
                Text(
                  '$rating / 5.0',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back to Home'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
