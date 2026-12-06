import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/section_b_task1/main_task1.dart';

void main() {
  testWidgets('Task 1: Restaurant List renders and navigates to Detail screen', (WidgetTester tester) async {
    await tester.pumpWidget(const Task1App());

    expect(find.text('Task 1: Restaurants'), findsOneWidget);
    expect(find.text('Bella Italia Bistro'), findsOneWidget);

    await tester.tap(find.text('Bella Italia Bistro'));
    await tester.pumpAndSettle();

    expect(find.text('Restaurant Details'), findsOneWidget);
    expect(find.text('Italian & Pasta'), findsOneWidget);
    expect(find.text('4.8 / 5.0'), findsOneWidget);
  });
}
