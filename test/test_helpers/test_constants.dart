class TestConstants {
  static const String testUserId = 'test_user_123';
  static const String testUserName = 'Test';
  static const String testUserLastname = 'User';
  static final DateTime testBirthDate = DateTime(1990, 5, 15);

  static const String testAddressId = 'test_address_123';
  static const String testCountry = 'Test Country';
  static const String testState = 'Test State';
  static const String testCity = 'Test City';

  static const String storageUsersKey = 'double_v_partners_users';
  static const String storageInitializedKey = 'double_v_partners_initialized';

  static Map<String, dynamic> get sampleUserJson => {
        'id': testUserId,
        'name': testUserName,
        'lastname': testUserLastname,
        'birthDate': testBirthDate.toIso8601String(),
        'addresses': [
          {
            'id': testAddressId,
            'country': testCountry,
            'state': testState,
            'city': testCity,
          }
        ],
      };

  static Map<String, dynamic> get sampleAddressJson => {
        'id': testAddressId,
        'country': testCountry,
        'state': testState,
        'city': testCity,
      };
}