import 'package:double_v_partners/app/presentation/global/widgets/dialogs/addressFormDialog.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:double_v_partners/app/domain/models/address/address.dart';

import '../../../../../test_helpers/test_constants.dart';

void main() {
  group('AddressFormDialog', () {
    testWidgets('should display empty form for new address',
        (WidgetTester tester) async {
      // Arrange
      Address? savedAddress;
      final dialog = AddressFormDialog(
        onSave: (address) {
          savedAddress = address;
        },
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: dialog)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Agregar Dirección'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(3));
      expect(find.text('País'), findsOneWidget);
      expect(find.text('Estado/Provincia'), findsOneWidget);
      expect(find.text('Ciudad'), findsOneWidget);
    });

    testWidgets('should display pre-filled form for existing address',
        (WidgetTester tester) async {
      // Arrange
      final initialAddress = Address(
        id: TestConstants.testAddressId,
        country: TestConstants.testCountry,
        state: TestConstants.testState,
        city: TestConstants.testCity,
      );

      final dialog = AddressFormDialog(
        initialAddress: initialAddress,
        onSave: (_) {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: dialog)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Editar Dirección'), findsOneWidget);
      expect(find.text(TestConstants.testCountry), findsOneWidget);
      expect(find.text(TestConstants.testState), findsOneWidget);
      expect(find.text(TestConstants.testCity), findsOneWidget);
    });

    testWidgets('should validate required fields', (WidgetTester tester) async {
      // Arrange
      final dialog = AddressFormDialog(onSave: (_) {});

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: dialog)));
      await tester.pumpAndSettle();

      // Try to save without entering any data
      await tester.tap(find.text('Guardar'));
      await tester.pump();

      // Assert
      expect(find.text('Ingresa el país'), findsOneWidget);
      expect(find.text('Ingresa el estado'), findsOneWidget);
      expect(find.text('Ingresa la ciudad'), findsOneWidget);
    });

    testWidgets('should save address when form is valid',
        (WidgetTester tester) async {
      // Arrange
      Address? savedAddress;
      final dialog = AddressFormDialog(
        onSave: (address) {
          savedAddress = address;
        },
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: dialog)));
      await tester.pumpAndSettle();

      // Fill the form
      await tester.enterText(
          find.widgetWithText(TextFormField, 'País'), 'Test Country');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Estado/Provincia'), 'Test State');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Ciudad'), 'Test City');

      await tester.tap(find.text('Guardar'));
      await tester.pumpAndSettle();

      // Assert
      expect(savedAddress, isNotNull);
      expect(savedAddress!.country, 'Test Country');
      expect(savedAddress!.state, 'Test State');
      expect(savedAddress!.city, 'Test City');
      expect(savedAddress!.id, isNotNull);
    });

    testWidgets('should generate ID for new address',
        (WidgetTester tester) async {
      // Arrange
      Address? savedAddress;
      final dialog = AddressFormDialog(
        onSave: (address) {
          savedAddress = address;
        },
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: dialog)));
      await tester.pumpAndSettle();

      // Fill and save
      await tester.enterText(
          find.widgetWithText(TextFormField, 'País'), 'Country');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Estado/Provincia'), 'State');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Ciudad'), 'City');

      await tester.tap(find.text('Guardar'));
      await tester.pumpAndSettle();

      // Assert
      expect(savedAddress!.id, isNotNull);
      expect(savedAddress!.id, isNotEmpty);
    });

    testWidgets('should preserve ID when editing address',
        (WidgetTester tester) async {
      // Arrange
      final initialAddress = Address(
        id: TestConstants.testAddressId,
        country: 'Old Country',
        state: 'Old State',
        city: 'Old City',
      );

      Address? savedAddress;
      final dialog = AddressFormDialog(
        initialAddress: initialAddress,
        onSave: (address) {
          savedAddress = address;
        },
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: dialog)));
      await tester.pumpAndSettle();

      // Update fields and save
      await tester.enterText(
          find.widgetWithText(TextFormField, 'País'), 'New Country');
      await tester.tap(find.text('Guardar'));
      await tester.pumpAndSettle();

      // Assert
      expect(savedAddress!.id, TestConstants.testAddressId);
      expect(savedAddress!.country, 'New Country');
    });

    testWidgets('should cancel without saving', (WidgetTester tester) async {
      // Arrange
      var saveCalled = false;
      final dialog = AddressFormDialog(
        onSave: (_) {
          saveCalled = true;
        },
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: dialog)));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Cancelar'));
      await tester.pumpAndSettle();

      // Assert
      expect(saveCalled, isFalse);
    });

    testWidgets('should have correct text field validators',
        (WidgetTester tester) async {
      // Arrange
      final dialog = AddressFormDialog(onSave: (_) {});

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: dialog)));
      await tester.pumpAndSettle();

      // Test country validator
      final countryField = find.widgetWithText(TextFormField, 'País');
      await tester.enterText(countryField, '');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();

      expect(find.text('Ingresa el país'), findsOneWidget);

      // Test state validator
      final stateField = find.widgetWithText(TextFormField, 'Estado/Provincia');
      await tester.enterText(stateField, '');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();

      expect(find.text('Ingresa el estado'), findsOneWidget);

      // Test city validator
      final cityField = find.widgetWithText(TextFormField, 'Ciudad');
      await tester.enterText(cityField, '');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();

      expect(find.text('Ingresa la ciudad'), findsOneWidget);
    });
  });
}