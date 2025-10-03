import 'package:flutter_test/flutter_test.dart';
import 'package:double_v_partners/app/presentation/modules/detail/state/detailState.dart';
import 'package:double_v_partners/app/domain/models/user/user.dart';

import '../../../../../test_helpers/test_data_generator.dart';

void main() {
  group('DetailState', () {
    test('should create initial state correctly', () {
      // Act
      final state = DetailState.initial();

      // Assert
      expect(state.isLoading, false);
      expect(state.user, isNull);
      expect(state.error, isNull);
      expect(state.currentTabIndex, 0);
      expect(state.isEditing, false);
      expect(state.userId, isEmpty);
    });

    test('should create state with user ID', () {
      // Act
      final state = DetailState(userId: 'test_user_123');

      // Assert
      expect(state.userId, 'test_user_123');
      expect(state.isLoading, false);
      expect(state.user, isNull);
    });

    test('should copy with new values', () {
      // Arrange
      final initial = DetailState.initial();
      final user = TestDataGenerator.createTestUser();

      // Act
      final copied = initial.copyWith(
        isLoading: true,
        user: user,
        error: 'Test error',
        currentTabIndex: 1,
        isEditing: true,
        userId: 'new_user_id',
      );

      // Assert
      expect(copied.isLoading, true);
      expect(copied.user, user);
      expect(copied.error, 'Test error');
      expect(copied.currentTabIndex, 1);
      expect(copied.isEditing, true);
      expect(copied.userId, 'new_user_id');
    });

    test('should handle partial copy', () {
      // Arrange
      final initial = DetailState.initial();

      // Act
      final copied = initial.copyWith(isLoading: true);

      // Assert
      expect(copied.isLoading, true);
      expect(copied.user, initial.user);
      expect(copied.error, initial.error);
      expect(copied.currentTabIndex, initial.currentTabIndex);
      expect(copied.isEditing, initial.isEditing);
      expect(copied.userId, initial.userId);
    });

    test('should maintain equality for same values', () {
      // Arrange
      final state1 = DetailState(
        isLoading: false,
        user: null,
        error: null,
        currentTabIndex: 0,
        isEditing: false,
        userId: 'test',
      );
      final state2 = DetailState(
        isLoading: false,
        user: null,
        error: null,
        currentTabIndex: 0,
        isEditing: false,
        userId: 'test',
      );

      // Act & Assert
      expect(state1, equals(state2));
    });

    test('should detect inequality for different values', () {
      // Arrange
      final state1 = DetailState.initial();
      final state2 = DetailState.initial().copyWith(isLoading: true);

      // Act & Assert
      expect(state1, isNot(equals(state2)));
    });

    test('should handle user data correctly', () {
      // Arrange
      final user = TestDataGenerator.createTestUser();

      // Act
      final state = DetailState.initial().copyWith(user: user);

      // Assert
      expect(state.user, user);
      expect(state.user!.name, user.name);
      expect(state.user!.lastname, user.lastname);
    });

    test('should handle error states', () {
      // Act
      final state = DetailState.initial().copyWith(error: 'User not found');

      // Assert
      expect(state.error, 'User not found');
      expect(state.isLoading, false);
    });

    test('should handle loading state', () {
      // Act
      final state = DetailState.initial().copyWith(isLoading: true);

      // Assert
      expect(state.isLoading, true);
      expect(state.error, isNull);
    });

    test('should handle tab navigation', () {
      // Act
      final state = DetailState.initial().copyWith(currentTabIndex: 1);

      // Assert
      expect(state.currentTabIndex, 1);
    });

    test('should handle editing mode', () {
      // Act
      final state = DetailState.initial().copyWith(isEditing: true);

      // Assert
      expect(state.isEditing, true);
    });

    test('should handle user ID changes', () {
      // Act
      final state = DetailState.initial().copyWith(userId: 'updated_user_id');

      // Assert
      expect(state.userId, 'updated_user_id');
    });

    test('should handle null user', () {
      // Act
      final state = DetailState.initial().copyWith(user: null);

      // Assert
      expect(state.user, isNull);
    });
  });
}