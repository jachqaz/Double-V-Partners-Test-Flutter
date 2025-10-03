import 'package:flutter_test/flutter_test.dart';
import 'package:double_v_partners/app/domain/models/user/user.dart';
import 'package:double_v_partners/app/domain/models/address/address.dart';

import '../../../test_helpers/test_constants.dart';
import '../../../test_helpers/test_data_generator.dart';

void main() {
  group('User Model', () {
    test('should create user from JSON', () {
      // Arrange
      final json = TestConstants.sampleUserJson;

      // Act
      final user = User.fromJson(json);

      // Assert
      expect(user.id, TestConstants.testUserId);
      expect(user.name, TestConstants.testUserName);
      expect(user.lastname, TestConstants.testUserLastname);
      expect(user.birthDate, TestConstants.testBirthDate);
      expect(user.addresses, hasLength(1));
      expect(user.addresses![0].country, TestConstants.testCountry);
    });

    test('should convert user to JSON', () {
      // Arrange
      final user = TestDataGenerator.createTestUser();

      // Act
      final json = user.toJson();

      // Assert
      expect(json['id'], user.id);
      expect(json['name'], user.name);
      expect(json['lastname'], user.lastname);
      expect(json['birthDate'], user.birthDate!.toIso8601String());
      expect(json['addresses'], isA<List>());
    });

    test('should calculate address count correctly', () {
      // Arrange
      final user = TestDataGenerator.createTestUser(
        addresses: [
          TestDataGenerator.createTestAddress(),
          TestDataGenerator.createTestAddress(),
        ],
      );

      // Act & Assert
      expect(user.addressCount, 2);
    });

    test('should handle user with no addresses', () {
      // Arrange
      final user = TestDataGenerator.createTestUser(addresses: []);

      // Act & Assert
      expect(user.addressCount, 0);
    });

    test('should handle user with null addresses', () {
      // Arrange
      final user = User(
        id: 'test',
        name: 'Test',
        lastname: 'User',
        birthDate: DateTime.now(),
        addresses: null,
      );

      // Act & Assert
      expect(user.addressCount, 0);
    });

    test('should copy user with new values', () {
      // Arrange
      final originalUser = TestDataGenerator.createTestUser();

      // Act
      final copiedUser = originalUser.copyWith(
        name: 'NewName',
        lastname: 'NewLastname',
      );

      // Assert
      expect(copiedUser.id, originalUser.id);
      expect(copiedUser.name, 'NewName');
      expect(copiedUser.lastname, 'NewLastname');
      expect(copiedUser.birthDate, originalUser.birthDate);
      expect(copiedUser.addresses, originalUser.addresses);
    });

    test('should create user with partial data', () {
      // Act
      final user = User(
        id: 'test',
        name: 'Test',
        lastname: 'User',
        birthDate: DateTime.now(),
        addresses: [],
      );

      // Assert
      expect(user.id, 'test');
      expect(user.name, 'Test');
      expect(user.lastname, 'User');
      expect(user.birthDate, isA<DateTime>());
      expect(user.addresses, isEmpty);
    });

    test('should handle equality correctly', () {
      // Arrange
      final user1 = TestDataGenerator.createTestUser(id: 'same_id');
      final user2 = TestDataGenerator.createTestUser(id: 'same_id');
      final user3 = TestDataGenerator.createTestUser(id: 'different_id');

      // Act & Assert
      expect(user1, equals(user2));
      expect(user1, isNot(equals(user3)));
    });

    test('should handle JSON with null values', () {
      // Arrange
      final json = {
        'id': null,
        'name': null,
        'lastname': null,
        'birthDate': null,
        'addresses': null,
      };

      // Act
      final user = User.fromJson(json);

      // Assert
      expect(user.id, isNull);
      expect(user.name, isNull);
      expect(user.lastname, isNull);
      expect(user.birthDate, isNull);
      expect(user.addresses, isNull);
    });

    test('should handle invalid date string gracefully', () {
      // Arrange
      final json = {
        'id': 'test',
        'name': 'Test',
        'lastname': 'User',
        'birthDate': 'invalid_date',
        'addresses': [],
      };

      // Act
      final user = User.fromJson(json);

      // Assert
      expect(user.birthDate, isNull);
    });
  });
}