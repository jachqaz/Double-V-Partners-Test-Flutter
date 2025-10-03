import 'package:flutter_test/flutter_test.dart';
import 'package:double_v_partners/app/presentation/modules/create/state/createState.dart';
import 'package:double_v_partners/app/domain/models/address/address.dart';

import '../../../../../test_helpers/test_data_generator.dart';

void main() {
  group('CreateState', () {
    test('should create initial state correctly', () {
      // Act
      final state = CreateState.initial();

      // Assert
      expect(state.isLoading, false);
      expect(state.error, isNull);
      expect(state.addresses, isEmpty);
      expect(state.birthDate, isNull);
      expect(state.isFormValid, false);
    });

    test('should copy with new values', () {
      // Arrange
      final initial = CreateState.initial();
      final addresses = [TestDataGenerator.createTestAddress()];
      final birthDate = DateTime(1990, 5, 15);

      // Act
      final copied = initial.copyWith(
        isLoading: true,
        error: 'Test error',
        addresses: addresses,
        birthDate: birthDate,
        isFormValid: true,
      );

      // Assert
      expect(copied.isLoading, true);
      expect(copied.error, 'Test error');
      expect(copied.addresses, addresses);
      expect(copied.birthDate, birthDate);
      expect(copied.isFormValid, true);
    });

    test('should handle partial copy', () {
      // Arrange
      final initial = CreateState.initial();

      // Act
      final copied = initial.copyWith(isLoading: true);

      // Assert
      expect(copied.isLoading, true);
      expect(copied.error, initial.error);
      expect(copied.addresses, initial.addresses);
      expect(copied.birthDate, initial.birthDate);
      expect(copied.isFormValid, initial.isFormValid);
    });

    test('should maintain equality for same values', () {
      // Arrange
      final state1 = CreateState(
        isLoading: false,
        error: null,
        addresses: [],
        birthDate: null,
        isFormValid: false,
      );
      final state2 = CreateState(
        isLoading: false,
        error: null,
        addresses: [],
        birthDate: null,
        isFormValid: false,
      );

      // Act & Assert
      expect(state1, equals(state2));
    });

    test('should detect inequality for different values', () {
      // Arrange
      final state1 = CreateState.initial();
      final state2 = CreateState.initial().copyWith(isLoading: true);

      // Act & Assert
      expect(state1, isNot(equals(state2)));
    });

    test('should handle addresses list correctly', () {
      // Arrange
      final addresses = [
        TestDataGenerator.createTestAddress(city: 'City1'),
        TestDataGenerator.createTestAddress(city: 'City2'),
      ];

      // Act
      final state = CreateState.initial().copyWith(addresses: addresses);

      // Assert
      expect(state.addresses, hasLength(2));
      expect(state.addresses[0].city, 'City1');
      expect(state.addresses[1].city, 'City2');
    });

    test('should handle error states', () {
      // Act
      final state = CreateState.initial().copyWith(error: 'Validation failed');

      // Assert
      expect(state.error, 'Validation failed');
      expect(state.isLoading, false);
    });

    test('should handle loading state', () {
      // Act
      final state = CreateState.initial().copyWith(isLoading: true);

      // Assert
      expect(state.isLoading, true);
      expect(state.error, isNull);
    });

    test('should handle birth date', () {
      // Arrange
      final birthDate = DateTime(1985, 3, 20);

      // Act
      final state = CreateState.initial().copyWith(birthDate: birthDate);

      // Assert
      expect(state.birthDate, birthDate);
    });

    test('should handle form validation state', () {
      // Act
      final state = CreateState.initial().copyWith(isFormValid: true);

      // Assert
      expect(state.isFormValid, true);
    });

    test('should handle null addresses', () {
      // Act
      final state = CreateState.initial().copyWith(addresses: []);

      // Assert
      expect(state.addresses, isEmpty); // Should default to empty list
    });
  });
}