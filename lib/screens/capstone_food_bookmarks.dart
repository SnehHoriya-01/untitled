import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/food_item.dart';

/// Section C Mini Capstone Project: Offline Food Bookmarks
/// Smart Services Food Delivery Module

// At least 6 hardcoded food items on Browse tab
const List<FoodItem> sampleFoodItems = [
  FoodItem(
    id: 'f1',
    name: 'Truffle Mushroom Burger',
    price: 14.99,
    description: 'Angus beef patty topped with black truffle mayo, sauteed mushrooms, and Swiss cheese on a toasted brioche bun.',
  ),
  FoodItem(
    id: 'f2',
    name: 'Spicy Salmon Poke Bowl',
    price: 16.50,
    description: 'Fresh sushi-grade salmon, avocado, edamame, cucumber, pickled ginger, and sriracha ponzu over jasmine rice.',
  ),
  FoodItem(
    id: 'f3',
    name: 'Artisan Wood-Fired Pizza',
    price: 18.00,
    description: 'Hand-stretched sourdough pizza crust, San Marzano tomato sauce, fresh mozzarella, and aromatic basil leaves.',
  ),
  FoodItem(
    id: 'f4',
    name: 'Crispy Korean Fried Chicken',
    price: 13.75,
    description: 'Double-fried chicken wings glazed in sweet & spicy soy garlic glaze served with pickled daikon radish.',
  ),
  FoodItem(
    id: 'f5',
    name: 'Matcha Green Tea Boba Shake',
    price: 6.99,
    description: 'Premium Uji matcha blended with organic oat milk, ice, and chewy honey tapioca pearls.',
  ),
  FoodItem(
    id: 'f6',
    name: 'Classic Caesar Salad',
    price: 11.50,
    description: 'Crisp romaine lettuce, aged Parmesan cheese flakes, garlic croutons, and house-made creamy Caesar dressing.',
  ),
];

// Main Mini Capstone Tab Container Screen
class MiniCapstoneHomeScreen extends StatefulWidget {
  const MiniCapstoneHomeScreen({super.key});

  @override
  State<MiniCapstoneHomeScreen> createState() => _MiniCapstoneHomeScreenState();
}

class _MiniCapstoneHomeScreenState extends State<MiniCapstoneHomeScreen> {
  int _currentIndex = 0;

  // Key to trigger refresh on Saved tab when tab changes
  final GlobalKey<_SavedTabState> _savedTabKey = GlobalKey<_SavedTabState>();

  @override
  Widget build(BuildContext context) {
    final List<Widget> tabs = [
      const BrowseTab(),
      SavedTab(key: _savedTabKey),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_currentIndex == 0 ? 'Smart Services — Browse Food' : 'Offline Saved Bookmarks'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: tabs,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.deepOrange,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          // Refresh Saved tab data whenever user taps Saved tab
          if (index == 1) {
            _savedTabKey.currentState?.fetchSavedBookmarks();
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: 'Browse',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark),
            label: 'Saved',
          ),
        ],
      ),
    );
  }
}

// Tab 1: Browse Tab (Displays at least 6 hardcoded food items)
class BrowseTab extends StatelessWidget {
  const BrowseTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: sampleFoodItems.length,
      padding: const EdgeInsets.all(12),
      itemBuilder: (context, index) {
        final item = sampleFoodItems[index];
        return Card(
          elevation: 2,
          margin: const EdgeInsets.symmetric(vertical: 6),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.orangeAccent,
              child: Icon(Icons.fastfood, color: Colors.white),
            ),
            title: Text(
              item.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              '\$${item.price.toStringAsFixed(2)} • ${item.description}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () async {
              // Navigate via named route to Food Detail Screen
              await Navigator.pushNamed(
                context,
                '/mini_capstone_detail',
                arguments: item,
              );
            },
          ),
        );
      },
    );
  }
}

// Tab 2: Saved Tab (Fetches bookmarks from SQLite on initState with loading & empty states)
class SavedTab extends StatefulWidget {
  const SavedTab({super.key});

  @override
  State<SavedTab> createState() => _SavedTabState();
}

class _SavedTabState extends State<SavedTab> {
  List<FoodItem> _bookmarkedItems = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchSavedBookmarks();
  }

  Future<void> fetchSavedBookmarks() async {
    setState(() => _isLoading = true);
    try {
      final items = await DatabaseHelper.instance.getBookmarks();
      setState(() {
        _bookmarkedItems = items;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _removeBookmark(FoodItem item, int index) async {
    // Immediate state refresh
    setState(() {
      _bookmarkedItems.removeAt(index);
    });

    await DatabaseHelper.instance.deleteBookmark(item.id);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${item.name} removed from saved bookmarks.'),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_bookmarkedItems.isEmpty) {
      return const Center(
        child: Text(
          'No bookmarks saved yet',
          style: TextStyle(
            fontSize: 18,
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

    return ListView.builder(
      itemCount: _bookmarkedItems.length,
      padding: const EdgeInsets.all(12),
      itemBuilder: (context, index) {
        final item = _bookmarkedItems[index];
        return Card(
          elevation: 2,
          margin: const EdgeInsets.symmetric(vertical: 6),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.deepOrange,
              child: Icon(Icons.bookmark, color: Colors.white),
            ),
            title: Text(
              item.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('\$${item.price.toStringAsFixed(2)}'),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => _removeBookmark(item, index),
            ),
            onTap: () async {
              await Navigator.pushNamed(
                context,
                '/mini_capstone_detail',
                arguments: item,
              );
              fetchSavedBookmarks();
            },
          ),
        );
      },
    );
  }
}

// Screen: Detail Screen for Food Item with Bookmark / Remove Bookmark button & SQLite sync
class MiniCapstoneDetailScreen extends StatefulWidget {
  const MiniCapstoneDetailScreen({super.key});

  @override
  State<MiniCapstoneDetailScreen> createState() => _MiniCapstoneDetailScreenState();
}

class _MiniCapstoneDetailScreenState extends State<MiniCapstoneDetailScreen> {
  bool _isBookmarked = false;
  bool _isLoading = true;
  FoodItem? _item;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_item == null) {
      _item = ModalRoute.of(context)?.settings.arguments as FoodItem?;
      if (_item != null) {
        _checkBookmarkStatus(_item!.id);
      }
    }
  }

  Future<void> _checkBookmarkStatus(String itemId) async {
    try {
      final status = await DatabaseHelper.instance.isBookmarked(itemId);
      if (mounted) {
        setState(() {
          _isBookmarked = status;
          _isLoading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _toggleBookmark() async {
    if (_item == null) return;

    if (_isBookmarked) {
      // Delete from SQLite
      await DatabaseHelper.instance.deleteBookmark(_item!.id);
      if (mounted) {
        setState(() => _isBookmarked = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${_item!.name} removed from bookmarks.')),
        );
      }
    } else {
      // Insert into SQLite
      await DatabaseHelper.instance.insertBookmark(_item!);
      if (mounted) {
        setState(() => _isBookmarked = true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${_item!.name} saved to offline bookmarks!'),
            backgroundColor: Colors.deepOrange,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_item == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detail')),
        body: const Center(child: Text('Item not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(_item!.name),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.orange.shade100,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.fastfood,
                  size: 64,
                  color: Colors.deepOrange,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              _item!.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '\$${_item!.price.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Colors.deepOrange,
              ),
            ),
            const Divider(height: 30),
            const Text(
              'Description',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              _item!.description,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey[800],
                height: 1.4,
              ),
            ),
            const Spacer(),
            _isLoading
                ? const Center(child: CircularProgressIndicator())
                : SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isBookmarked ? Colors.red : Colors.deepOrange,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: _toggleBookmark,
                      icon: Icon(_isBookmarked ? Icons.bookmark_remove : Icons.bookmark_add),
                      label: Text(
                        _isBookmarked ? 'Remove Bookmark' : 'Bookmark',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
