import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:integration_test/integration_test.dart';
import 'package:go_router/go_router.dart';
import 'package:double_v_partners/main.dart';
import 'package:double_v_partners/app/config/providers/blocsProviders.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('App Navigation', () {
    testWidgets('navigate between all main screens',
        (WidgetTester tester) async {
      // Start the app
      await tester.pumpWidget(const BlocsProviders());
      await tester.pumpAndSettle();

      // Verify initial route is home
      expect(find.text('Gestión de Usuarios'), findsOneWidget);

      // Navigate to create screen using FAB
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      // Verify create screen
      expect(find.text('Crear Nuevo Usuario'), findsOneWidget);

      // Navigate back to home
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();

      // Verify home screen
      expect(find.text('Gestión de Usuarios'), findsOneWidget);

      // Navigate to user details
      await tester.tap(find.text('Ana García López').first);
      await tester.pumpAndSettle();

      // Verify detail screen
      expect(find.text('Detalles del Usuario'), findsOneWidget);

      // Navigate back to home
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();

      // Verify home screen
      expect(find.text('Gestión de Usuarios'), findsOneWidget);
    });

    testWidgets('handle deep linking to user details',
        (WidgetTester tester) async {
      // This test would verify that deep links work correctly
      // For example: /detail/user_123 should open the detail view for user_123

      // Note: This would require setting up GoRouter with deep linking
      // and testing the route configuration
    });

    testWidgets('maintain state during navigation',
        (WidgetTester tester) async {
      // Start the app
      await tester.pumpWidget(const BlocsProviders());
      await tester.pumpAndSettle();

      // Perform a search
      await tester.enterText(find.byType(TextField), 'Carlos');
      await tester.pumpAndSettle();

      // Verify search results
      expect(find.text('Carlos Rodríguez Méndez'), findsOneWidget);

      // Navigate away and back
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();

      // Verify search state is maintained
      expect(find.text('Carlos Rodríguez Méndez'), findsOneWidget);
    });

    testWidgets('handle browser back button', (WidgetTester tester) async {
      // This test would verify that the browser back button
      // works correctly in web version

      // Note: This requires testing the GoRouter's pop behavior
    });
  });
}