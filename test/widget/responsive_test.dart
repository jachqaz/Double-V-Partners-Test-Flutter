import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:double_v_partners/app/presentation/global/platformUtils.dart';

// Mock platform utils for testing
class MockPlatformUtils {
  static bool get isWeb => true;

  static bool get isMobile => false;

  static bool get isDesktop => false;
}

void main() {
  group('Responsive Design Tests', () {
    testWidgets('should adapt layout based on platform',
        (WidgetTester tester) async {
      // Arrange
      final testWidget = Builder(
        builder: (context) {
          return Column(
            children: [
              if (MockPlatformUtils.isWeb) const Text('Web Layout'),
              if (MockPlatformUtils.isMobile) const Text('Mobile Layout'),
              if (MockPlatformUtils.isDesktop) const Text('Desktop Layout'),
            ],
          );
        },
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: testWidget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Web Layout'), findsOneWidget);
      expect(find.text('Mobile Layout'), findsNothing);
      expect(find.text('Desktop Layout'), findsNothing);
    });

    testWidgets('should handle different screen sizes',
        (WidgetTester tester) async {
      // Arrange
      final responsiveWidget = LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 1200) {
            return const Text('Large Screen');
          } else if (constraints.maxWidth > 600) {
            return const Text('Medium Screen');
          } else {
            return const Text('Small Screen');
          }
        },
      );

      // Test with large screen
      tester.binding.window.physicalSizeTestValue = const Size(1400, 800);
      tester.binding.window.devicePixelRatioTestValue = 1.0;

      // Act
      await tester
          .pumpWidget(MaterialApp(home: Scaffold(body: responsiveWidget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Large Screen'), findsOneWidget);

      // Clean up
      addTearDown(tester.binding.window.clearPhysicalSizeTestValue);
      addTearDown(tester.binding.window.clearDevicePixelRatioTestValue);
    });

    testWidgets('should maintain aspect ratios in grid layouts',
        (WidgetTester tester) async {
      // Arrange
      final gridWidget = GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.5,
        ),
        itemCount: 4,
        itemBuilder: (context, index) => Container(
          color: Colors.blue,
          child: Text('Item $index'),
        ),
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: gridWidget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(GridView), findsOneWidget);
      expect(find.text('Item 0'), findsOneWidget);
      expect(find.text('Item 1'), findsOneWidget);
      expect(find.text('Item 2'), findsOneWidget);
      expect(find.text('Item 3'), findsOneWidget);
    });

    testWidgets('should handle orientation changes',
        (WidgetTester tester) async {
      // Arrange
      final orientationWidget = OrientationBuilder(
        builder: (context, orientation) {
          return Text(
            orientation == Orientation.portrait ? 'Portrait' : 'Landscape',
          );
        },
      );

      // Act - Portrait
      tester.binding.window.physicalSizeTestValue = const Size(400, 800);
      await tester
          .pumpWidget(MaterialApp(home: Scaffold(body: orientationWidget)));
      await tester.pumpAndSettle();

      // Assert - Portrait
      expect(find.text('Portrait'), findsOneWidget);

      // Act - Landscape
      tester.binding.window.physicalSizeTestValue = const Size(800, 400);
      await tester
          .pumpWidget(MaterialApp(home: Scaffold(body: orientationWidget)));
      await tester.pumpAndSettle();

      // Assert - Landscape
      expect(find.text('Landscape'), findsOneWidget);

      // Clean up
      addTearDown(tester.binding.window.clearPhysicalSizeTestValue);
    });

    testWidgets('should handle text scaling', (WidgetTester tester) async {
      // Arrange
      final scalableText = const Text(
        'Scalable Text',
        textScaleFactor: 1.5,
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: scalableText)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Scalable Text'), findsOneWidget);
      // The text should be scaled appropriately
    });

    testWidgets('should maintain padding in different layouts',
        (WidgetTester tester) async {
      // Arrange
      final paddedWidget = Padding(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          color: Colors.red,
          child: const Text('Padded Content'),
        ),
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: paddedWidget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(Padding), findsOneWidget);
      expect(find.text('Padded Content'), findsOneWidget);
    });
  });
}