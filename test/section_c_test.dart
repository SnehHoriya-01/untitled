import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:untitled/main_section_c.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  testWidgets('Section C: Browse tab displays food items and navigates to detail', (WidgetTester tester) async {
    await tester.pumpWidget(const SectionCApp());

    expect(find.text('Smart Services — Browse Food'), findsOneWidget);
    expect(find.text('Truffle Mushroom Burger'), findsOneWidget);

    // Tap food item to navigate to detail screen
    await tester.tap(find.text('Truffle Mushroom Burger'));
    await tester.pump();
    await tester.pump();

    expect(find.text('\$14.99'), findsOneWidget);
    expect(find.text('Description'), findsOneWidget);
  });
}
