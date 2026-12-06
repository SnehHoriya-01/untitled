import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/food_order.dart';

/// Section D: AI-Augmented Learning Demo Screen
/// Demonstrates SQLite operations, initial seed check, dialog update, and async delete.

class SectionDAiDemoScreen extends StatefulWidget {
  const SectionDAiDemoScreen({super.key});

  @override
  State<SectionDAiDemoScreen> createState() => _SectionDAiDemoScreenState();
}

class _SectionDAiDemoScreenState extends State<SectionDAiDemoScreen> {
  List<FoodOrder> _orders = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeAndFetchData();
  }

  Future<void> _initializeAndFetchData() async {
    setState(() => _isLoading = true);

    // STEP 2 CORRECTION: Check if table is empty before inserting sample records
    await DatabaseHelper.instance.seedInitialOrdersIfEmpty();

    final orders = await DatabaseHelper.instance.getOrders();

    if (mounted) {
      setState(() {
        _orders = orders;
        _isLoading = false;
      });
    }
  }

  // Update operation: dialog to update quantity with proper await & setState
  Future<void> _showUpdateQuantityDialog(FoodOrder order) async {
    final controller = TextEditingController(text: order.quantity.toString());

    final newQuantity = await showDialog<int>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Update Quantity for ${order.itemName}'),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'New Quantity',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, null),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final qty = int.tryParse(controller.text.trim());
                if (qty != null && qty > 0) {
                  Navigator.pop(context, qty);
                }
              },
              child: const Text('Update'),
            ),
          ],
        );
      },
    );

    if (newQuantity != null && order.id != null) {
      // Perform database update with await
      await DatabaseHelper.instance.updateOrderQuantity(order.id!, newQuantity);

      // Refresh list from SQLite database and update state
      final updatedOrders = await DatabaseHelper.instance.getOrders();
      if (mounted) {
        setState(() {
          _orders = updatedOrders;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Updated ${order.itemName} quantity to $newQuantity')),
        );
      }
    }
  }

  // Delete operation with proper async/await handling and immediate UI refresh
  Future<void> _deleteOrder(int orderId, int index) async {
    final deletedOrder = _orders[index];

    // Immediate UI update
    setState(() {
      _orders.removeAt(index);
    });

    try {
      await DatabaseHelper.instance.deleteOrder(orderId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Deleted order #$orderId')),
        );
      }
    } catch (e) {
      // Rollback if DB write fails
      setState(() {
        _orders.insert(index, deletedOrder);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Section D: AI SQLite Demo'),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  color: Colors.blueGrey.shade50,
                  child: const Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.blueGrey),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Tap a record to update quantity. Tap the delete icon to remove. Seeded on 1st launch only.',
                          style: TextStyle(fontSize: 13, color: Colors.blueGrey),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: _orders.isEmpty
                      ? const Center(child: Text('No order records in database.'))
                      : ListView.builder(
                          itemCount: _orders.length,
                          padding: const EdgeInsets.all(12),
                          itemBuilder: (context, index) {
                            final order = _orders[index];
                            return Card(
                              elevation: 2,
                              margin: const EdgeInsets.symmetric(vertical: 6),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: Colors.blueGrey.shade100,
                                  child: Text(
                                    '#${order.id}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blueGrey,
                                    ),
                                  ),
                                ),
                                title: Text(
                                  order.itemName,
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                                subtitle: Text('Quantity: ${order.quantity} (Tap to edit)'),
                                trailing: IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () {
                                    if (order.id != null) {
                                      _deleteOrder(order.id!, index);
                                    }
                                  },
                                ),
                                onTap: () => _showUpdateQuantityDialog(order),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}
