// lib/app/presentation/modules/home/controller/homeController.dart
import 'package:double_v_partners/app/domain/models/user/user.dart';

import '../../../../data/localStorageService.dart';
import '../../../../domain/useCase/userService.dart';
import '../../../global/state_notifier.dart';
import '../state/homeState.dart';

class HomeController extends StateNotifier<HomeState> {
  HomeController(super.state);

  late UserService _userService;
  List<User> _users = [];

  List<User> get users => _users;

  @override
  Future<void> init() async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      // Inicializar servicios
      final storage = await LocalStorageService.getInstance();
      _userService = UserService(storage);

      // Inicializar con datos de ejemplo si está vacío
      await _userService.initializeWithSampleData();

      // Cargar usuarios
      await _loadUsers();

      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      print('Error initializing HomeController: $e');
    }
  }

  Future<void> _loadUsers() async {
    try {
      _users = await _userService.getAllUsers();
      state = state.copyWith(users: _users);
      notifyListeners();
    } catch (e) {
      state = state.copyWith(error: 'Error loading users: $e');
      print('Error loading users: $e');
    }
  }

  // Actualizar lista de usuarios
  Future<void> refreshUsers() async {
    await _loadUsers();
  }

  // Eliminar usuario
  Future<bool> deleteUser(String userId) async {
    try {
      final success = await _userService.deleteUser(userId);
      if (success) {
        await _loadUsers(); // Recargar lista
        return true;
      }
      return false;
    } catch (e) {
      state = state.copyWith(error: 'Error deleting user: $e');
      print('Error deleting user: $e');
      return false;
    }
  }

  // Buscar usuarios
  void searchUsers(String query) {
    if (query.isEmpty) {
      state = state.copyWith(users: _users);
    } else {
      final filteredUsers = _users.where((user) {
        final fullName = '${user.name} ${user.lastname}'.toLowerCase();
        return fullName.contains(query.toLowerCase());
      }).toList();
      state = state.copyWith(users: filteredUsers);
    }
    notifyListeners();
  }

  // Filtrar usuarios por cantidad de direcciones
  void filterUsersByAddressCount(int? minAddresses) {
    if (minAddresses == null) {
      state = state.copyWith(users: _users);
    } else {
      final filteredUsers = _users.where((user) {
        return user.addressCount >= minAddresses;
      }).toList();
      state = state.copyWith(users: filteredUsers);
    }
    notifyListeners();
  }

  // Obtener estadísticas
  Map<String, dynamic> getStats() {
    if (_users.isEmpty) {
      return {
        'totalUsers': 0,
        'totalAddresses': 0,
        'averageAddresses': 0,
        'usersWithAddresses': 0,
      };
    }

    final totalAddresses =
        _users.fold(0, (sum, user) => sum + user.addressCount);
    final usersWithAddresses =
        _users.where((user) => user.addressCount > 0).length;

    return {
      'totalUsers': _users.length,
      'totalAddresses': totalAddresses,
      'averageAddresses': totalAddresses / _users.length,
      'usersWithAddresses': usersWithAddresses,
    };
  }
}