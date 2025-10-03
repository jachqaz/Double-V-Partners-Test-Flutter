import 'package:flutter_test/flutter_test.dart';
import 'package:double_v_partners/app/presentation/modules/create/controller/createController.dart';
import 'package:double_v_partners/app/presentation/modules/create/state/createState.dart';
import 'package:double_v_partners/app/domain/models/address/address.dart';
import 'package:double_v_partners/app/domain/models/user/user.dart';

import '../../../../../test_helpers/mock_services.dart';
import '../../../../../test_helpers/test_data_generator.dart';

void main() {
  group('CreateController', () {
    late CreateController controller;
    late MockUserService mockUserService;

    setUp(() {
      mockUserService = MockUserService();
      controller = CreateController(CreateState.initial());
    });

    test('should initialize with correct initial state', () {
      // Assert
      expect(controller.state.isLoading, false);
      expect(controller.state.error, isNull);
      expect(controller.state.addresses, isEmpty);
      expect(controller.state.birthDate, isNull);
      expect(controller.state.isFormValid, false);
    });

    test('should validate form when all fields are filled', () {
      // Arrange
      controller.nameController.text = 'John';
      controller.lastnameController.text = 'Doe';
      controller.setBirthDate(DateTime(1990, 1, 1));
      controller.addAddress(TestDataGenerator.createTestAddress());

      // Act
      controller.validateForm();

      // Assert
      expect(controller.state.isFormValid, true);
    });

    test('should invalidate form when name is missing', () {
      // Arrange
      controller.nameController.text = '';
      controller.lastnameController.text = 'Doe';
      controller.setBirthDate(DateTime(1990, 1, 1));
      controller.addAddress(TestDataGenerator.createTestAddress());

      // Act
      controller.validateForm();

      // Assert
      expect(controller.state.isFormValid, false);
    });

    test('should invalidate form when no addresses', () {
      // Arrange
      controller.nameController.text = 'John';
      controller.lastnameController.text = 'Doe';
      controller.setBirthDate(DateTime(1990, 1, 1));
      // No addresses added

      // Act
      controller.validateForm();

      // Assert
      expect(controller.state.isFormValid, false);
    });

    test('should set birth date and update controller', () {
      // Arrange
      final testDate = DateTime(1990, 5, 15);

      // Act
      controller.setBirthDate(testDate);

      // Assert
      expect(controller.state.birthDate, testDate);
      expect(controller.birthDateController.text, isNotEmpty);
    });

    test('should add address to state', () {
      // Arrange
      final address = TestDataGenerator.createTestAddress();

      // Act
      controller.addAddress(address);

      // Assert
      expect(controller.state.addresses, hasLength(1));
      expect(controller.state.addresses[0], address);
    });

    test('should update existing address', () {
      // Arrange
      final originalAddress =
          TestDataGenerator.createTestAddress(city: 'Old City');
      final updatedAddress =
          TestDataGenerator.createTestAddress(city: 'New City');

      controller.addAddress(originalAddress);

      // Act
      controller.updateAddress(0, updatedAddress);

      // Assert
      expect(controller.state.addresses[0].city, 'New City');
    });

    test('should remove address from state', () {
      // Arrange
      final address1 = TestDataGenerator.createTestAddress();
      final address2 = TestDataGenerator.createTestAddress();

      controller.addAddress(address1);
      controller.addAddress(address2);

      // Act
      controller.removeAddress(0);

      // Assert
      expect(controller.state.addresses, hasLength(1));
      expect(controller.state.addresses[0], address2);
    });

    test('should detect duplicate addresses', () {
      // Arrange
      final address = TestDataGenerator.createTestAddress(
        country: 'Country',
        state: 'State',
        city: 'City',
      );

      controller.addAddress(address);

      // Act
      final isDuplicate = controller.addressExists(address);

      // Assert
      expect(isDuplicate, true);
    });

    test('should not detect non-duplicate addresses', () {
      // Arrange
      final address1 = TestDataGenerator.createTestAddress(city: 'City1');
      final address2 = TestDataGenerator.createTestAddress(city: 'City2');

      controller.addAddress(address1);

      // Act
      final isDuplicate = controller.addressExists(address2);

      // Assert
      expect(isDuplicate, false);
    });

    test('should clear form correctly', () {
      // Arrange
      controller.nameController.text = 'John';
      controller.lastnameController.text = 'Doe';
      controller.setBirthDate(DateTime(1990, 1, 1));
      controller.addAddress(TestDataGenerator.createTestAddress());

      // Act
      controller.clearForm();

      // Assert
      expect(controller.nameController.text, isEmpty);
      expect(controller.lastnameController.text, isEmpty);
      expect(controller.birthDateController.text, isEmpty);
      expect(controller.state.addresses, isEmpty);
      expect(controller.state.birthDate, isNull);
      expect(controller.state.isFormValid, false);
      expect(controller.state.error, isNull);
    });

    test('should handle address operations with invalid index', () {
      // Arrange
      final address = TestDataGenerator.createTestAddress();

      // Act - Try to update non-existent address
      controller.updateAddress(-1, address);
      controller.updateAddress(999, address);

      // Act - Try to remove non-existent address
      controller.removeAddress(-1);
      controller.removeAddress(999);

      // Assert - Should not crash and state should remain unchanged
      expect(controller.state.addresses, isEmpty);
    });

    test('should format date correctly', () {
      // Arrange
      final date = DateTime(1990, 5, 15);

      // Act
      controller.setBirthDate(date);

      // Assert
      expect(controller.birthDateController.text, '15/5/1990');
    });

    test('should handle empty address list operations', () {
      // Act & Assert - Should not crash when operating on empty list
      expect(
          () => controller.updateAddress(
              0, TestDataGenerator.createTestAddress()),
          returnsNormally);
      expect(() => controller.removeAddress(0), returnsNormally);
    });

    test('should validate form after address operations', () {
      // Arrange
      controller.nameController.text = 'John';
      controller.lastnameController.text = 'Doe';
      controller.setBirthDate(DateTime(1990, 1, 1));

      // Act - Add address should trigger validation
      controller.addAddress(TestDataGenerator.createTestAddress());

      // Assert
      expect(controller.state.isFormValid, true);

      // Act - Remove address should trigger validation
      controller.removeAddress(0);

      // Assert
      expect(controller.state.isFormValid, false);
    });
  });
}