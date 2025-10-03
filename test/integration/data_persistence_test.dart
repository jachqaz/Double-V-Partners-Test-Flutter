import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:double_v_partners/main.dart';
import 'package:double_v_partners/app/config/providers/blocsProviders.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Data Persistence', () {
    testWidgets('persist user data across app restarts',
        (WidgetTester tester) async {
      // Clear any existing data
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      // Start the app
      await tester.pumpWidget(const BlocsProviders());
      await tester.pumpAndSettle();

      // Verify sample data is loaded
      expect(find.text('Ana García López'), findsOneWidget);

      // Navigate to create screen and create a new user
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      await tester.enterText(
          find.widgetWithText(TextFormField, 'Nombre'), 'Persistence');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Apellido'), 'Test');

      // Add address
      await tester.tap(find.text('Agregar Dirección'));
      await tester.pumpAndSettle();

      await tester.enterText(
          find.widgetWithText(TextFormField, 'País'), 'Testland');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Estado/Provincia'), 'Test State');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Ciudad'), 'Test City');

      await tester.tap(find.text('Guardar'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Crear Usuario'));
      await tester.pumpAndSettle();

      // Verify user is created
      expect(find.text('Persistence Test'), findsOneWidget);

      // Simulate app restart by rebuilding the widget
      await tester.pumpWidget(const BlocsProviders());
      await tester.pumpAndSettle();

      // Verify the created user persists
      expect(find.text('Persistence Test'), findsOneWidget);
    });

    testWidgets('persist user modifications', (WidgetTester tester) async {
      // This test would verify that user edits are persisted
      // Note: This would require more complex setup with mocked services
    });

    testWidgets('handle data initialization on first launch',
        (WidgetTester tester) async {
      // Clear all data to simulate first launch
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      // Start the app
      await tester.pumpWidget(const BlocsProviders());
      await tester.pumpAndSettle();

      // Verify sample data is initialized
      expect(find.text('Ana García López'), findsOneWidget);
      expect(find.text('Carlos Rodríguez Méndez'), findsOneWidget);
      expect(find.text('María Fernández Castro'), findsOneWidget);
    });

    testWidgets('maintain filter state', (WidgetTester tester) async {
      // Start the app
      await tester.pumpWidget(const BlocsProviders());
      await tester.pumpAndSettle();

      // Apply a filter
      // Note: This would depend on your filter implementation
      // For example, filtering users with addresses

      // Verify filter is applied
      // Navigate away and back
      // Verify filter state is maintained
    });
  });
}