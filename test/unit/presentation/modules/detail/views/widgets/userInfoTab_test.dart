import 'package:double_v_partners/app/presentation/modules/detail/views/widgets/userInfoTab.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:double_v_partners/app/domain/models/user/user.dart';

import '../../../../../../test_helpers/test_data_generator.dart';

void main() {
  group('UserInfoTab', () {
    testWidgets('should display user information correctly',
        (WidgetTester tester) async {
      // Arrange
      final user = TestDataGenerator.createTestUser(
        id: 'user_123',
        name: 'John',
        lastname: 'Doe',
        birthDate: DateTime(1990, 5, 15),
        addresses: [
          TestDataGenerator.createTestAddress(),
          TestDataGenerator.createTestAddress(),
        ],
      );

      final widget = UserInfoTab(user: user);

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Información Personal'), findsOneWidget);
      expect(find.text('ID Usuario'), findsOneWidget);
      expect(find.text('user_123'), findsOneWidget);
      expect(find.text('Nombre'), findsOneWidget);
      expect(find.text('John'), findsOneWidget);
      expect(find.text('Apellido'), findsOneWidget);
      expect(find.text('Doe'), findsOneWidget);
      expect(find.text('Fecha de Nacimiento'), findsOneWidget);
      expect(find.text('15/5/1990'), findsOneWidget);
      expect(find.text('Edad'), findsOneWidget);
      expect(find.text('años'), findsOneWidget);
    });

    testWidgets('should display user information in compact mode',
        (WidgetTester tester) async {
      // Arrange
      final user = TestDataGenerator.createTestUser();
      final widget = UserInfoTab(user: user, isCompact: true);

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      // In compact mode, section title should not be displayed
      expect(find.text('Información Personal'), findsNothing);
    });

    testWidgets('should handle user with null values',
        (WidgetTester tester) async {
      // Arrange
      final user = User(
        id: null,
        name: null,
        lastname: null,
        birthDate: null,
        addresses: null,
      );

      final widget = UserInfoTab(user: user);

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(
          find.text('N/A'), findsNWidgets(4)); // ID, Name, Lastname, BirthDate
      expect(find.text('0 años'), findsOneWidget); // Age with null birthDate
    });

    testWidgets('should calculate age correctly', (WidgetTester tester) async {
      // Arrange
      final now = DateTime.now();
      final birthDate = DateTime(now.year - 25, now.month, now.day);
      final user = TestDataGenerator.createTestUser(birthDate: birthDate);

      final widget = UserInfoTab(user: user);

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('25 años'), findsOneWidget);
    });

    testWidgets('should have correct card styling',
        (WidgetTester tester) async {
      // Arrange
      final user = TestDataGenerator.createTestUser();
      final widget = UserInfoTab(user: user);

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(Card), findsOneWidget);

      final card = tester.widget<Card>(find.byType(Card));
      expect(card.elevation, 2);
      expect(card.shape, isA<RoundedRectangleBorder>());
    });

    testWidgets('should display information in two-column layout',
        (WidgetTester tester) async {
      // Arrange
      final user = TestDataGenerator.createTestUser();
      final widget = UserInfoTab(user: user);

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      // Each info row should have a label and value
      expect(find.text('ID Usuario:'), findsOneWidget);
      expect(find.text('Nombre:'), findsOneWidget);
      expect(find.text('Apellido:'), findsOneWidget);
      expect(find.text('Fecha de Nacimiento:'), findsOneWidget);
      expect(find.text('Edad:'), findsOneWidget);
    });

    testWidgets('should handle user with empty addresses',
        (WidgetTester tester) async {
      // Arrange
      final user = TestDataGenerator.createTestUser(addresses: []);

      final widget = UserInfoTab(user: user);

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      // Age calculation should still work with empty addresses
      expect(find.text('años'), findsOneWidget);
    });
  });
}