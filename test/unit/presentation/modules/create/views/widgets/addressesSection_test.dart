import 'package:double_v_partners/app/presentation/modules/create/views/widgets/AddressesSection.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:double_v_partners/app/domain/models/address/address.dart';

import '../../../../../../test_helpers/test_data_generator.dart';

void main() {
  group('AddressesSection', () {
    testWidgets('should display empty state when no addresses',
        (WidgetTester tester) async {
      // Arrange
      final widget = AddressesSection(
        addresses: [],
        onAddAddress: () {},
        onEditAddress: (_, __) {},
        onDeleteAddress: (_) {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Direcciones'), findsOneWidget);
      expect(find.text('No hay direcciones agregadas'), findsOneWidget);
      expect(find.text('Agrega al menos una dirección para crear el usuario'),
          findsOneWidget);
      expect(find.byIcon(Icons.location_off), findsOneWidget);
    });

    testWidgets('should display addresses list when addresses exist',
        (WidgetTester tester) async {
      // Arrange
      final addresses = [
        TestDataGenerator.createTestAddress(
            city: 'City1', state: 'State1', country: 'Country1'),
        TestDataGenerator.createTestAddress(
            city: 'City2', state: 'State2', country: 'Country2'),
      ];

      final widget = AddressesSection(
        addresses: addresses,
        onAddAddress: () {},
        onEditAddress: (_, __) {},
        onDeleteAddress: (_) {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Direcciones'), findsOneWidget);
      expect(find.text('2'), findsOneWidget); // Address count badge
      expect(find.text('City1'), findsOneWidget);
      expect(find.text('State1'), findsOneWidget);
      expect(find.text('Country1'), findsOneWidget);
      expect(find.text('City2'), findsOneWidget);
      expect(find.text('State2'), findsOneWidget);
      expect(find.text('Country2'), findsOneWidget);
      expect(find.byIcon(Icons.edit), findsNWidgets(2));
      expect(find.byIcon(Icons.delete), findsNWidgets(2));
    });

    testWidgets('should call onAddAddress when add button is pressed',
        (WidgetTester tester) async {
      // Arrange
      var addAddressCalled = false;
      final widget = AddressesSection(
        addresses: [],
        onAddAddress: () {
          addAddressCalled = true;
        },
        onEditAddress: (_, __) {},
        onDeleteAddress: (_) {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Agregar Dirección'));
      await tester.pump();

      // Assert
      expect(addAddressCalled, isTrue);
    });

    testWidgets('should call onEditAddress when edit button is pressed',
        (WidgetTester tester) async {
      // Arrange
      Address? editedAddress;
      int? editedIndex;

      final addresses = [
        TestDataGenerator.createTestAddress(city: 'Test City')
      ];
      final widget = AddressesSection(
        addresses: addresses,
        onAddAddress: () {},
        onEditAddress: (address, index) {
          editedAddress = address;
          editedIndex = index;
        },
        onDeleteAddress: (_) {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.edit).first);
      await tester.pump();

      // Assert
      expect(editedAddress, isNotNull);
      expect(editedAddress!.city, 'Test City');
      expect(editedIndex, 0);
    });

    testWidgets('should call onDeleteAddress when delete button is pressed',
        (WidgetTester tester) async {
      // Arrange
      int? deletedIndex;

      final addresses = [TestDataGenerator.createTestAddress()];
      final widget = AddressesSection(
        addresses: addresses,
        onAddAddress: () {},
        onEditAddress: (_, __) {},
        onDeleteAddress: (index) {
          deletedIndex = index;
        },
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.delete).first);
      await tester.pump();

      // Assert
      expect(deletedIndex, 0);
    });

    testWidgets('should display correct address numbers',
        (WidgetTester tester) async {
      // Arrange
      final addresses = [
        TestDataGenerator.createTestAddress(),
        TestDataGenerator.createTestAddress(),
        TestDataGenerator.createTestAddress(),
      ];

      final widget = AddressesSection(
        addresses: addresses,
        onAddAddress: () {},
        onEditAddress: (_, __) {},
        onDeleteAddress: (_) {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('1'), findsOneWidget); // First address number
      expect(find.text('2'), findsOneWidget); // Second address number
      expect(find.text('3'), findsOneWidget); // Third address number
    });

    testWidgets('should handle addresses with null values',
        (WidgetTester tester) async {
      // Arrange
      final addresses = [
        Address(id: '1', country: null, state: null, city: null),
      ];

      final widget = AddressesSection(
        addresses: addresses,
        onAddAddress: () {},
        onEditAddress: (_, __) {},
        onDeleteAddress: (_) {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Ciudad no especificada'), findsOneWidget);
      expect(find.text('Estado no especificado'), findsOneWidget);
      expect(find.text('País no especificado'), findsOneWidget);
    });

    testWidgets('should have correct styling', (WidgetTester tester) async {
      // Arrange
      final widget = AddressesSection(
        addresses: [],
        onAddAddress: () {},
        onEditAddress: (_, __) {},
        onDeleteAddress: (_) {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.byIcon(Icons.location_on), findsOneWidget);
      expect(find.byType(Card), findsOneWidget);

      final addButton =
          find.widgetWithText(ElevatedButton, 'Agregar Dirección');
      expect(addButton, findsOneWidget);
    });
  });
}