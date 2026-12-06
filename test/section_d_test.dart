import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/section_d_ai/main_section_d.dart';

void main() {
  testWidgets('Section D: AI SQLite Demo Screen loads', (WidgetTester tester) async {
    await tester.pumpWidget(const SectionDApp());

    expect(find.text('Section D: AI SQLite Demo'), findsOneWidget);
  });
}
