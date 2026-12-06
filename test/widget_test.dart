import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/main.dart';

void main() {
  testWidgets('M6-A1 Assessment Dashboard launches successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FoodDeliveryAssessmentApp());

    // Verify that assessment dashboard title is found
    expect(find.text('M6-A1 Assessment Dashboard'), findsOneWidget);
    expect(find.text('Smart Services Food Delivery'), findsOneWidget);
  });
}
