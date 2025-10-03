// lib/app/presentation/modules/home/controller/homeController.dart
import 'package:double_v_partners/app/domain/models/user/user.dart';
import 'package:flutter/foundation.dart';

import '../../../../data/localStorageService.dart';
import '../../../../domain/useCase/notificationService.dart';
import '../../../../domain/useCase/userService.dart';
import '../../../global/state_notifier.dart';
import '../state/homeState.dart';

class HomeController extends StateNotifier<HomeState> {
  HomeController(super.state);

  late UserService _userService;
  List<User> _allUsers = [];
  List<User> _filteredUsers = [];
  final NotificationService _notificationService = NotificationService();

  List<User> get users => _filteredUsers;
  List<User> get allUsers => _allUsers;

  @override
  Future<void> init() async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      // Inicializar servicios
      final storage = await LocalStorageService.getInstance();
      _userService = UserService(storage);

      // Inicializar con datos de ejemplo si está vacío
      await _userService.initializeWithSampleData();

      // ✅ ESCUCHAR NOTIFICACIONES
      _notificationService.addListener(_onDataChanged);

      // Cargar usuarios
      await _loadUsers();

      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      print('Error initializing HomeController: $e');
    }
  }

  // ✅ NUEVO: Método para manejar cambios de datos
  void _onDataChanged() {
    if (kDebugMode) {
      print('🔄 HomeController: Data changed, reloading users...');
    }
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    try {
      _allUsers = await _userService.getAllUsers();
      _filteredUsers = List<User>.from(_allUsers);
      state = state.copyWith(users: _filteredUsers);
      notifyListeners();

      if (kDebugMode) {
        print('📊 HomeController: Loaded ${_allUsers.length} users');
      }
    } catch (e) {
      state = state.copyWith(error: 'Error loading users: $e');
      print('Error loading users: $e');
    }
  }

  // Método principal de filtrado que combina búsqueda y filtros
  void applyFilters({
    String searchQuery = '',
    String addressFilter = 'all',
  }) {
    List<User> filtered = List<User>.from(_allUsers);

    // Aplicar filtro de búsqueda
    if (searchQuery.isNotEmpty) {
      filtered = filtered.where((user) {
        final fullName =
            '${user.name ?? ''} ${user.lastname ?? ''}'.toLowerCase().trim();
        return fullName.contains(searchQuery.toLowerCase());
      }).toList();
    }

    // Aplicar filtro de direcciones
    if (addressFilter == 'with_addresses') {
      filtered = filtered.where((user) => user.addressCount > 0).toList();
    } else if (addressFilter == 'without_addresses') {
      filtered = filtered.where((user) => user.addressCount == 0).toList();
    }
    // 'all' no aplica filtro adicional

    _filteredUsers = filtered;
    state = state.copyWith(users: _filteredUsers, searchQuery: searchQuery);
    notifyListeners();
  }

  // Métodos individuales para compatibilidad con código existente
  void searchUsers(String query) {
    applyFilters(searchQuery: query);
  }

  void filterUsersByAddressCount(int? minAddresses) {
    String addressFilter = 'all';
    if (minAddresses == 1) {
      addressFilter = 'with_addresses';
    } else if (minAddresses == 0) {
      addressFilter = 'without_addresses';
    }
    applyFilters(addressFilter: addressFilter);
  }

  // Actualizar lista de usuarios
  Future<void> refreshUsers() async {
    try {
      state = state.copyWith(isLoading: true);
      await _loadUsers();
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state =
          state.copyWith(isLoading: false, error: 'Error refreshing users: $e');
      print('Error refreshing users: $e');
    }
  }

  // Eliminar usuario
  Future<bool> deleteUser(String userId) async {
    try {
      final success = await _userService.deleteUser(userId);
      if (success) {
        // ✅ NOTIFICAR QUE SE ELIMINÓ UN USUARIO
        _notificationService.notifyUserDeleted();
        return true;
      }
      return false;
    } catch (e) {
      state = state.copyWith(error: 'Error deleting user: $e');
      print('Error deleting user: $e');
      return false;
    }
  }

  // Obtener estadísticas
  Map<String, dynamic> getStats() {
    if (_allUsers.isEmpty) {
      return {
        'totalUsers': 0,
        'totalAddresses': 0,
        'averageAddresses': 0.0,
        'usersWithAddresses': 0,
        'usersWithoutAddresses': 0,
      };
    }

    final totalAddresses =
        _allUsers.fold(0, (sum, user) => sum + user.addressCount);
    final usersWithAddresses =
        _allUsers.where((user) => user.addressCount > 0).length;
    final usersWithoutAddresses =
        _allUsers.where((user) => user.addressCount == 0).length;

    return {
      'totalUsers': _allUsers.length,
      'totalAddresses': totalAddresses,
      'averageAddresses': totalAddresses / _allUsers.length,
      'usersWithAddresses': usersWithAddresses,
      'usersWithoutAddresses': usersWithoutAddresses,
    };
  }

  // Obtener estadísticas de usuarios filtrados
  Map<String, dynamic> getFilteredStats() {
    if (_filteredUsers.isEmpty) {
      return {
        'filteredUsers': 0,
        'filteredAddresses': 0,
        'filteredAverageAddresses': 0.0,
      };
    }

    final totalAddresses =
        _filteredUsers.fold(0, (sum, user) => sum + user.addressCount);

    return {
      'filteredUsers': _filteredUsers.length,
      'filteredAddresses': totalAddresses,
      'filteredAverageAddresses': totalAddresses / _filteredUsers.length,
    };
  }

  // Obtener usuario por ID
  Future<User?> getUserById(String userId) async {
    try {
      return await _userService.getUserById(userId);
    } catch (e) {
      print('Error getting user by ID: $e');
      return null;
    }
  }

  // Verificar si hay usuarios
  bool get hasUsers => _allUsers.isNotEmpty;

  // Verificar si hay resultados filtrados
  bool get hasFilteredUsers => _filteredUsers.isNotEmpty;

  // Obtener conteo para un filtro específico
  int getUserCountByFilter(String filter) {
    switch (filter) {
      case 'with_addresses':
        return _allUsers.where((user) => user.addressCount > 0).length;
      case 'without_addresses':
        return _allUsers.where((user) => user.addressCount == 0).length;
      case 'all':
      default:
        return _allUsers.length;
    }
  }

  // Limpiar filtros y mostrar todos los usuarios
  void clearFilters() {
    _filteredUsers = List<User>.from(_allUsers);
    state = state.copyWith(users: _filteredUsers, searchQuery: '');
    notifyListeners();
  }

  // Verificar si hay filtros activos
  bool get hasActiveFilters {
    return state.searchQuery.isNotEmpty ||
        _filteredUsers.length != _allUsers.length;
  }

  // Obtener usuarios por rango de edad
  List<User> getUsersByAgeRange(int minAge, int maxAge) {
    final now = DateTime.now();
    return _allUsers.where((user) {
      if (user.birthDate == null) return false;

      final age = now.difference(user.birthDate!).inDays ~/ 365;
      return age >= minAge && age <= maxAge;
    }).toList();
  }

  // Obtener usuarios por país
  List<User> getUsersByCountry(String country) {
    return _allUsers.where((user) {
      return user.addresses?.any((address) => address.country == country) ??
          false;
    }).toList();
  }

  // ✅ IMPORTANTE: Remover listener al dispose
  @override
  void dispose() {
    _notificationService.removeListener(_onDataChanged);
    super.dispose();
  }

  // Método para debug
  void printDebugInfo() {
    print('=== HOME CONTROLLER DEBUG INFO ===');
    print('Total users: ${_allUsers.length}');
    print('Filtered users: ${_filteredUsers.length}');
    print('Active filters: $hasActiveFilters');
    print('Search query: "${state.searchQuery}"');
    print('Stats: ${getStats()}');
    print('Filtered stats: ${getFilteredStats()}');
    print('==================================');
  }
}