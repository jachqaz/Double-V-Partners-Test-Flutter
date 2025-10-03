import 'package:flutter_test/flutter_test.dart';
import 'package:double_v_partners/app/domain/models/address/address.dart';

import '../../../test_helpers/test_constants.dart';

void main() {
  group('Address Model', () {
    test('should create address from JSON', () {
      // Arrange
      final json = TestConstants.sampleAddressJson;

      // Act
      final address = Address.fromJson(json);

      // Assert
      expect(address.id, TestConstants.testAddressId);
      expect(address.country, TestConstants.testCountry);
      expect(address.state, TestConstants.testState);
      expect(address.city, TestConstants.testCity);
    });

    test('should convert address to JSON', () {
      // Arrange
      final address = Address(
        id: TestConstants.testAddressId,
        country: TestConstants.testCountry,
        state: TestConstants.testState,
        city: TestConstants.testCity,
      );

      // Act
      final json = address.toJson();

      // Assert
      expect(json['id'], TestConstants.testAddressId);
      expect(json['country'], TestConstants.testCountry);
      expect(json['state'], TestConstants.testState);
      expect(json['city'], TestConstants.testCity);
    });

    test('should copy address with new values', () {
      // Arrange
      final originalAddress = Address(
        id: 'original_id',
        country: 'OriginalCountry',
        state: 'OriginalState',
        city: 'OriginalCity',
      );

      // Act
      final copiedAddress = originalAddress.copyWith(
        country: 'NewCountry',
        city: 'NewCity',
      );

      // Assert
      expect(copiedAddress.id, originalAddress.id);
      expect(copiedAddress.country, 'NewCountry');
      expect(copiedAddress.state, originalAddress.state);
      expect(copiedAddress.city, 'NewCity');
    });

    test('should create address with partial data', () {
      // Act
      final address = Address(
        id: 'test',
        country: 'Country',
        state: 'State',
        city: 'City',
      );

      // Assert
      expect(address.id, 'test');
      expect(address.country, 'Country');
      expect(address.state, 'State');
      expect(address.city, 'City');
    });

    test('should handle equality correctly', () {
      // Arrange
      final address1 = Address(
        id: 'same_id',
        country: 'Country',
        state: 'State',
        city: 'City',
      );
      final address2 = Address(
        id: 'same_id',
        country: 'Country',
        state: 'State',
        city: 'City',
      );
      final address3 = Address(
        id: 'different_id',
        country: 'Country',
        state: 'State',
        city: 'City',
      );

      // Act & Assert
      expect(address1, equals(address2));
      expect(address1, isNot(equals(address3)));
    });

    test('should handle JSON with null values', () {
      // Arrange
      final json = {
        'id': null,
        'country': null,
        'state': null,
        'city': null,
      };

      // Act
      final address = Address.fromJson(json);

      // Assert
      expect(address.id, isNull);
      expect(address.country, isNull);
      expect(address.state, isNull);
      expect(address.city, isNull);
    });

    test('should create address with null fields', () {
      // Act
      final address = Address(
        id: null,
        country: null,
        state: null,
        city: null,
      );

      // Assert
      expect(address.id, isNull);
      expect(address.country, isNull);
      expect(address.state, isNull);
      expect(address.city, isNull);
    });

    test('should handle empty string values', () {
      // Arrange
      final json = {
        'id': '',
        'country': '',
        'state': '',
        'city': '',
      };

      // Act
      final address = Address.fromJson(json);

      // Assert
      expect(address.id, '');
      expect(address.country, '');
      expect(address.state, '');
      expect(address.city, '');
    });
  });
}