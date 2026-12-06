import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/main_task2.dart';

void main() {
  testWidgets('Task 2: Delivery Address Form validates address & phone number', (WidgetTester tester) async {
    await tester.pumpWidget(const Task2App());

    // Verify form title
    expect(find.text('Task 2: Checkout Address'), findsOneWidget);

    // Tap submit button with empty fields
    await tester.tap(find.text('Confirm & Submit Address'));
    await tester.pump();

    // Verify inline error messages appear
    expect(find.text('Please enter a delivery address'), findsOneWidget);
    expect(find.text('Please enter a phone number'), findsOneWidget);

    // Enter invalid phone number (less than 10 digits)
    await tester.enterText(find.byType(TextFormField).first, '123 Main Street');
    await tester.enterText(find.byType(TextFormField).last, '12345');
    await tester.tap(find.text('Confirm & Submit Address'));
    await tester.pump();

    expect(find.text('Phone number must contain exactly 10 digits'), findsOneWidget);

    // Enter valid 10-digit phone number
    await tester.enterText(find.byType(TextFormField).last, '9876543210');
    await tester.tap(find.text('Confirm & Submit Address'));
    await tester.pumpAndSettle();

    // Verify summary appears via setState without navigating away
    expect(find.text('Submitted Delivery Summary'), findsOneWidget);
    expect(find.text('9876543210'), findsNWidgets(2)); // EditableText + Summary Text
  });
}
