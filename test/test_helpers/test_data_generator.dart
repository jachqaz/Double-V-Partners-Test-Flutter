import 'package:double_v_partners/app/domain/models/address/address.dart';
import 'package:double_v_partners/app/domain/models/user/user.dart';

class TestDataGenerator {
  static User createTestUser({
    String? id,
    String? name,
    String? lastname,
    DateTime? birthDate,
    List<Address>? addresses,
  }) {
    return User(
      id: id ?? 'test_user_${DateTime.now().millisecondsSinceEpoch}',
      name: name ?? 'Test',
      lastname: lastname ?? 'User',
      birthDate: birthDate ?? DateTime(1990, 5, 15),
      addresses: addresses ?? [createTestAddress()],
    );
  }

  static Address createTestAddress({
    String? id,
    String? country,
    String? state,
    String? city,
  }) {
    return Address(
      id: id ?? 'test_address_${DateTime.now().millisecondsSinceEpoch}',
      country: country ?? 'Test Country',
      state: state ?? 'Test State',
      city: city ?? 'Test City',
    );
  }

  static List<User> generateUsers({int count = 5}) {
    return List.generate(count, (index) {
      return createTestUser(
        id: 'user_$index',
        name: 'User$index',
        lastname: 'Lastname$index',
        birthDate: DateTime(1990 + index, 1, 1),
        addresses: List.generate(
          index % 3,
          (addrIndex) => createTestAddress(
            id: 'addr_${index}_$addrIndex',
            city: 'City${index}_$addrIndex',
          ),
        ),
      );
    });
  }

  static List<Map<String, dynamic>> generateUserJsonList({int count = 3}) {
    return List.generate(count, (index) {
      return {
        'id': 'user_$index',
        'name': 'User$index',
        'lastname': 'Lastname$index',
        'birthDate': DateTime(1990 + index, 1, 1).toIso8601String(),
        'addresses': List.generate(
          index % 2,
          (addrIndex) => {
            'id': 'addr_${index}_$addrIndex',
            'country': 'Country$index',
            'state': 'State$index',
            'city': 'City${index}_$addrIndex',
          },
        ),
      };
    });
  }
}