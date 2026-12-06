import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/food_order.dart';

/// Task 4: Saved Orders Screen with SQLite Persistence
/// Navigation, form validation, list UI, and SQLite CRUD combined.

// Screen 1: Place Order Screen
class Task4PlaceOrderScreen extends StatefulWidget {
  const Task4PlaceOrderScreen({super.key});

  @override
  State<Task4PlaceOrderScreen> createState() => _Task4PlaceOrderScreenState();
}

class _Task4PlaceOrderScreenState extends State<Task4PlaceOrderScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _itemController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();

  @override
  void dispose() {
    _itemController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  Future<void> _saveOrder() async {
    if (_formKey.currentState!.validate()) {
      final itemName = _itemController.text.trim();
      final quantity = int.parse(_quantityController.text.trim());

      // Create FoodOrder object
      final newOrder = FoodOrder(itemName: itemName, quantity: quantity);

      // Insert into SQLite database
      await DatabaseHelper.instance.insertOrder(newOrder);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Order saved to SQLite database!'),
          backgroundColor: Colors.purple,
        ),
      );

      // Reset form
      _formKey.currentState!.reset();
      _itemController.clear();
      _quantityController.clear();

      // Navigate to 'My Orders' screen using named route
      Navigator.pushNamed(context, '/task4_my_orders');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Place New Order'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.list_alt),
            tooltip: 'View Saved Orders',
            onPressed: () {
              Navigator.pushNamed(context, '/task4_my_orders');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Enter Food Order Details',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple,
                ),
              ),
              const SizedBox(height: 20),

              // Item Name Field Validation
              TextFormField(
                controller: _itemController,
                decoration: const InputDecoration(
                  labelText: 'Item Name',
                  hintText: 'e.g. Pepperoni Pizza',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.fastfood),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Item name cannot be empty';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Quantity Field Validation (Positive integer)
              TextFormField(
                controller: _quantityController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Quantity',
                  hintText: 'e.g. 2',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.numbers),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Quantity cannot be empty';
                  }
                  final parsed = int.tryParse(value.trim());
                  if (parsed == null || parsed <= 0) {
                    return 'Please enter a valid positive integer quantity';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(50),
                ),
                onPressed: _saveOrder,
                icon: const Icon(Icons.save),
                label: const Text(
                  'Save Order to SQLite',
                  style: TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/task4_my_orders');
                },
                icon: const Icon(Icons.receipt_long),
                label: const Text('View All Saved Orders'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Screen 2: My Orders Screen (Fetches from SQLite, ListView.builder, Async delete)
class Task4MyOrdersScreen extends StatefulWidget {
  const Task4MyOrdersScreen({super.key});

  @override
  State<Task4MyOrdersScreen> createState() => _Task4MyOrdersScreenState();
}

class _Task4MyOrdersScreenState extends State<Task4MyOrdersScreen> {
  List<FoodOrder> _orders = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchOrders();
  }

  // Fetch all orders from database on screen load / initState
  Future<void> _fetchOrders() async {
    setState(() => _isLoading = true);
    try {
      final orders = await DatabaseHelper.instance.getOrders();
      setState(() {
        _orders = orders;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading orders: $e')),
        );
      }
    }
  }

  // Delete record from database and call setState to remove from UI immediately
  Future<void> _deleteOrder(FoodOrder order, int index) async {
    if (order.id == null) return;

    // Optimistically store deleted item in case rollback is needed
    final deletedOrder = _orders[index];

    // Update state immediately for instant UI feedback
    setState(() {
      _orders.removeAt(index);
    });

    try {
      await DatabaseHelper.instance.deleteOrder(order.id!);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Order #${order.id} deleted'),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      // Revert UI state if database delete fails
      setState(() {
        _orders.insert(index, deletedOrder);
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to delete order from DB: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Saved Orders (SQLite)'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _orders.isEmpty
              ? const Center(
                  child: Text(
                    'No saved orders found in SQLite',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  itemCount: _orders.length,
                  padding: const EdgeInsets.all(12),
                  itemBuilder: (context, index) {
                    final order = _orders[index];
                    return Dismissible(
                      key: Key('order_${order.id}'),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 20),
                        color: Colors.red,
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (_) => _deleteOrder(order, index),
                      child: Card(
                        elevation: 2,
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.purple.shade100,
                            child: Text(
                              '#${order.id}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.purple,
                              ),
                            ),
                          ),
                          title: Text(
                            order.itemName,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text('Quantity: ${order.quantity}'),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline, color: Colors.red),
                            onPressed: () => _deleteOrder(order, index),
                          ),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
