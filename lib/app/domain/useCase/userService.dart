import 'package:double_v_partners/app/domain/models/address/address.dart';
import 'package:double_v_partners/app/domain/models/user/user.dart';

import '../../data/localStorageService.dart';
import '../../data/sample/SampleData.dart';

class UserService {
  static const String _usersKey = 'double_v_partners_users';
  static const String _initializedKey = 'double_v_partners_initialized';
  final LocalStorageService _storage;

  UserService(this._storage);

  // 2. Obtener todos los usuarios
  Future<List<User>> getAllUsers() async {
    try {
      final usersJson = _storage.getObjectList(_usersKey);

      final users = usersJson.map((userJson) {
        return User.fromJson(userJson);
      }).toList();

      return users;
    } catch (e) {
      print('Error getting all users: $e');
      return [];
    }
  }

  // 3. Crear un usuario con direcciones
  Future<User> createUser(User user) async {
    try {
      final users = await getAllUsers();

      // Generar ID único si no viene
      final userWithId = user.copyWith(
        id: user.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      );

      users.add(userWithId);

      // Guardar en almacenamiento
      final usersJson = users.map((u) => u.toJson()).toList();
      await _storage.setObjectList(_usersKey, usersJson);

      return userWithId;
    } catch (e) {
      print('Error creating user: $e');
      throw Exception('No se pudo crear el usuario');
    }
  }

  // 4. Obtener un usuario con todas sus direcciones
  Future<User?> getUserById(String userId) async {
    try {
      final users = await getAllUsers();
      return users.firstWhere(
        (user) => user.id == userId,
        orElse: () => User(
          id: '',
          name: '',
          lastname: '',
          birthDate: DateTime.now(),
          addresses: [],
        ),
      );
    } catch (e) {
      print('Error getting user by ID: $e');
      return null;
    }
  }

  // 5. Modificar el usuario
  Future<User?> updateUser(User updatedUser) async {
    try {
      final users = await getAllUsers();
      final userIndex = users.indexWhere((user) => user.id == updatedUser.id);

      if (userIndex == -1) {
        return null;
      }

      users[userIndex] = updatedUser;

      // Guardar cambios
      final usersJson = users.map((u) => u.toJson()).toList();
      await _storage.setObjectList(_usersKey, usersJson);

      return updatedUser;
    } catch (e) {
      print('Error updating user: $e');
      return null;
    }
  }

  // 6. Eliminar el usuario
  Future<bool> deleteUser(String userId) async {
    try {
      final users = await getAllUsers();
      users.removeWhere((user) => user.id == userId);

      // Guardar cambios
      final usersJson = users.map((u) => u.toJson()).toList();
      await _storage.setObjectList(_usersKey, usersJson);

      return true;
    } catch (e) {
      print('Error deleting user: $e');
      return false;
    }
  }

  // 7. Agregar dirección a usuario
  Future<User?> addAddressToUser(String userId, Address address) async {
    try {
      final user = await getUserById(userId);
      if (user == null) return null;

      final updatedAddresses = List<Address>.from(user.addresses ?? [])
        ..add(address.copyWith(
          id: address.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        ));

      final updatedUser = user.copyWith(addresses: updatedAddresses);
      return await updateUser(updatedUser);
    } catch (e) {
      print('Error adding address to user: $e');
      return null;
    }
  }

  // 8. Modificar dirección de usuario
  Future<User?> updateUserAddress(String userId, Address updatedAddress) async {
    try {
      final user = await getUserById(userId);
      if (user == null) return null;

      final addresses = List<Address>.from(user.addresses ?? []);
      final addressIndex =
          addresses.indexWhere((addr) => addr.id == updatedAddress.id);

      if (addressIndex == -1) return user;

      addresses[addressIndex] = updatedAddress;
      final updatedUser = user.copyWith(addresses: addresses);

      return await updateUser(updatedUser);
    } catch (e) {
      print('Error updating user address: $e');
      return null;
    }
  }

  // 9. Eliminar dirección de usuario
  Future<User?> deleteUserAddress(String userId, String addressId) async {
    try {
      final user = await getUserById(userId);
      if (user == null) return null;

      final addresses = List<Address>.from(user.addresses ?? [])
        ..removeWhere((addr) => addr.id == addressId);

      final updatedUser = user.copyWith(addresses: addresses);
      return await updateUser(updatedUser);
    } catch (e) {
      print('Error deleting user address: $e');
      return null;
    }
  }

  // 10. Listar direcciones para un usuario
  Future<List<Address>> getUserAddresses(String userId) async {
    try {
      final user = await getUserById(userId);
      return user?.addresses ?? [];
    } catch (e) {
      print('Error getting user addresses: $e');
      return [];
    }
  }

  Future<void> initializeWithSampleData() async {
    try {
      // Verificar si ya fue inicializado
      final alreadyInitialized = _storage.getBool(_initializedKey);
      if (alreadyInitialized) {
        return; // Ya fue inicializado, no hacer nada
      }

      final users = await getAllUsers();
      if (users.isEmpty) {
        print('Initializing with sample data...');

        // Crear usuarios de ejemplo
        for (final userData in SampleData.sampleUsers) {
          // Convertir string de fecha a DateTime
          final birthDate = DateTime.parse(userData['birthDate']);

          // Convertir direcciones
          final addresses = (userData['addresses'] as List)
              .map((addr) => Address.fromJson(addr))
              .toList();

          final user = User(
            id: userData['id'],
            name: userData['name'],
            lastname: userData['lastname'],
            birthDate: birthDate,
            addresses: addresses,
          );

          await createUser(user);
        }

        // Marcar como inicializado
        await _storage.setBool(_initializedKey, true);
        print('Sample data initialized successfully');
      }
    } catch (e) {
      print('Error initializing sample data: $e');
    }
  }
}
