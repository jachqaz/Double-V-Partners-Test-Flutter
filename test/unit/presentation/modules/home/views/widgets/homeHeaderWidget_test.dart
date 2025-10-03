import 'package:double_v_partners/app/presentation/modules/home/views/widgets/homeHeaderWidget.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

void main() {
  group('HomeHeaderWidget', () {
    testWidgets('should display search field and title',
        (WidgetTester tester) async {
      // Arrange
      final searchController = TextEditingController();
      final widget = HomeHeaderWidget(
        onSearchChanged: () {},
        searchController: searchController,
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Buscar por nombre...'), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);
      expect(find.byIcon(Icons.search), findsOneWidget);
    });

    testWidgets('should call onSearchChanged when text changes',
        (WidgetTester tester) async {
      // Arrange
      var searchChangedCalled = false;
      final searchController = TextEditingController();
      final widget = HomeHeaderWidget(
        onSearchChanged: () {
          searchChangedCalled = true;
        },
        searchController: searchController,
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'test query');
      await tester.pump();

      // Assert
      expect(searchChangedCalled, isTrue);
      expect(searchController.text, 'test query');
    });

    testWidgets('should display stats badge', (WidgetTester tester) async {
      // Arrange
      final searchController = TextEditingController();
      final widget = HomeHeaderWidget(
        onSearchChanged: () {},
        searchController: searchController,
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.byIcon(Icons.people), findsOneWidget);
      expect(find.text('usuarios'), findsOneWidget);
    });

    testWidgets('should have correct styling', (WidgetTester tester) async {
      // Arrange
      final searchController = TextEditingController();
      final widget = HomeHeaderWidget(
        onSearchChanged: () {},
        searchController: searchController,
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      final textField = tester.widget<TextField>(find.byType(TextField));
      expect(textField.decoration?.hintText, 'Buscar por nombre...');
      expect(textField.decoration?.prefixIcon, isNotNull);
    });

    testWidgets('should handle empty search query',
        (WidgetTester tester) async {
      // Arrange
      final searchController = TextEditingController();
      final widget = HomeHeaderWidget(
        onSearchChanged: () {},
        searchController: searchController,
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Clear any existing text and verify
      searchController.clear();
      await tester.pump();

      // Assert
      expect(searchController.text, isEmpty);
    });

    testWidgets('should maintain search controller state',
        (WidgetTester tester) async {
      // Arrange
      final searchController = TextEditingController(text: 'initial');
      final widget = HomeHeaderWidget(
        onSearchChanged: () {},
        searchController: searchController,
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('initial'), findsOneWidget);
    });
  });
}