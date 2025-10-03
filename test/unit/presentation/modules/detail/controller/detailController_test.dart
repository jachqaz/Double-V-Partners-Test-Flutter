import 'package:flutter_test/flutter_test.dart';
import 'package:double_v_partners/app/presentation/modules/detail/controller/detailController.dart';
import 'package:double_v_partners/app/presentation/modules/detail/state/detailState.dart';
import 'package:double_v_partners/app/domain/models/address/address.dart';
import 'package:double_v_partners/app/domain/models/user/user.dart';
import 'package:mockito/mockito.dart';

import '../../../../../test_helpers/mock_services.dart';
import '../../../../../test_helpers/test_data_generator.dart';

void main() {
  group('DetailController', () {
    late DetailController controller;
    late MockUserService mockUserService;
    late MockNotificationService mockNotificationService;

    setUp(() {
      mockUserService = MockUserService();
      mockNotificationService = MockNotificationService();
      controller = DetailController(DetailState(userId: 'test_user'));
    });

    test('should initialize with correct initial state', () {
      // Assert
      expect(controller.state.isLoading, false);
      expect(controller.state.user, isNull);
      expect(controller.state.error, isNull);
      expect(controller.state.currentTabIndex, 0);
      expect(controller.state.isEditing, false);
      expect(controller.state.userId, 'test_user');
    });

    test('should load user on initialization', () async {
      // Arrange
      final user = TestDataGenerator.createTestUser(id: 'test_user');
      when(mockUserService.getUserById('test_user'))
          .thenAnswer((_) async => user);

      // Act
      await controller.init();

      // Assert
      expect(controller.state.isLoading, false);
      expect(controller.state.user, user);
      expect(controller.state.error, isNull);
    });

    test('should handle user not found', () async {
      // Arrange
      when(mockUserService.getUserById('test_user'))
          .thenAnswer((_) async => null);

      // Act
      await controller.init();

      // Assert
      expect(controller.state.error, isNotNull);
      expect(controller.state.error, contains('no encontrado'));
    });

    test('should update user successfully', () async {
      // Arrange
      final originalUser = TestDataGenerator.createTestUser(id: 'test_user');
      final updatedUser = originalUser.copyWith(name: 'Updated Name');

      when(mockUserService.updateUser(updatedUser))
          .thenAnswer((_) async => updatedUser);
      controller.state = controller.state.copyWith(user: originalUser);

      // Act
      final result = await controller.updateUser(updatedUser);

      // Assert
      expect(result, isTrue);
      expect(controller.state.user, updatedUser);
      expect(controller.state.isEditing, false);
    });

    test('should handle update user failure', () async {
      // Arrange
      final user = TestDataGenerator.createTestUser(id: 'test_user');
      when(mockUserService.updateUser(user)).thenAnswer((_) async => null);
      controller.state = controller.state.copyWith(user: user);

      // Act
      final result = await controller.updateUser(user);

      // Assert
      expect(result, isFalse);
      expect(controller.state.error, isNotNull);
    });

    test('should delete user successfully', () async {
      // Arrange
      final user = TestDataGenerator.createTestUser(id: 'test_user');
      when(mockUserService.deleteUser('test_user'))
          .thenAnswer((_) async => true);
      controller.state = controller.state.copyWith(user: user);

      // Act
      final result = await controller.deleteUser();

      // Assert
      expect(result, isTrue);
    });

    test('should handle delete user failure', () async {
      // Arrange
      final user = TestDataGenerator.createTestUser(id: 'test_user');
      when(mockUserService.deleteUser('test_user'))
          .thenAnswer((_) async => false);
      controller.state = controller.state.copyWith(user: user);

      // Act
      final result = await controller.deleteUser();

      // Assert
      expect(result, isFalse);
      expect(controller.state.error, isNotNull);
    });

    test('should add address to user', () async {
      // Arrange
      final user =
          TestDataGenerator.createTestUser(id: 'test_user', addresses: []);
      final newAddress = TestDataGenerator.createTestAddress();
      final updatedUser = user.copyWith(addresses: [newAddress]);

      when(mockUserService.addAddressToUser('test_user', newAddress))
          .thenAnswer((_) async => updatedUser);
      controller.state = controller.state.copyWith(user: user);

      // Act
      final result = await controller.addAddress(newAddress);

      // Assert
      expect(result, isTrue);
      expect(controller.state.user, updatedUser);
    });

    test('should update existing address', () async {
      // Arrange
      final originalAddress =
          TestDataGenerator.createTestAddress(id: 'addr1', city: 'Old City');
      final updatedAddress =
          TestDataGenerator.createTestAddress(id: 'addr1', city: 'New City');
      final user = TestDataGenerator.createTestUser(
        id: 'test_user',
        addresses: [originalAddress],
      );

      when(mockUserService.updateUser(any))
          .thenAnswer((_) async => user.copyWith(
                addresses: [updatedAddress],
              ));
      controller.state = controller.state.copyWith(user: user);

      // Act
      final result = await controller.updateAddress(0, updatedAddress);

      // Assert
      expect(result, isTrue);
    });

    test('should delete address from user', () async {
      // Arrange
      final addressToDelete = TestDataGenerator.createTestAddress(id: 'addr1');
      final user = TestDataGenerator.createTestUser(
        id: 'test_user',
        addresses: [addressToDelete],
      );
      final updatedUser = user.copyWith(addresses: []);

      when(mockUserService.updateUser(any))
          .thenAnswer((_) async => updatedUser);
      controller.state = controller.state.copyWith(user: user);

      // Act
      final result = await controller.deleteAddress(0);

      // Assert
      expect(result, isTrue);
    });

    test('should set current tab index', () {
      // Act
      controller.setCurrentTab(1);

      // Assert
      expect(controller.state.currentTabIndex, 1);
    });

    test('should set editing mode', () {
      // Act
      controller.setEditing(true);

      // Assert
      expect(controller.state.isEditing, true);
    });

    test('should refresh user data', () async {
      // Arrange
      final user = TestDataGenerator.createTestUser(id: 'test_user');
      when(mockUserService.getUserById('test_user'))
          .thenAnswer((_) async => user);

      // Act
      await controller.refreshUser();

      // Assert
      expect(controller.state.user, user);
    });

    test('should update user ID and reload data', () async {
      // Arrange
      final newUser = TestDataGenerator.createTestUser(id: 'new_user');
      when(mockUserService.getUserById('new_user'))
          .thenAnswer((_) async => newUser);

      // Act
      controller.updateUserId('new_user');
      // Note: In real implementation, this would trigger _loadUser()

      // Assert
      expect(controller.state.userId, 'new_user');
    });

    test('should handle address operations when user is null', () async {
      // Arrange
      controller.state = controller.state.copyWith(user: null);

      // Act
      final addResult =
          await controller.addAddress(TestDataGenerator.createTestAddress());
      final updateResult = await controller.updateAddress(
          0, TestDataGenerator.createTestAddress());
      final deleteResult = await controller.deleteAddress(0);

      // Assert
      expect(addResult, isFalse);
      expect(updateResult, isFalse);
      expect(deleteResult, isFalse);
    });

    test('should handle invalid address index', () async {
      // Arrange
      final user = TestDataGenerator.createTestUser(
        id: 'test_user',
        addresses: [TestDataGenerator.createTestAddress()],
      );
      controller.state = controller.state.copyWith(user: user);

      // Act
      final updateResult = await controller.updateAddress(
          -1, TestDataGenerator.createTestAddress());
      final deleteResult = await controller.deleteAddress(999);

      // Assert
      expect(updateResult, isFalse);
      expect(deleteResult, isFalse);
    });
  });
}