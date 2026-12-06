import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/section_b_task3/main_task3.dart';

void main() {
  testWidgets('Task 3: Long press adds restaurant to Favourites tab', (WidgetTester tester) async {
    await tester.pumpWidget(const Task3App());

    await tester.tap(find.text('Favourites'));
    await tester.pump();

    expect(find.text('No favourites yet'), findsOneWidget);

    await tester.tap(find.text('Restaurants'));
    await tester.pump();

    await tester.longPress(find.text('Bella Italia Bistro'));
    await tester.pump();

    await tester.tap(find.text('Favourites'));
    await tester.pump();

    expect(find.text('No favourites yet'), findsNothing);
    expect(find.text('Bella Italia Bistro'), findsOneWidget);
  });
}
