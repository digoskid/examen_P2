import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prueba_parcia2/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('FrequentContactsApp renders empty state', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const FrequentContactsApp());
    await tester.pumpAndSettle();

    expect(find.text('Contactos Frecuentes'), findsOneWidget);
    expect(find.text('Sin contactos frecuentes'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}
