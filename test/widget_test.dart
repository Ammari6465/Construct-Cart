import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../lib/main.dart'; // Use relative path

void main() {
  testWidgets('Product list and quotation form navigation test', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(MyApp());

    // Verify product list items exist
    expect(find.byType(ListView), findsOneWidget);
    expect(find.text('Cement Bag'), findsOneWidget);
    expect(find.text('Steel Rod'), findsOneWidget);

    // Verify the FloatingActionButton is present
    expect(find.byType(FloatingActionButton), findsOneWidget);

    // Tap the FAB to open quotation form
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    // Verify that the quotation form fields appear
    expect(find.text('Get a Quote'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, 'Your Name'), findsOneWidget);
  });
}
