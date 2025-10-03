void main() {
  group('HomeController', () {
    late HomeController controller;
    late MockUserService mockUserService;
    late MockNotificationService mockNotificationService;

    setUp(() {
      mockUserService = MockUserService();
      mockNotificationService = MockNotificationService();
      controller = HomeController(HomeState.initial())
        ..userService = mockUserService
        ..notificationService = mockNotificationService;
    });

    test('should initialize and load users', () async {
      when(mockUserService.getAllUsers()).thenAnswer((_) async => []);
      when(mockUserService.initializeWithSampleData()).thenAnswer((_) async {});

      await controller.init();

      expect(controller.state.isLoading, false);
      verify(mockUserService.getAllUsers()).called(1);
    });

    test('should filter users by search query', () {
      final users = [
        User(
            name: 'John',
            lastname: 'Doe',
            birthDate: DateTime.now(),
            addresses: []),
        User(
            name: 'Jane',
            lastname: 'Smith',
            birthDate: DateTime.now(),
            addresses: []),
      ];

      controller.allUsers = users;
      controller.searchUsers('John');

      expect(controller.users.length, 1);
      expect(controller.users.first.name, 'John');
    });

    test('should calculate statistics correctly', () {
      // Test para estadísticas
    });

    test('should handle notifications', () {
      // Test para manejo de notificaciones
    });
  });
}
