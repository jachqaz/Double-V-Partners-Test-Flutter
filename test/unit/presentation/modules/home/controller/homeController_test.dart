import 'package:flutter_test/flutter_test.dart';
import 'package:double_v_partners/app/presentation/modules/home/controller/homeController.dart';
import 'package:double_v_partners/app/presentation/modules/home/state/homeState.dart';
import 'package:double_v_partners/app/domain/models/user/user.dart';
import 'package:mockito/mockito.dart';

import '../../../../../test_helpers/mock_services.dart';
import '../../../../../test_helpers/test_data_generator.dart';

void main() {
  group('HomeController', () {
    late HomeController controller;
    late MockUserService mockUserService;
    late MockNotificationService mockNotificationService;

    setUp(() {
      mockUserService = MockUserService();
      mockNotificationService = MockNotificationService();
      controller = HomeController(HomeState.initial());

      // Use reflection or public methods to set dependencies
      // In a real scenario, you might want to make these injectable
    });

    test('should initialize with correct initial state', () {
      // Assert
      expect(controller.state.isLoading, false);
      expect(controller.state.users, isEmpty);
      expect(controller.state.error, isNull);
      expect(controller.state.searchQuery, isEmpty);
    });

    test('should load users on initialization', () async {
      // Arrange
      final users = TestDataGenerator.generateUsers(count: 3);
      when(mockUserService.getAllUsers()).thenAnswer((_) async => users);
      when(mockUserService.initializeWithSampleData()).thenAnswer((_) async {});

      // Act
      await controller.init();

      // Assert
      expect(controller.state.isLoading, false);
      expect(controller.users, hasLength(3));
      expect(controller.allUsers, hasLength(3));
    });

    test('should handle errors during initialization', () async {
      // Arrange
      when(mockUserService.getAllUsers()).thenThrow(Exception('Test error'));
      when(mockUserService.initializeWithSampleData()).thenAnswer((_) async {});

      // Act
      await controller.init();

      // Assert
      expect(controller.state.error, isNotNull);
      expect(controller.state.error, contains('Test error'));
    });

    test('should filter users by search query', () {
      // Arrange
      final users = [
        TestDataGenerator.createTestUser(name: 'John', lastname: 'Doe'),
        TestDataGenerator.createTestUser(name: 'Jane', lastname: 'Smith'),
        TestDataGenerator.createTestUser(name: 'Bob', lastname: 'Johnson'),
      ];
      controller.allUsers = users;

      // Act
      controller.searchUsers('John');

      // Assert
      expect(controller.users, hasLength(2)); // John Doe and Bob Johnson
      expect(controller.users[0].name, 'John');
      expect(controller.users[1].name, 'Bob');
    });

    test('should filter users with addresses', () {
      // Arrange
      final users = [
        TestDataGenerator.createTestUser(
          name: 'With Address',
          addresses: [TestDataGenerator.createTestAddress()],
        ),
        TestDataGenerator.createTestUser(
          name: 'Without Address',
          addresses: [],
        ),
      ];
      controller.allUsers = users;

      // Act
      controller.filterUsersByAddressCount(1); // With addresses

      // Assert
      expect(controller.users, hasLength(1));
      expect(controller.users[0].name, 'With Address');
    });

    test('should filter users without addresses', () {
      // Arrange
      final users = [
        TestDataGenerator.createTestUser(
          name: 'With Address',
          addresses: [TestDataGenerator.createTestAddress()],
        ),
        TestDataGenerator.createTestUser(
          name: 'Without Address',
          addresses: [],
        ),
      ];
      controller.allUsers = users;

      // Act
      controller.filterUsersByAddressCount(0); // Without addresses

      // Assert
      expect(controller.users, hasLength(1));
      expect(controller.users[0].name, 'Without Address');
    });

    test('should apply multiple filters', () {
      // Arrange
      final users = [
        TestDataGenerator.createTestUser(
            name: 'John', lastname: 'Doe', addresses: []),
        TestDataGenerator.createTestUser(
            name: 'Jane',
            lastname: 'Doe',
            addresses: [TestDataGenerator.createTestAddress()]),
        TestDataGenerator.createTestUser(
            name: 'Bob',
            lastname: 'Smith',
            addresses: [TestDataGenerator.createTestAddress()]),
      ];
      controller.allUsers = users;

      // Act
      controller.applyFilters(
        searchQuery: 'Doe',
        addressFilter: 'with_addresses',
      );

      // Assert
      expect(controller.users, hasLength(1));
      expect(controller.users[0].name, 'Jane');
    });

    test('should calculate statistics correctly', () {
      // Arrange
      final users = [
        TestDataGenerator.createTestUser(
            addresses: [TestDataGenerator.createTestAddress()]),
        TestDataGenerator.createTestUser(addresses: [
          TestDataGenerator.createTestAddress(),
          TestDataGenerator.createTestAddress(),
        ]),
        TestDataGenerator.createTestUser(addresses: []),
      ];
      controller.allUsers = users;

      // Act
      final stats = controller.getStats();

      // Assert
      expect(stats['totalUsers'], 3);
      expect(stats['totalAddresses'], 3);
      expect(stats['averageAddresses'], 1.0);
      expect(stats['usersWithAddresses'], 2);
      expect(stats['usersWithoutAddresses'], 1);
    });

    test('should refresh users successfully', () async {
      // Arrange
      final initialUsers = TestDataGenerator.generateUsers(count: 2);
      final refreshedUsers = TestDataGenerator.generateUsers(count: 4);

      when(mockUserService.getAllUsers())
          .thenAnswer((_) async => initialUsers)
          .thenAnswer((_) async => refreshedUsers);

      // Act
      await controller.init(); // Load initial users
      await controller.refreshUsers(); // Refresh

      // Assert
      expect(controller.users, hasLength(4));
    });

    test('should clear filters and show all users', () {
      // Arrange
      final users = TestDataGenerator.generateUsers(count: 5);
      controller.allUsers = users;
      controller.searchUsers('SomeQuery'); // Apply filter

      // Act
      controller.clearFilters();

      // Assert
      expect(controller.users, hasLength(5));
      expect(controller.state.searchQuery, isEmpty);
    });

    test('should detect active filters', () {
      // Arrange
      final users = TestDataGenerator.generateUsers(count: 5);
      controller.allUsers = users;

      // Act & Assert - No filters initially
      expect(controller.hasActiveFilters, isFalse);

      // Apply search filter
      controller.searchUsers('test');
      expect(controller.hasActiveFilters, isTrue);

      // Clear filters
      controller.clearFilters();
      expect(controller.hasActiveFilters, isFalse);
    });

    test('should get users by age range', () {
      // Arrange
      final now = DateTime.now();
      final users = [
        TestDataGenerator.createTestUser(
            birthDate: now.subtract(const Duration(days: 25 * 365))),
        // 25 years
        TestDataGenerator.createTestUser(
            birthDate: now.subtract(const Duration(days: 30 * 365))),
        // 30 years
        TestDataGenerator.createTestUser(
            birthDate: now.subtract(const Duration(days: 35 * 365))),
        // 35 years
      ];
      controller.allUsers = users;

      // Act
      final usersInRange = controller.getUsersByAgeRange(28, 32);

      // Assert
      expect(usersInRange, hasLength(1));
      expect(usersInRange[0].birthDate, users[1].birthDate);
    });

    test('should handle empty user list in statistics', () {
      // Arrange
      controller.allUsers = [];

      // Act
      final stats = controller.getStats();

      // Assert
      expect(stats['totalUsers'], 0);
      expect(stats['totalAddresses'], 0);
      expect(stats['averageAddresses'], 0.0);
      expect(stats['usersWithAddresses'], 0);
      expect(stats['usersWithoutAddresses'], 0);
    });

    test('should return correct user count by filter', () {
      // Arrange
      final users = [
        TestDataGenerator.createTestUser(
            addresses: [TestDataGenerator.createTestAddress()]),
        TestDataGenerator.createTestUser(addresses: []),
        TestDataGenerator.createTestUser(
            addresses: [TestDataGenerator.createTestAddress()]),
      ];
      controller.allUsers = users;

      // Act & Assert
      expect(controller.getUserCountByFilter('with_addresses'), 2);
      expect(controller.getUserCountByFilter('without_addresses'), 1);
      expect(controller.getUserCountByFilter('all'), 3);
    });
  });
}