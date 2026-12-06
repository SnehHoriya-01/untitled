import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/main_task3.dart';

void main() {
  testWidgets('Task 3: Long press adds restaurant to Favourites tab', (WidgetTester tester) async {
    await tester.pumpWidget(const Task3App());

    // Switch to Favourites tab to verify empty state
    await tester.tap(find.text('Favourites'));
    await tester.pump();

    expect(find.text('No favourites yet'), findsOneWidget);

    // Switch back to Restaurants tab
    await tester.tap(find.text('Restaurants'));
    await tester.pump();

    // Long press first restaurant card
    await tester.longPress(find.text('Bella Italia Bistro'));
    await tester.pump();

    // Switch to Favourites tab to verify item was added
    await tester.tap(find.text('Favourites'));
    await tester.pump();

    expect(find.text('No favourites yet'), findsNothing);
    expect(find.text('Bella Italia Bistro'), findsOneWidget);
  });
}
