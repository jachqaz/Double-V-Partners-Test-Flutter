import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:double_v_partners/app/presentation/modules/create/views/createView.dart';
import 'package:double_v_partners/app/presentation/modules/create/controller/createController.dart';
import 'package:double_v_partners/app/presentation/modules/create/state/createState.dart';

import '../test_helpers/test_widget_wrapper.dart';

void main() {
  group('CreateView', () {
    testWidgets('should display create view with all main components',
        (WidgetTester tester) async {
      // Arrange
      final controller = CreateController(CreateState.initial());

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<CreateController>.value(value: controller),
          ],
          child: const CreateView(),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(SafeArea), findsOneWidget);
      expect(find.byType(Scaffold), findsOneWidget);
      expect(find.byType(SingleChildScrollView), findsOneWidget);
    });

    testWidgets('should have correct background color',
        (WidgetTester tester) async {
      // Arrange
      final controller = CreateController(CreateState.initial());

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<CreateController>.value(value: controller),
          ],
          child: const CreateView(),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
      expect(scaffold.backgroundColor, Colors.grey[50]);
    });

    testWidgets('should handle loading state', (WidgetTester tester) async {
      // Arrange
      final controller = CreateController(CreateState.initial());
      // Simulate loading state
      controller.state = controller.state.copyWith(isLoading: true);

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<CreateController>.value(value: controller),
          ],
          child: const CreateView(),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      // The view should handle loading state appropriately
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('should handle error state', (WidgetTester tester) async {
      // Arrange
      final controller = CreateController(CreateState.initial());
      // Simulate error state
      controller.state = controller.state.copyWith(error: 'Test error');

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<CreateController>.value(value: controller),
          ],
          child: const CreateView(),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      // The view should handle error state appropriately
      expect(find.text('Test error'), findsOneWidget);
    });

    testWidgets('should provide ChangeNotifierProvider for controller',
        (WidgetTester tester) async {
      // Arrange
      final controller = CreateController(CreateState.initial());

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<CreateController>.value(value: controller),
          ],
          child: const CreateView(),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      final context = tester.element(find.byType(CreateView));
      final providedController =
          Provider.of<CreateController>(context, listen: false);
      expect(providedController, equals(controller));
    });

    testWidgets('should have stack for responsive layouts',
        (WidgetTester tester) async {
      // Arrange
      final controller = CreateController(CreateState.initial());

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<CreateController>.value(value: controller),
          ],
          child: const CreateView(),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(Stack), findsOneWidget);
    });
  });
}