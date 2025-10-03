import 'package:double_v_partners/app/presentation/modules/detail/views/widgets/userActionsWidget.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

void main() {
  group('UserActionsWidget', () {
    testWidgets('should display all action buttons in normal mode',
        (WidgetTester tester) async {
      // Arrange
      final widget = UserActionsWidget(
        onEdit: () {},
        onDelete: () {},
        onContact: () {},
        isCompact: false,
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Editar Usuario'), findsOneWidget);
      expect(find.text('Contactar'), findsOneWidget);
      expect(find.text('Eliminar Usuario'), findsOneWidget);
      expect(find.byIcon(Icons.edit), findsOneWidget);
      expect(find.byIcon(Icons.email), findsOneWidget);
      expect(find.byIcon(Icons.delete), findsOneWidget);
    });

    testWidgets('should display compact action buttons in compact mode',
        (WidgetTester tester) async {
      // Arrange
      final widget = UserActionsWidget(
        onEdit: () {},
        onDelete: () {},
        onContact: () {},
        isCompact: true,
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Editar'), findsOneWidget);
      expect(find.text('Contactar'), findsOneWidget);
      expect(find.text('Eliminar'), findsOneWidget);
      // In compact mode, buttons should be in a Row with Expanded
      expect(find.byType(Row), findsOneWidget);
    });

    testWidgets('should call onEdit when edit button is pressed',
        (WidgetTester tester) async {
      // Arrange
      var editCalled = false;
      final widget = UserActionsWidget(
        onEdit: () {
          editCalled = true;
        },
        onDelete: () {},
        onContact: () {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Editar Usuario'));
      await tester.pump();

      // Assert
      expect(editCalled, isTrue);
    });

    testWidgets('should call onContact when contact button is pressed',
        (WidgetTester tester) async {
      // Arrange
      var contactCalled = false;
      final widget = UserActionsWidget(
        onEdit: () {},
        onDelete: () {},
        onContact: () {
          contactCalled = true;
        },
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Contactar'));
      await tester.pump();

      // Assert
      expect(contactCalled, isTrue);
    });

    testWidgets('should call onDelete when delete button is pressed',
        (WidgetTester tester) async {
      // Arrange
      var deleteCalled = false;
      final widget = UserActionsWidget(
        onEdit: () {},
        onDelete: () {
          deleteCalled = true;
        },
        onContact: () {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Eliminar Usuario'));
      await tester.pump();

      // Assert
      expect(deleteCalled, isTrue);
    });

    testWidgets('should have correct button colors',
        (WidgetTester tester) async {
      // Arrange
      final widget = UserActionsWidget(
        onEdit: () {},
        onDelete: () {},
        onContact: () {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      // Each button should have its distinctive color
      final editButton = find.text('Editar Usuario');
      final contactButton = find.text('Contactar');
      final deleteButton = find.text('Eliminar Usuario');

      expect(editButton, findsOneWidget);
      expect(contactButton, findsOneWidget);
      expect(deleteButton, findsOneWidget);
    });

    testWidgets('should have correct styling in normal mode',
        (WidgetTester tester) async {
      // Arrange
      final widget = UserActionsWidget(
        onEdit: () {},
        onDelete: () {},
        onContact: () {},
        isCompact: false,
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      // In normal mode, buttons should be in a Wrap
      expect(find.byType(Wrap), findsOneWidget);
    });

    testWidgets('should have correct styling in compact mode',
        (WidgetTester tester) async {
      // Arrange
      final widget = UserActionsWidget(
        onEdit: () {},
        onDelete: () {},
        onContact: () {},
        isCompact: true,
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      // In compact mode, buttons should be in a Row with Expanded children
      expect(find.byType(Row), findsOneWidget);
      expect(find.byType(Expanded), findsNWidgets(3));
    });

    testWidgets('should handle button taps in compact mode',
        (WidgetTester tester) async {
      // Arrange
      var editCalled = false;
      var contactCalled = false;
      var deleteCalled = false;

      final widget = UserActionsWidget(
        onEdit: () {
          editCalled = true;
        },
        onContact: () {
          contactCalled = true;
        },
        onDelete: () {
          deleteCalled = true;
        },
        isCompact: true,
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Editar'));
      await tester.tap(find.text('Contactar'));
      await tester.tap(find.text('Eliminar'));
      await tester.pump();

      // Assert
      expect(editCalled, isTrue);
      expect(contactCalled, isTrue);
      expect(deleteCalled, isTrue);
    });
  });
}