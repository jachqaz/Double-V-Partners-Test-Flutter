void main() {
  group('CreateController', () {
    late CreateController controller;
    late MockUserService mockUserService;

    setUp(() {
      mockUserService = MockUserService();
      controller = CreateController(CreateState.initial())
        ..userService = mockUserService;
    });

    test('should validate form correctly', () {
      controller.nameController.text = 'John';
      controller.lastnameController.text = 'Doe';
      controller.setBirthDate(DateTime(1990, 1, 1));
      controller.addAddress(Address(
        id: '1',
        country: 'Country',
        state: 'State',
        city: 'City',
      ));

      controller.validateForm();

      expect(controller.state.isFormValid, true);
    });

    test('should detect duplicate addresses', () {
      final address = Address(
        country: 'Country',
        state: 'State',
        city: 'City',
      );

      controller.addAddress(address);
      final isDuplicate = controller.addressExists(address);

      expect(isDuplicate, true);
    });

    test('should create user successfully', () async {
      when(mockUserService.createUser(any)).thenAnswer((_) async => User(
            name: 'Test',
            lastname: 'User',
            birthDate: DateTime.now(),
            addresses: [],
          ));

      // Configurar formulario válido
      controller.nameController.text = 'Test';
      controller.lastnameController.text = 'User';
      controller.setBirthDate(DateTime(1990, 1, 1));
      controller.addAddress(Address(
        country: 'Country',
        state: 'State',
        city: 'City',
      ));

      final user = await controller.createUser();

      expect(user, isNotNull);
      verify(mockUserService.createUser(any)).called(1);
    });
  });
}
