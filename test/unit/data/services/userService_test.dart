import 'package:flutter_test/flutter_test.dart';
import 'package:double_v_partners/app/data/sample/SampleData.dart';
import 'package:double_v_partners/app/domain/models/address/address.dart';
import 'package:double_v_partners/app/domain/models/user/user.dart';
import 'package:double_v_partners/app/domain/useCase/userService.dart';
import 'package:mockito/mockito.dart';

import '../../../test_helpers/mock_services.dart';
import '../../../test_helpers/test_constants.dart';
import '../../../test_helpers/test_data_generator.dart';

void main() {
  group('UserService', () {
    late UserService userService;
    late MockLocalStorageService mockStorage;

    setUp(() {
      mockStorage = MockLocalStorageService();
      userService = UserService(mockStorage);
    });

    test('should create user with generated ID', () async {
      // Arrange
      final user = TestDataGenerator.createTestUser(id: null);
      when(mockStorage.getObjectList(TestConstants.storageUsersKey))
          .thenReturn([]);
      when(mockStorage.setObjectList(TestConstants.storageUsersKey, any))
          .thenAnswer((_) async => true);

      // Act
      final createdUser = await userService.createUser(user);

      // Assert
      expect(createdUser.id, isNotNull);
      expect(createdUser.name, user.name);
      expect(createdUser.lastname, user.lastname);
      verify(mockStorage.setObjectList(TestConstants.storageUsersKey, any))
          .called(1);
    });

    test('should get all users successfully', () async {
      // Arrange
      final usersJson = TestDataGenerator.generateUserJsonList(count: 3);
      when(mockStorage.getObjectList(TestConstants.storageUsersKey))
          .thenReturn(usersJson);

      // Act
      final users = await userService.getAllUsers();

      // Assert
      expect(users, hasLength(3));
      expect(users[0].id, 'user_0');
      expect(users[1].name, 'User1');
    });

    test('should get user by ID successfully', () async {
      // Arrange
      final usersJson = TestDataGenerator.generateUserJsonList(count: 3);
      when(mockStorage.getObjectList(TestConstants.storageUsersKey))
          .thenReturn(usersJson);

      // Act
      final user = await userService.getUserById('user_1');

      // Assert
      expect(user, isNotNull);
      expect(user!.id, 'user_1');
      expect(user.name, 'User1');
    });

    test('should return null when user not found by ID', () async {
      // Arrange
      when(mockStorage.getObjectList(TestConstants.storageUsersKey))
          .thenReturn([]);

      // Act
      final user = await userService.getUserById('non_existent_id');

      // Assert
      expect(user, isNull);
    });

    test('should update user successfully', () async {
      // Arrange
      final usersJson = TestDataGenerator.generateUserJsonList(count: 2);
      when(mockStorage.getObjectList(TestConstants.storageUsersKey))
          .thenReturn(usersJson);
      when(mockStorage.setObjectList(TestConstants.storageUsersKey, any))
          .thenAnswer((_) async => true);

      final updatedUser = User(
        id: 'user_1',
        name: 'UpdatedName',
        lastname: 'UpdatedLastname',
        birthDate: DateTime(1995, 1, 1),
        addresses: [],
      );

      // Act
      final result = await userService.updateUser(updatedUser);

      // Assert
      expect(result, isNotNull);
      expect(result!.name, 'UpdatedName');
      verify(mockStorage.setObjectList(TestConstants.storageUsersKey, any))
          .called(1);
    });

    test('should delete user successfully', () async {
      // Arrange
      final usersJson = TestDataGenerator.generateUserJsonList(count: 3);
      when(mockStorage.getObjectList(TestConstants.storageUsersKey))
          .thenReturn(usersJson);
      when(mockStorage.setObjectList(TestConstants.storageUsersKey, any))
          .thenAnswer((_) async => true);

      // Act
      final result = await userService.deleteUser('user_1');

      // Assert
      expect(result, isTrue);
      verify(mockStorage.setObjectList(TestConstants.storageUsersKey, any))
          .called(1);
    });

    test('should add address to user', () async {
      // Arrange
      final usersJson = TestDataGenerator.generateUserJsonList(count: 1);
      when(mockStorage.getObjectList(TestConstants.storageUsersKey))
          .thenReturn(usersJson);
      when(mockStorage.setObjectList(TestConstants.storageUsersKey, any))
          .thenAnswer((_) async => true);

      final newAddress = TestDataGenerator.createTestAddress();

      // Act
      final result = await userService.addAddressToUser('user_0', newAddress);

      // Assert
      expect(result, isNotNull);
      expect(result!.addresses, hasLength(1)); // User had 0 addresses initially
      verify(mockStorage.setObjectList(TestConstants.storageUsersKey, any))
          .called(1);
    });

    test('should update user address', () async {
      // Arrange
      final usersJson = [
        {
          'id': 'user_0',
          'name': 'User0',
          'lastname': 'Lastname0',
          'birthDate': DateTime(1990, 1, 1).toIso8601String(),
          'addresses': [
            {
              'id': 'addr_0_0',
              'country': 'Country0',
              'state': 'State0',
              'city': 'City0_0',
            }
          ],
        }
      ];
      when(mockStorage.getObjectList(TestConstants.storageUsersKey))
          .thenReturn(usersJson);
      when(mockStorage.setObjectList(TestConstants.storageUsersKey, any))
          .thenAnswer((_) async => true);

      final updatedAddress = Address(
        id: 'addr_0_0',
        country: 'UpdatedCountry',
        state: 'UpdatedState',
        city: 'UpdatedCity',
      );

      // Act
      final result =
          await userService.updateUserAddress('user_0', updatedAddress);

      // Assert
      expect(result, isNotNull);
      expect(result!.addresses![0].country, 'UpdatedCountry');
    });

    test('should delete user address', () async {
      // Arrange
      final usersJson = [
        {
          'id': 'user_0',
          'name': 'User0',
          'lastname': 'Lastname0',
          'birthDate': DateTime(1990, 1, 1).toIso8601String(),
          'addresses': [
            {
              'id': 'addr_0_0',
              'country': 'Country0',
              'state': 'State0',
              'city': 'City0_0',
            }
          ],
        }
      ];
      when(mockStorage.getObjectList(TestConstants.storageUsersKey))
          .thenReturn(usersJson);
      when(mockStorage.setObjectList(TestConstants.storageUsersKey, any))
          .thenAnswer((_) async => true);

      // Act
      final result = await userService.deleteUserAddress('user_0', 'addr_0_0');

      // Assert
      expect(result, isNotNull);
      expect(result!.addresses, isEmpty);
    });

    test('should initialize with sample data only once', () async {
      // Arrange
      when(mockStorage.getBool(TestConstants.storageInitializedKey))
          .thenReturn(false);
      when(mockStorage.getObjectList(TestConstants.storageUsersKey))
          .thenReturn([]);
      when(mockStorage.setObjectList(TestConstants.storageUsersKey, any))
          .thenAnswer((_) async => true);
      when(mockStorage.setBool(TestConstants.storageInitializedKey, true))
          .thenAnswer((_) async => true);

      // Act
      await userService.initializeWithSampleData();

      // Assert
      verify(mockStorage.setBool(TestConstants.storageInitializedKey, true))
          .called(1);
      verify(mockStorage.setObjectList(TestConstants.storageUsersKey, any))
          .called(1);
    });

    test('should not initialize if already initialized', () async {
      // Arrange
      when(mockStorage.getBool(TestConstants.storageInitializedKey))
          .thenReturn(true);

      // Act
      await userService.initializeWithSampleData();

      // Assert
      verifyNever(mockStorage.setObjectList(any, any));
    });

    test('should handle errors gracefully when creating user', () async {
      // Arrange
      when(mockStorage.getObjectList(any))
          .thenThrow(Exception('Storage error'));
      final user = TestDataGenerator.createTestUser();

      // Act & Assert
      expect(() async => await userService.createUser(user),
          throwsA(isA<Exception>()));
    });
  });
}