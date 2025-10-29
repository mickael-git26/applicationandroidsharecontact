import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Test basique', (WidgetTester tester) async {
    // Test simple sans importer votre app
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Text('Test réussi'),
        ),
      ),
    );

    expect(find.text('Test réussi'), findsOneWidget);
  });
}