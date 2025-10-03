import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:double_v_partners/app/presentation/modules/home/views/widgets/buildUsersList.dart';
import 'package:double_v_partners/app/presentation/modules/home/controller/homeController.dart';
import 'package:double_v_partners/app/presentation/modules/home/state/homeState.dart';
import 'package:double_v_partners/app/domain/models/user/user.dart';

import '../../../../../../test_helpers/test_data_generator.dart';
import '../../../../../../test_helpers/test_widget_wrapper.dart';

void main() {
  group('BuildUserListWidget', () {
    testWidgets('should display user cards in grid',
        (WidgetTester tester) async {
      // Arrange
      final users = TestDataGenerator.generateUsers(count: 3);
      final controller = HomeController(HomeState.initial());
      controller.allUsers = users;
      controller.applyFilters(); // Show all users

      final widget = BuildUserListWidget(gridCount: 2);

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<HomeController>.value(value: controller),
          ],
          child: widget,
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(Card), findsNWidgets(3));
      expect(find.text('User0 Lastname0'), findsOneWidget);
      expect(find.text('User1 Lastname1'), findsOneWidget);
      expect(find.text('User2 Lastname2'), findsOneWidget);
    });

    testWidgets('should display user information correctly',
        (WidgetTester tester) async {
      // Arrange
      final user = TestDataGenerator.createTestUser(
        name: 'John',
        lastname: 'Doe',
        birthDate: DateTime(1990, 5, 15),
        addresses: [
          TestDataGenerator.createTestAddress(city: 'Test City'),
        ],
      );
      final controller = HomeController(HomeState.initial());
      controller.allUsers = [user];
      controller.applyFilters();

      final widget = BuildUserListWidget(gridCount: 1);

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<HomeController>.value(value: controller),
          ],
          child: widget,
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('John Doe'), findsOneWidget);
      expect(find.text('1 dirección(es)'), findsOneWidget);
      expect(find.text('Nacimiento: 15/5/1990'), findsOneWidget);
      expect(find.text('Ver Detalles'), findsOneWidget);
    });

    testWidgets('should handle user with multiple addresses',
        (WidgetTester tester) async {
      // Arrange
      final user = TestDataGenerator.createTestUser(
        addresses: [
          TestDataGenerator.createTestAddress(),
          TestDataGenerator.createTestAddress(),
        ],
      );
      final controller = HomeController(HomeState.initial());
      controller.allUsers = [user];
      controller.applyFilters();

      final widget = BuildUserListWidget(gridCount: 1);

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<HomeController>.value(value: controller),
          ],
          child: widget,
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('2 dirección(es)'), findsOneWidget);
    });

    testWidgets('should handle user with no addresses',
        (WidgetTester tester) async {
      // Arrange
      final user = TestDataGenerator.createTestUser(addresses: []);
      final controller = HomeController(HomeState.initial());
      controller.allUsers = [user];
      controller.applyFilters();

      final widget = BuildUserListWidget(gridCount: 1);

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<HomeController>.value(value: controller),
          ],
          child: widget,
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('0 dirección(es)'), findsOneWidget);
    });

    testWidgets('should display empty state when no users',
        (WidgetTester tester) async {
      // Arrange
      final controller = HomeController(HomeState.initial());
      controller.allUsers = [];
      controller.applyFilters();

      final widget = BuildUserListWidget(gridCount: 2);

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<HomeController>.value(value: controller),
          ],
          child: widget,
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(Card), findsNothing);
      expect(find.text('Ver Detalles'), findsNothing);
    });

    testWidgets('should adapt to different grid counts',
        (WidgetTester tester) async {
      // Arrange
      final users = TestDataGenerator.generateUsers(count: 4);
      final controller = HomeController(HomeState.initial());
      controller.allUsers = users;
      controller.applyFilters();

      // Test with 1 column
      final widget1 = BuildUserListWidget(gridCount: 1);

      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<HomeController>.value(value: controller),
          ],
          child: widget1,
        ),
      );
      await tester.pumpAndSettle();

      // Assert for 1 column
      final grid1 = tester.widget<GridView>(find.byType(GridView));
      expect(
          (grid1.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount)
              .crossAxisCount,
          1);

      // Test with 3 columns
      final widget3 = BuildUserListWidget(gridCount: 3);

      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<HomeController>.value(value: controller),
          ],
          child: widget3,
        ),
      );
      await tester.pumpAndSettle();

      // Assert for 3 columns
      final grid3 = tester.widget<GridView>(find.byType(GridView));
      expect(
          (grid3.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount)
              .crossAxisCount,
          3);
    });

    testWidgets('should have correct card styling',
        (WidgetTester tester) async {
      // Arrange
      final user = TestDataGenerator.createTestUser();
      final controller = HomeController(HomeState.initial());
      controller.allUsers = [user];
      controller.applyFilters();

      final widget = BuildUserListWidget(gridCount: 1);

      // Act
      await tester.pumpWidget(
        TestWidgetWrapper(
          overrides: [
            ChangeNotifierProvider<HomeController>.value(value: controller),
          ],
          child: widget,
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      final card = tester.widget<Card>(find.byType(Card).first);
      expect(card.elevation, 2);
      expect(card.shape, isA<RoundedRectangleBorder>());
    });
  });
}