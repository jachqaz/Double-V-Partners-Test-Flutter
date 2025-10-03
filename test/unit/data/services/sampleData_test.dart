import 'package:flutter_test/flutter_test.dart';
import 'package:double_v_partners/app/data/sample/SampleData.dart';

void main() {
  group('SampleData', () {
    test('should return sample users with correct structure', () {
      // Act
      final sampleUsers = SampleData.sampleUsers;

      // Assert
      expect(sampleUsers, isNotEmpty);
      expect(sampleUsers.length, greaterThan(0));

      // Verify first user structure
      final firstUser = sampleUsers.first;
      expect(firstUser['id'], isNotNull);
      expect(firstUser['name'], isNotNull);
      expect(firstUser['lastname'], isNotNull);
      expect(firstUser['birthDate'], isNotNull);
      expect(firstUser['addresses'], isA<List>());
    });

    test('should have users with valid addresses', () {
      // Act
      final sampleUsers = SampleData.sampleUsers;

      // Assert
      for (final user in sampleUsers) {
        final addresses = user['addresses'] as List;

        for (final address in addresses) {
          expect(address['id'], isNotNull);
          expect(address['country'], isNotNull);
          expect(address['state'], isNotNull);
          expect(address['city'], isNotNull);
        }
      }
    });

    test('should have user with no addresses', () {
      // Act
      final sampleUsers = SampleData.sampleUsers;

      // Find user with empty addresses (Laura Pérez Santos)
      final userWithoutAddresses = sampleUsers.firstWhere(
        (user) => (user['addresses'] as List).isEmpty,
      );

      // Assert
      expect(userWithoutAddresses['name'], 'Laura');
      expect(userWithoutAddresses['addresses'], isEmpty);
    });

    test('should have user with multiple addresses', () {
      // Act
      final sampleUsers = SampleData.sampleUsers;

      // Find user with multiple addresses (David Martínez Ruiz)
      final userWithMultipleAddresses = sampleUsers.firstWhere(
        (user) => (user['addresses'] as List).length > 2,
      );

      // Assert
      expect(userWithMultipleAddresses['name'], 'David');
      expect(userWithMultipleAddresses['addresses'], hasLength(4));
    });

    test('should have valid birth date format', () {
      // Act
      final sampleUsers = SampleData.sampleUsers;

      // Assert
      for (final user in sampleUsers) {
        final birthDate = user['birthDate'] as String;
        expect(birthDate, contains('T')); // ISO 8601 format
        expect(() => DateTime.parse(birthDate), returnsNormally);
      }
    });

    test('should have unique user IDs', () {
      // Act
      final sampleUsers = SampleData.sampleUsers;
      final userIds = sampleUsers.map((user) => user['id'] as String).toList();

      // Assert
      final uniqueIds = userIds.toSet();
      expect(uniqueIds.length, userIds.length);
    });

    test('should have valid address IDs', () {
      // Act
      final sampleUsers = SampleData.sampleUsers;
      final allAddresses =
          sampleUsers.expand((user) => user['addresses'] as List).toList();

      // Assert
      for (final address in allAddresses) {
        final addressId = address['id'] as String;
        expect(addressId, isNotEmpty);
        expect(addressId, startsWith('addr'));
      }
    });
  });
}