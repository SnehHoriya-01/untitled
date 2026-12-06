import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/main_task4.dart';

void main() {
  testWidgets('Task 4: Place Order form validates item and quantity', (WidgetTester tester) async {
    await tester.pumpWidget(const Task4App());

    expect(find.text('Place New Order'), findsOneWidget);

    // Tap save with empty inputs
    await tester.tap(find.text('Save Order to SQLite'));
    await tester.pump();

    expect(find.text('Item name cannot be empty'), findsOneWidget);
    expect(find.text('Quantity cannot be empty'), findsOneWidget);

    // Enter invalid non-positive quantity
    await tester.enterText(find.byType(TextFormField).first, 'Cheeseburger');
    await tester.enterText(find.byType(TextFormField).last, '0');
    await tester.tap(find.text('Save Order to SQLite'));
    await tester.pump();

    expect(find.text('Please enter a valid positive integer quantity'), findsOneWidget);
  });
}
