import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:double_v_partners/app/presentation/modules/detail/views/detailView.dart';
import 'package:double_v_partners/app/presentation/modules/detail/controller/detailController.dart';
import 'package:double_v_partners/app/presentation/modules/detail/state/detailState.dart';

import '../test_helpers/test_widget_wrapper.dart';

void main() {
  group('DetailView', () {
    testWidgets('should display detail view with user ID',
        (WidgetTester tester) async {
      // Arrange
      final controller = DetailController(DetailState(userId: 'test_user_123'));

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<DetailController>.value(value: controller),
          ],
          child: const DetailView(idUser: 'test_user_123'),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(SafeArea), findsOneWidget);
      expect(find.byType(Scaffold), findsOneWidget);
      expect(find.byType(RefreshIndicator), findsOneWidget);
    });

    testWidgets('should have correct background color',
        (WidgetTester tester) async {
      // Arrange
      final controller = DetailController(DetailState(userId: 'test_user'));

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<DetailController>.value(value: controller),
          ],
          child: const DetailView(idUser: 'test_user'),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
      expect(scaffold.backgroundColor, Colors.grey[50]);
    });

    testWidgets('should handle loading state', (WidgetTester tester) async {
      // Arrange
      final controller = DetailController(DetailState(userId: 'test_user'));
      // Simulate loading state
      controller.state = controller.state.copyWith(isLoading: true);

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<DetailController>.value(value: controller),
          ],
          child: const DetailView(idUser: 'test_user'),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      // The view should handle loading state appropriately
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('should handle error state', (WidgetTester tester) async {
      // Arrange
      final controller = DetailController(DetailState(userId: 'test_user'));
      // Simulate error state
      controller.state = controller.state.copyWith(error: 'User not found');

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<DetailController>.value(value: controller),
          ],
          child: const DetailView(idUser: 'test_user'),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      // The view should handle error state appropriately
      expect(find.text('User not found'), findsOneWidget);
    });

    testWidgets('should provide ChangeNotifierProvider for controller',
        (WidgetTester tester) async {
      // Arrange
      final controller = DetailController(DetailState(userId: 'test_user'));

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<DetailController>.value(value: controller),
          ],
          child: const DetailView(idUser: 'test_user'),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      final context = tester.element(find.byType(DetailView));
      final providedController =
          Provider.of<DetailController>(context, listen: false);
      expect(providedController, equals(controller));
    });

    testWidgets('should have stack for responsive layouts',
        (WidgetTester tester) async {
      // Arrange
      final controller = DetailController(DetailState(userId: 'test_user'));

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<DetailController>.value(value: controller),
          ],
          child: const DetailView(idUser: 'test_user'),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(Stack), findsOneWidget);
    });

    testWidgets('should pass user ID to controller',
        (WidgetTester tester) async {
      // Arrange
      final controller = DetailController(DetailState(userId: 'initial_user'));

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<DetailController>.value(value: controller),
          ],
          child: const DetailView(idUser: 'new_user_123'),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      // The controller should receive the user ID from the view
      expect(controller.state.userId, 'new_user_123');
    });
  });
}