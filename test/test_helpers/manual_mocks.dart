import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:double_v_partners/app/data/localStorageService.dart';
import 'package:double_v_partners/app/domain/models/address/address.dart';
import 'package:double_v_partners/app/domain/models/user/user.dart';
import 'package:double_v_partners/app/domain/useCase/notificationService.dart';
import 'package:double_v_partners/app/domain/useCase/userService.dart';

// Mock manual para LocalStorageService con implementación específica
class ManualMockLocalStorageService extends Mock
    implements LocalStorageService {
  final Map<String, dynamic> _storage = {};

  @override
  Future<bool> setString(String key, String value) async {
    _storage[key] = value;
    return true;
  }

  @override
  String getString(String key, {String defaultValue = ''}) {
    return _storage[key] ?? defaultValue;
  }

  @override
  Future<bool> setObjectList(
      String key, List<Map<String, dynamic>> objects) async {
    _storage[key] = objects;
    return true;
  }

  @override
  List<Map<String, dynamic>> getObjectList(String key) {
    return _storage[key] ?? [];
  }

  @override
  Future<bool> setBool(String key, bool value) async {
    _storage[key] = value;
    return true;
  }

  @override
  bool getBool(String key, {bool defaultValue = false}) {
    return _storage[key] ?? defaultValue;
  }

  @override
  Future<bool> setInt(String key, int value) async {
    _storage[key] = value;
    return true;
  }

  @override
  int getInt(String key, {int defaultValue = 0}) {
    return _storage[key] ?? defaultValue;
  }

  @override
  Future<bool> setDouble(String key, double value) async {
    _storage[key] = value;
    return true;
  }

  @override
  double getDouble(String key, {double defaultValue = 0.0}) {
    return _storage[key] ?? defaultValue;
  }

  @override
  Future<bool> setStringList(String key, List<String> value) async {
    _storage[key] = value;
    return true;
  }

  @override
  List<String> getStringList(String key, {List<String>? defaultValue}) {
    return _storage[key] ?? defaultValue ?? [];
  }

  @override
  Future<bool> setObject(String key, Map<String, dynamic> object) async {
    final jsonString = jsonEncode(object);
    return await setString(key, jsonString);
  }

  @override
  Map<String, dynamic> getObject(String key) {
    final jsonString = getString(key);
    if (jsonString.isEmpty) return {};
    try {
      return jsonDecode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      return {};
    }
  }

  @override
  Future<bool> remove(String key) async {
    _storage.remove(key);
    return true;
  }

  @override
  Future<bool> clear() async {
    _storage.clear();
    return true;
  }

  @override
  bool containsKey(String key) {
    return _storage.containsKey(key);
  }
}

// Mock manual para UserService con implementación específica
class ManualMockUserService extends Mock implements UserService {
  final List<User> _users = [];

  @override
  Future<List<User>> getAllUsers() async {
    return List<User>.from(_users);
  }

  @override
  Future<User> createUser(User user) async {
    final userWithId = user.copyWith(
      id: user.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
    );
    _users.add(userWithId);
    return userWithId;
  }

  @override
  Future<User?> getUserById(String userId) async {
    try {
      return _users.firstWhere((user) => user.id == userId);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<User?> updateUser(User updatedUser) async {
    final index = _users.indexWhere((user) => user.id == updatedUser.id);
    if (index != -1) {
      _users[index] = updatedUser;
      return updatedUser;
    }
    return null;
  }

  @override
  Future<bool> deleteUser(String userId) async {
    final initialLength = _users.length;
    _users.removeWhere((user) => user.id == userId);
    return _users.length < initialLength;
  }

  @override
  Future<User?> addAddressToUser(String userId, Address address) async {
    final user = await getUserById(userId);
    if (user == null) return null;

    final updatedAddresses = List<Address>.from(user.addresses ?? [])
      ..add(address.copyWith(
        id: address.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      ));

    final updatedUser = user.copyWith(addresses: updatedAddresses);
    return await updateUser(updatedUser);
  }

  @override
  Future<User?> updateUserAddress(String userId, Address updatedAddress) async {
    final user = await getUserById(userId);
    if (user == null) return null;

    final addresses = List<Address>.from(user.addresses ?? []);
    final addressIndex =
        addresses.indexWhere((addr) => addr.id == updatedAddress.id);

    if (addressIndex == -1) return user;

    addresses[addressIndex] = updatedAddress;
    final updatedUser = user.copyWith(addresses: addresses);
    return await updateUser(updatedUser);
  }

  @override
  Future<User?> deleteUserAddress(String userId, String addressId) async {
    final user = await getUserById(userId);
    if (user == null) return null;

    final addresses = List<Address>.from(user.addresses ?? [])
      ..removeWhere((addr) => addr.id == addressId);

    final updatedUser = user.copyWith(addresses: addresses);
    return await updateUser(updatedUser);
  }

  @override
  Future<List<Address>> getUserAddresses(String userId) async {
    final user = await getUserById(userId);
    return user?.addresses ?? [];
  }

  @override
  Future<void> initializeWithSampleData() async {
    // Mock implementation
    await Future.delayed(Duration.zero);
  }
}

// Mock manual para NotificationService con contadores
class ManualMockNotificationService extends Mock
    implements NotificationService {
  int notifyUserCreatedCallCount = 0;
  int notifyUserUpdatedCallCount = 0;
  int notifyUserDeletedCallCount = 0;
  int notifyDataChangedCallCount = 0;

  @override
  void notifyUserCreated() {
    notifyUserCreatedCallCount++;
    super.notifyUserCreated();
  }

  @override
  void notifyUserUpdated() {
    notifyUserUpdatedCallCount++;
    super.notifyUserUpdated();
  }

  @override
  void notifyUserDeleted() {
    notifyUserDeletedCallCount++;
    super.notifyUserDeleted();
  }

  @override
  void notifyDataChanged() {
    notifyDataChangedCallCount++;
    super.notifyDataChanged();
  }
}

// Mocks simples sin implementación específica (para cuando solo necesitas verify)
class SimpleMockLocalStorageService extends Mock
    implements LocalStorageService {}

class SimpleMockUserService extends Mock implements UserService {}

class SimpleMockNotificationService extends Mock
    implements NotificationService {}

class MockUser extends Mock implements User {}

class MockAddress extends Mock implements Address {}
