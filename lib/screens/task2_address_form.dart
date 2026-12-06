import 'package:flutter/material.dart';

/// Task 2: Delivery Address Form with Validation
/// Form widgets with state & validation logic.

class Task2AddressFormScreen extends StatefulWidget {
  const Task2AddressFormScreen({super.key});

  @override
  State<Task2AddressFormScreen> createState() => _Task2AddressFormScreenState();
}

class _Task2AddressFormScreenState extends State<Task2AddressFormScreen> {
  // GlobalKey to uniquely identify the Form widget and enable validation
  final _formKey = GlobalKey<FormState>();

  // TextEditingControllers for address and phone fields
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  // State variables for submitted summary display
  String? _submittedAddress;
  String? _submittedPhone;

  @override
  void dispose() {
    // Clean up controllers when widget is removed from tree to prevent memory leaks
    _addressController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _submitForm() {
    // Validate form fields using GlobalKey
    if (_formKey.currentState!.validate()) {
      // Save form state and update state without navigating away
      setState(() {
        _submittedAddress = _addressController.text.trim();
        _submittedPhone = _phoneController.text.trim();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Address and Phone Number submitted successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task 2: Checkout Address'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Enter Delivery Details',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 16),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  // Address Field Validation
                  TextFormField(
                    controller: _addressController,
                    decoration: const InputDecoration(
                      labelText: 'Delivery Address',
                      hintText: 'e.g. 123 Main Street, Apt 4B',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.location_on),
                    ),
                    maxLines: 2,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a delivery address';
                      }
                      return null; // Valid
                    },
                  ),
                  const SizedBox(height: 16),

                  // Phone Number Validation (Exactly 10 numeric digits)
                  TextFormField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Phone Number',
                      hintText: '10-digit mobile number',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.phone),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a phone number';
                      }
                      final trimmed = value.trim();
                      final phoneRegex = RegExp(r'^\d{10}$');
                      if (!phoneRegex.hasMatch(trimmed)) {
                        return 'Phone number must contain exactly 10 digits';
                      }
                      return null; // Valid
                    },
                  ),
                  const SizedBox(height: 20),

                  // Submit Button
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      minimumSize: const Size.fromHeight(50),
                    ),
                    onPressed: _submitForm,
                    icon: const Icon(Icons.check_circle),
                    label: const Text(
                      'Confirm & Submit Address',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Summary Widget below form (displays via setState on valid submission)
            if (_submittedAddress != null && _submittedPhone != null) ...[
              Card(
                color: Colors.teal.shade50,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.teal.shade300, width: 1.5),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.verified, color: Colors.teal),
                          SizedBox(width: 8),
                          Text(
                            'Submitted Delivery Summary',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.teal,
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 20),
                      Text(
                        'Address:',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[700],
                        ),
                      ),
                      Text(
                        _submittedAddress!,
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Phone Number:',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[700],
                        ),
                      ),
                      Text(
                        _submittedPhone!,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
