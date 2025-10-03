import 'package:flutter_test/flutter_test.dart';
import 'package:double_v_partners/app/presentation/modules/home/state/homeState.dart';
import 'package:double_v_partners/app/domain/models/user/user.dart';

import '../../../../../test_helpers/test_data_generator.dart';

void main() {
  group('HomeState', () {
    test('should create initial state correctly', () {
      // Act
      final state = HomeState.initial();

      // Assert
      expect(state.isLoading, false);
      expect(state.users, isEmpty);
      expect(state.error, isNull);
      expect(state.searchQuery, isEmpty);
      expect(state.currentFilter, 'all');
      expect(state.totalUsersCount, 0);
      expect(state.filteredUsersCount, 0);
    });

    test('should copy with new values', () {
      // Arrange
      final initial = HomeState.initial();
      final users = TestDataGenerator.generateUsers(count: 2);

      // Act
      final copied = initial.copyWith(
        isLoading: true,
        users: users,
        error: 'Test error',
        searchQuery: 'test',
      );

      // Assert
      expect(copied.isLoading, true);
      expect(copied.users, users);
      expect(copied.error, 'Test error');
      expect(copied.searchQuery, 'test');
      expect(copied.currentFilter, initial.currentFilter);
    });

    test('should handle partial copy', () {
      // Arrange
      final initial = HomeState.initial();

      // Act
      final copied = initial.copyWith(isLoading: true);

      // Assert
      expect(copied.isLoading, true);
      expect(copied.users, initial.users);
      expect(copied.error, initial.error);
      expect(copied.searchQuery, initial.searchQuery);
    });

    test('should maintain equality for same values', () {
      // Arrange
      final state1 = HomeState(
        isLoading: false,
        users: [],
        error: null,
        searchQuery: '',
      );
      final state2 = HomeState(
        isLoading: false,
        users: [],
        error: null,
        searchQuery: '',
      );

      // Act & Assert
      expect(state1, equals(state2));
    });

    test('should detect inequality for different values', () {
      // Arrange
      final state1 = HomeState.initial();
      final state2 = HomeState.initial().copyWith(isLoading: true);

      // Act & Assert
      expect(state1, isNot(equals(state2)));
    });

    test('should handle users list correctly', () {
      // Arrange
      final users = TestDataGenerator.generateUsers(count: 3);

      // Act
      final state = HomeState.initial().copyWith(users: users);

      // Assert
      expect(state.users, hasLength(3));
      expect(state.users[0].name, 'User0');
      expect(state.users[1].name, 'User1');
      expect(state.users[2].name, 'User2');
    });

    test('should handle error states', () {
      // Act
      final state = HomeState.initial().copyWith(error: 'Connection failed');

      // Assert
      expect(state.error, 'Connection failed');
      expect(state.isLoading, false);
    });

    test('should handle loading state', () {
      // Act
      final state = HomeState.initial().copyWith(isLoading: true);

      // Assert
      expect(state.isLoading, true);
      expect(state.error, isNull);
    });

    test('should update counts when users change', () {
      // Arrange
      final users = TestDataGenerator.generateUsers(count: 5);

      // Act
      final state = HomeState.initial().copyWith(
        users: users,
        totalUsersCount: 10,
        filteredUsersCount: 5,
      );

      // Assert
      expect(state.users, hasLength(5));
      expect(state.totalUsersCount, 10);
      expect(state.filteredUsersCount, 5);
    });

    test('should handle search query changes', () {
      // Act
      final state = HomeState.initial().copyWith(searchQuery: 'john');

      // Assert
      expect(state.searchQuery, 'john');
    });

    test('should handle filter changes', () {
      // Act
      final state =
          HomeState.initial().copyWith(currentFilter: 'with_addresses');

      // Assert
      expect(state.currentFilter, 'with_addresses');
    });
  });
}