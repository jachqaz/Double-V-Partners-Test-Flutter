void main() {
  group('User Model', () {
    test('should create user from JSON', () {
      final json = {
        'id': '1',
        'name': 'John',
        'lastname': 'Doe',
        'birthDate': '1990-01-01T00:00:00.000Z',
        'addresses': [],
      };

      final user = User.fromJson(json);

      expect(user.id, '1');
      expect(user.name, 'John');
      expect(user.lastname, 'Doe');
    });

    test('should calculate address count correctly', () {
      final user = User(
        id: '1',
        name: 'Test',
        lastname: 'User',
        birthDate: DateTime.now(),
        addresses: [
          Address(id: '1', country: 'Country', state: 'State', city: 'City'),
        ],
      );

      expect(user.addressCount, 1);
    });

    test('should handle user extensions', () {
      // Test para extensiones de User
    });
  });
}
