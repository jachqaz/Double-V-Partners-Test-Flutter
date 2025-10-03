import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:double_v_partners/app/data/localStorageService.dart';

import '../../../test_helpers/test_constants.dart';

void main() {
  group('LocalStorageService', () {
    late LocalStorageService storageService;

    setUp(() async {
      TestWidgetsFlutterBinding.ensureInitialized();
      SharedPreferences.setMockInitialValues({});
      storageService = await LocalStorageService.getInstance();
    });

    test('should store and retrieve string', () async {
      // Arrange
      const key = 'test_string_key';
      const value = 'test_string_value';

      // Act
      final result = await storageService.setString(key, value);
      final retrievedValue = storageService.getString(key);

      // Assert
      expect(result, isTrue);
      expect(retrievedValue, value);
    });

    test('should return default value when string not found', () {
      // Act
      final value = storageService.getString('non_existent_key');

      // Assert
      expect(value, '');
    });

    test('should store and retrieve integer', () async {
      // Arrange
      const key = 'test_int_key';
      const value = 42;

      // Act
      final result = await storageService.setInt(key, value);
      final retrievedValue = storageService.getInt(key);

      // Assert
      expect(result, isTrue);
      expect(retrievedValue, value);
    });

    test('should store and retrieve boolean', () async {
      // Arrange
      const key = 'test_bool_key';
      const value = true;

      // Act
      final result = await storageService.setBool(key, value);
      final retrievedValue = storageService.getBool(key);

      // Assert
      expect(result, isTrue);
      expect(retrievedValue, value);
    });

    test('should store and retrieve complex object', () async {
      // Arrange
      const key = 'test_object_key';
      final object = TestConstants.sampleUserJson;

      // Act
      final result = await storageService.setObject(key, object);
      final retrievedObject = storageService.getObject(key);

      // Assert
      expect(result, isTrue);
      expect(retrievedObject, object);
    });

    test('should store and retrieve list of objects', () async {
      // Arrange
      const key = 'test_objects_key';
      final objects = [
        TestConstants.sampleUserJson,
        TestConstants.sampleUserJson
      ];

      // Act
      final result = await storageService.setObjectList(key, objects);
      final retrievedObjects = storageService.getObjectList(key);

      // Assert
      expect(result, isTrue);
      expect(retrievedObjects, objects);
    });

    test('should handle JSON decoding errors gracefully', () {
      // Arrange
      const key = 'invalid_json_key';
      // Simulate invalid JSON by directly setting a non-JSON string
      storageService.setString(key, 'invalid json string');

      // Act
      final result = storageService.getObject(key);

      // Assert
      expect(result, isEmpty);
    });

    test('should remove data successfully', () async {
      // Arrange
      const key = 'to_remove_key';
      const value = 'test_value';
      await storageService.setString(key, value);

      // Act
      final result = await storageService.remove(key);
      final retrievedValue = storageService.getString(key);

      // Assert
      expect(result, isTrue);
      expect(retrievedValue, '');
    });

    test('should clear all data', () async {
      // Arrange
      await storageService.setString('key1', 'value1');
      await storageService.setString('key2', 'value2');

      // Act
      final result = await storageService.clear();
      final value1 = storageService.getString('key1');
      final value2 = storageService.getString('key2');

      // Assert
      expect(result, isTrue);
      expect(value1, '');
      expect(value2, '');
    });

    test('should check if key exists', () async {
      // Arrange
      const existingKey = 'existing_key';
      const nonExistingKey = 'non_existing_key';
      await storageService.setString(existingKey, 'value');

      // Act
      final exists = storageService.containsKey(existingKey);
      final notExists = storageService.containsKey(nonExistingKey);

      // Assert
      expect(exists, isTrue);
      expect(notExists, isFalse);
    });

    test('should handle empty object list', () {
      // Act
      final result = storageService.getObjectList('non_existent_list');

      // Assert
      expect(result, isEmpty);
    });
  });
}