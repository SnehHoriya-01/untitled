import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/main_task1.dart';

void main() {
  testWidgets('Task 1: Restaurant List renders and navigates to Detail screen', (WidgetTester tester) async {
    await tester.pumpWidget(const Task1App());

    // Verify Task 1 home screen title
    expect(find.text('Task 1: Restaurants'), findsOneWidget);

    // Verify restaurant items present
    expect(find.text('Bella Italia Bistro'), findsOneWidget);

    // Tap restaurant item to navigate to detail screen
    await tester.tap(find.text('Bella Italia Bistro'));
    await tester.pumpAndSettle();

    // Verify detail screen received route arguments
    expect(find.text('Restaurant Details'), findsOneWidget);
    expect(find.text('Italian & Pasta'), findsOneWidget);
    expect(find.text('4.8 / 5.0'), findsOneWidget);
  });
}
