import 'package:double_v_partners/app/presentation/modules/create/views/widgets/createButtonWidget.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

void main() {
  group('CreateButtonWidget', () {
    testWidgets('should be enabled when form is valid and not loading',
        (WidgetTester tester) async {
      // Arrange
      var onCreateCalled = false;
      final widget = CreateButtonWidget(
        isFormValid: true,
        isLoading: false,
        onCreate: () {
          onCreateCalled = true;
        },
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Crear Usuario'));
      await tester.pump();

      // Assert
      expect(onCreateCalled, isTrue);

      final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      expect(button.enabled, isTrue);
    });

    testWidgets('should be disabled when form is invalid',
        (WidgetTester tester) async {
      // Arrange
      var onCreateCalled = false;
      final widget = CreateButtonWidget(
        isFormValid: false,
        isLoading: false,
        onCreate: () {
          onCreateCalled = true;
        },
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Try to tap disabled button
      await tester.tap(find.text('Crear Usuario'), warnIfMissed: false);
      await tester.pump();

      // Assert
      expect(onCreateCalled, isFalse);

      final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      expect(button.enabled, isFalse);
    });

    testWidgets('should be disabled when loading', (WidgetTester tester) async {
      // Arrange
      var onCreateCalled = false;
      final widget = CreateButtonWidget(
        isFormValid: true,
        isLoading: true,
        onCreate: () {
          onCreateCalled = true;
        },
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Try to tap disabled button
      await tester.tap(find.text('Crear Usuario'), warnIfMissed: false);
      await tester.pump();

      // Assert
      expect(onCreateCalled, isFalse);

      final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      expect(button.enabled, isFalse);
    });

    testWidgets('should show loading indicator when isLoading is true',
        (WidgetTester tester) async {
      // Arrange
      final widget = CreateButtonWidget(
        isFormValid: true,
        isLoading: true,
        onCreate: () {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Crear Usuario'), findsNothing);
    });

    testWidgets('should show text when not loading',
        (WidgetTester tester) async {
      // Arrange
      final widget = CreateButtonWidget(
        isFormValid: true,
        isLoading: false,
        onCreate: () {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(find.text('Crear Usuario'), findsOneWidget);
    });

    testWidgets('should have correct styling when enabled',
        (WidgetTester tester) async {
      // Arrange
      final widget = CreateButtonWidget(
        isFormValid: true,
        isLoading: false,
        onCreate: () {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      expect(button.style?.backgroundColor, isNotNull);
    });

    testWidgets('should have correct styling when disabled',
        (WidgetTester tester) async {
      // Arrange
      final widget = CreateButtonWidget(
        isFormValid: false,
        isLoading: false,
        onCreate: () {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      expect(button.enabled, isFalse);
    });

    testWidgets('should have full width', (WidgetTester tester) async {
      // Arrange
      final widget = CreateButtonWidget(
        isFormValid: true,
        isLoading: false,
        onCreate: () {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      final sizedBox = tester.widget<SizedBox>(find.byType(SizedBox).first);
      expect(sizedBox.width, double.infinity);
    });
  });
}