import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uniqlo_app/main.dart';

void main() {
  testWidgets('shows product grid and filters by category', (tester) async {
    await tester.pumpWidget(const UniqloApp());

    expect(find.byType(GridView), findsOneWidget);
    expect(find.text('10 items'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Polo'));
    await tester.pumpAndSettle();
    expect(find.text('2 items'), findsOneWidget);
  });

  testWidgets('adds a product to the cart', (tester) async {
    await tester.pumpWidget(const UniqloApp());

    await tester.tap(find.byIcon(Icons.add_shopping_cart).first);
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
  });
}
