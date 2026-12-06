import 'package:flutter/material.dart';
import '../models/restaurant.dart';

/// Task 3: Restaurant Browser with Favourites via Gesture
/// List UI, gesture detection, and bottom navigation combined.

class Task3FavouritesScreen extends StatefulWidget {
  const Task3FavouritesScreen({super.key});

  @override
  State<Task3FavouritesScreen> createState() => _Task3FavouritesScreenState();
}

class _Task3FavouritesScreenState extends State<Task3FavouritesScreen> {
  int _selectedIndex = 0;

  // Hardcoded list of at least 5 restaurants
  final List<Restaurant> _allRestaurants = const [
    Restaurant(id: 'r1', name: 'Bella Italia Bistro', cuisine: 'Italian', rating: 4.8),
    Restaurant(id: 'r2', name: 'Sakura Sushi Bar', cuisine: 'Japanese', rating: 4.6),
    Restaurant(id: 'r3', name: 'Taco Fiesta Grill', cuisine: 'Mexican', rating: 4.5),
    Restaurant(id: 'r4', name: 'The Burger Craft', cuisine: 'American', rating: 4.7),
    Restaurant(id: 'r5', name: 'Curry Kingdom', cuisine: 'Indian', rating: 4.9),
  ];

  // List of favourites maintained in state
  final List<Restaurant> _favouriteRestaurants = [];

  void _toggleFavourite(Restaurant restaurant) {
    setState(() {
      if (_favouriteRestaurants.contains(restaurant)) {
        _favouriteRestaurants.remove(restaurant);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${restaurant.name} removed from Favourites'),
            duration: const Duration(seconds: 2),
          ),
        );
      } else {
        _favouriteRestaurants.add(restaurant);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Added ${restaurant.name} to Favourites!'),
            backgroundColor: Colors.indigo,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      // Tab 1: Restaurants List
      ListView.builder(
        itemCount: _allRestaurants.length,
        padding: const EdgeInsets.all(12),
        itemBuilder: (context, index) {
          final restaurant = _allRestaurants[index];
          final isFav = _favouriteRestaurants.contains(restaurant);

          // Wrap each item with GestureDetector for onLongPress
          return GestureDetector(
            onLongPress: () => _toggleFavourite(restaurant),
            child: Card(
              elevation: 2,
              margin: const EdgeInsets.symmetric(vertical: 6),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: isFav ? Colors.red.shade100 : Colors.indigo.shade100,
                  child: Icon(
                    isFav ? Icons.favorite : Icons.restaurant,
                    color: isFav ? Colors.red : Colors.indigo,
                  ),
                ),
                title: Text(
                  restaurant.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('Cuisine: ${restaurant.cuisine} (Long-press to favourite)'),
                trailing: isFav
                    ? const Icon(Icons.favorite, color: Colors.red)
                    : const Icon(Icons.favorite_border, color: Colors.grey),
              ),
            ),
          );
        },
      ),

      // Tab 2: Favourites Tab
      _favouriteRestaurants.isEmpty
          ? const Center(
              child: Text(
                'No favourites yet',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )
          : ListView.builder(
              itemCount: _favouriteRestaurants.length,
              padding: const EdgeInsets.all(12),
              itemBuilder: (context, index) {
                final restaurant = _favouriteRestaurants[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Colors.redAccent,
                      child: Icon(Icons.favorite, color: Colors.white),
                    ),
                    title: Text(
                      restaurant.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(restaurant.cuisine),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () => _toggleFavourite(restaurant),
                    ),
                  ),
                );
              },
            ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_selectedIndex == 0 ? 'Restaurants' : 'Favourites Collection'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.indigo,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu),
            label: 'Restaurants',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favourites',
          ),
        ],
      ),
    );
  }
}
