void main() {
  group('UserService', () {
    late UserService userService;
    late MockLocalStorageService mockStorage;

    setUp(() {
      mockStorage = MockLocalStorageService();
      userService = UserService(mockStorage);
    });

    test('should create user with generated ID', () async {
      final user = User(
        name: 'Test',
        lastname: 'User',
        birthDate: DateTime.now(),
        addresses: [],
      );

      when(mockStorage.getObjectList(any)).thenReturn([]);
      when(mockStorage.setObjectList(any, any)).thenAnswer((_) async => true);

      final createdUser = await userService.createUser(user);

      expect(createdUser.id, isNotNull);
      expect(createdUser.name, 'Test');
    });

    test('should filter users by search query', () {
      // Test para búsqueda de usuarios
    });

    test('should handle address operations correctly', () async {
      // Test para operaciones con direcciones
    });
  });
}
