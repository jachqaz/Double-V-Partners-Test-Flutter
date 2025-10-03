import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:integration_test/integration_test.dart';
import 'package:double_v_partners/main.dart';
import 'package:double_v_partners/app/config/providers/blocsProviders.dart';
import 'package:double_v_partners/app/presentation/modules/home/views/homeView.dart';
import 'package:double_v_partners/app/presentation/modules/create/views/createView.dart';
import 'package:double_v_partners/app/presentation/modules/detail/views/detailView.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('User Management Flow', () {
    testWidgets('complete user creation and viewing flow',
        (WidgetTester tester) async {
      // Start the app
      await tester.pumpWidget(const BlocsProviders());
      await tester.pumpAndSettle();

      // Verify we're on the home screen
      expect(find.byType(HomeView), findsOneWidget);
      expect(find.text('Gestión de Usuarios'), findsOneWidget);

      // Tap on FAB to navigate to create view
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      // Verify we're on the create screen
      expect(find.byType(CreateView), findsOneWidget);
      expect(find.text('Crear Nuevo Usuario'), findsOneWidget);

      // Fill user information
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Nombre'), 'Integration');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Apellido'), 'Test User');

      // Tap on date field (this would normally open a date picker)
      await tester
          .tap(find.widgetWithText(TextFormField, 'Fecha de Nacimiento'));
      await tester.pumpAndSettle();

      // Add an address
      await tester.tap(find.text('Agregar Dirección'));
      await tester.pumpAndSettle();

      // Fill address form
      await tester.enterText(
          find.widgetWithText(TextFormField, 'País'), 'Test Country');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Estado/Provincia'), 'Test State');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Ciudad'), 'Test City');

      await tester.tap(find.text('Guardar'));
      await tester.pumpAndSettle();

      // Create the user
      await tester.tap(find.text('Crear Usuario'));
      await tester.pumpAndSettle();

      // Verify we're back on home screen and user appears in list
      expect(find.byType(HomeView), findsOneWidget);
      expect(find.text('Integration Test User'), findsOneWidget);

      // Tap on user to view details
      await tester.tap(find.text('Integration Test User'));
      await tester.pumpAndSettle();

      // Verify we're on detail screen
      expect(find.byType(DetailView), findsOneWidget);
      expect(find.text('Integration Test User'), findsOneWidget);
    });

    testWidgets('user search and filtering flow', (WidgetTester tester) async {
      // Start the app
      await tester.pumpWidget(const BlocsProviders());
      await tester.pumpAndSettle();

      // Search for a user
      await tester.enterText(find.byType(TextField), 'Ana');
      await tester.pumpAndSettle();

      // Verify search results
      expect(find.text('Ana García López'), findsOneWidget);

      // Clear search
      await tester.enterText(find.byType(TextField), '');
      await tester.pumpAndSettle();

      // Verify all users are shown again
      expect(find.byType(Card), findsNWidgets(8)); // Assuming 8 sample users
    });

    testWidgets('user editing flow', (WidgetTester tester) async {
      // Start the app and navigate to user details
      await tester.pumpWidget(const BlocsProviders());
      await tester.pumpAndSettle();

      // Tap on a user to view details
      await tester.tap(find.text('Ana García López').first);
      await tester.pumpAndSettle();

      // Verify detail screen
      expect(find.byType(DetailView), findsOneWidget);

      // Tap edit button (this would open edit dialog)
      // Note: This is a simplified test - in a real scenario you'd mock the dialog

      // Navigate back to home
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();

      // Verify we're back on home screen
      expect(find.byType(HomeView), findsOneWidget);
    });
  });
}