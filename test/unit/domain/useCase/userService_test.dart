import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:double_v_partners/app/data/sample/SampleData.dart';
import 'package:double_v_partners/app/domain/models/address/address.dart';
import 'package:double_v_partners/app/domain/models/user/user.dart';
import 'package:double_v_partners/app/domain/useCase/userService.dart';

import '../../../test_helpers/manual_mocks.dart';
import '../../../test_helpers/test_data_generator.dart';

void main() {
  group('UserService', () {
    late UserService userService;
    late ManualMockLocalStorageService mockStorage;

    setUp(() {
      mockStorage = ManualMockLocalStorageService();
      userService = UserService(mockStorage);
    });

    test('should create user with generated ID', () async {
      // Arrange
      final user = TestDataGenerator.createTestUser(id: null);

      // Configurar el mock para devolver lista vacía y aceptar cualquier guardado
      when(mockStorage.getObjectList(any)).thenReturn([]);
      when(mockStorage.setObjectList(any, any)).thenAnswer((_) async => true);

      // Act
      final createdUser = await userService.createUser(user);

      // Assert
      expect(createdUser.id, isNotNull);
      expect(createdUser.name, user.name);
      expect(createdUser.lastname, user.lastname);
    });

    test('should get all users successfully', () async {
      // Arrange
      final usersJson = TestDataGenerator.generateUserJsonList(count: 3);
      when(mockStorage.getObjectList(any)).thenReturn(usersJson);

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
      when(mockStorage.getObjectList(any)).thenReturn(usersJson);

      // Act
      final user = await userService.getUserById('user_1');

      // Assert
      expect(user, isNotNull);
      expect(user!.id, 'user_1');
      expect(user.name, 'User1');
    });

    test('should return null when user not found by ID', () async {
      // Arrange
      when(mockStorage.getObjectList(any)).thenReturn([]);

      // Act
      final user = await userService.getUserById('non_existent_id');

      // Assert
      expect(user, isNull);
    });

    test('should update user successfully', () async {
      // Arrange
      final usersJson = TestDataGenerator.generateUserJsonList(count: 2);
      when(mockStorage.getObjectList(any)).thenReturn(usersJson);
      when(mockStorage.setObjectList(any, any)).thenAnswer((_) async => true);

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
    });

    test('should delete user successfully', () async {
      // Arrange
      final usersJson = TestDataGenerator.generateUserJsonList(count: 3);
      when(mockStorage.getObjectList(any)).thenReturn(usersJson);
      when(mockStorage.setObjectList(any, any)).thenAnswer((_) async => true);

      // Act
      final result = await userService.deleteUser('user_1');

      // Assert
      expect(result, isTrue);
    });
  });
}