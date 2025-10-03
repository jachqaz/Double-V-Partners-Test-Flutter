import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:double_v_partners/app/presentation/modules/home/views/homeView.dart';
import 'package:double_v_partners/app/presentation/modules/home/controller/homeController.dart';
import 'package:double_v_partners/app/presentation/modules/home/state/homeState.dart';

import '../test_helpers/test_widget_wrapper.dart';

void main() {
  group('HomeView', () {
    testWidgets('should display main app bar and title',
        (WidgetTester tester) async {
      // Arrange
      final controller = HomeController(HomeState.initial());

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<HomeController>.value(value: controller),
          ],
          child: const HomeView(),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Gestión de Usuarios'), findsOneWidget);
      expect(find.byType(AppBar), findsOneWidget);
    });

    testWidgets('should display refresh button in app bar',
        (WidgetTester tester) async {
      // Arrange
      final controller = HomeController(HomeState.initial());

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<HomeController>.value(value: controller),
          ],
          child: const HomeView(),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.byIcon(Icons.refresh), findsOneWidget);
    });

    testWidgets('should display floating action button',
        (WidgetTester tester) async {
      // Arrange
      final controller = HomeController(HomeState.initial());

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<HomeController>.value(value: controller),
          ],
          child: const HomeView(),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(FloatingActionButton), findsOneWidget);
      expect(find.byIcon(Icons.person_add), findsOneWidget);
    });

    testWidgets('should have safe area and scaffold',
        (WidgetTester tester) async {
      // Arrange
      final controller = HomeController(HomeState.initial());

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<HomeController>.value(value: controller),
          ],
          child: const HomeView(),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(SafeArea), findsOneWidget);
      expect(find.byType(Scaffold), findsOneWidget);
    });

    testWidgets('should display loading state', (WidgetTester tester) async {
      // Arrange
      final controller = HomeController(HomeState.initial());
      // Simulate loading state
      controller.state = controller.state.copyWith(isLoading: true);

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<HomeController>.value(value: controller),
          ],
          child: const HomeView(),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      // The view should handle loading state appropriately
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('should display error state', (WidgetTester tester) async {
      // Arrange
      final controller = HomeController(HomeState.initial());
      // Simulate error state
      controller.state = controller.state.copyWith(error: 'Test error');

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<HomeController>.value(value: controller),
          ],
          child: const HomeView(),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      // The view should handle error state appropriately
      expect(find.text('Test error'), findsOneWidget);
    });

    testWidgets('should have refresh indicator', (WidgetTester tester) async {
      // Arrange
      final controller = HomeController(HomeState.initial());

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<HomeController>.value(value: controller),
          ],
          child: const HomeView(),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(RefreshIndicator), findsOneWidget);
    });
  });
}