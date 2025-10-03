import 'package:double_v_partners/app/presentation/modules/home/views/widgets/homeFiltersWidget.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

void main() {
  group('HomeFiltersWidget', () {
    testWidgets('should display all filter options',
        (WidgetTester tester) async {
      // Arrange
      const selectedFilter = 'all';
      final widget = HomeFiltersWidget(
        selectedFilter: selectedFilter,
        onFilterChanged: (_) {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Filtrar Usuarios'), findsOneWidget);
      expect(find.text('Todos los usuarios'), findsOneWidget);
      expect(find.text('Con direcciones'), findsOneWidget);
      expect(find.text('Sin direcciones'), findsOneWidget);
      expect(find.byIcon(Icons.filter_list), findsOneWidget);
      expect(find.byIcon(Icons.people), findsOneWidget);
      expect(find.byIcon(Icons.location_on), findsOneWidget);
      expect(find.byIcon(Icons.location_off), findsOneWidget);
    });

    testWidgets('should highlight selected filter',
        (WidgetTester tester) async {
      // Arrange
      const selectedFilter = 'with_addresses';
      final widget = HomeFiltersWidget(
        selectedFilter: selectedFilter,
        onFilterChanged: (_) {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      // The selected filter should have check icon
      expect(find.byIcon(Icons.check_circle), findsOneWidget);
    });

    testWidgets('should call onFilterChanged when filter is tapped',
        (WidgetTester tester) async {
      // Arrange
      String? selectedFilter;
      const initialFilter = 'all';
      final widget = HomeFiltersWidget(
        selectedFilter: initialFilter,
        onFilterChanged: (filter) {
          selectedFilter = filter;
        },
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Tap on "Con direcciones" filter
      await tester.tap(find.text('Con direcciones'));
      await tester.pump();

      // Assert
      expect(selectedFilter, 'with_addresses');
    });

    testWidgets('should display quick stats section',
        (WidgetTester tester) async {
      // Arrange
      const selectedFilter = 'all';
      final widget = HomeFiltersWidget(
        selectedFilter: selectedFilter,
        onFilterChanged: (_) {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Resumen'), findsOneWidget);
    });

    testWidgets('should have correct visual hierarchy',
        (WidgetTester tester) async {
      // Arrange
      const selectedFilter = 'all';
      final widget = HomeFiltersWidget(
        selectedFilter: selectedFilter,
        onFilterChanged: (_) {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      // Check for section header
      expect(find.text('Filtrar Usuarios'), findsOneWidget);

      // Check for divider
      expect(find.byType(Divider), findsOneWidget);

      // Check for filter options (3 options)
      expect(find.byType(InkWell), findsNWidgets(3));
    });

    testWidgets('should update selection when prop changes',
        (WidgetTester tester) async {
      // Arrange
      const initialFilter = 'all';
      const updatedFilter = 'without_addresses';
      final widget = HomeFiltersWidget(
        selectedFilter: initialFilter,
        onFilterChanged: (_) {},
      );

      // Act - Initial build
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Update the selected filter
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: HomeFiltersWidget(
            selectedFilter: updatedFilter,
            onFilterChanged: (_) {},
          ),
        ),
      ));
      await tester.pumpAndSettle();

      // Assert
      // The updated filter should now be selected
      expect(find.byIcon(Icons.check_circle), findsOneWidget);
    });
  });
}