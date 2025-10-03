// lib/app/presentation/modules/detail/controller/detailController.dart
import 'package:double_v_partners/app/domain/models/address/address.dart';
import 'package:double_v_partners/app/domain/models/user/user.dart';

import '../../../../data/localStorageService.dart';
import '../../../../domain/useCase/userService.dart';
import '../../../global/state_notifier.dart';
import '../state/detailState.dart';

class DetailController extends StateNotifier<DetailState> {
  // ✅ CORREGIDO: Recibir el userId en el constructor
  DetailController(DetailState state, {required String userId})
      : super(state.copyWith(userId: userId));

  late UserService _userService;

  @override
  Future<void> init() async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      final storage = await LocalStorageService.getInstance();
      _userService = UserService(storage);

      await _loadUser();

      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      print('Error initializing DetailController: $e');
    }
  }

  Future<void> _loadUser() async {
    try {
      // ✅ USAR EL userId RECIBIDO
      final user = await _userService.getUserById(state.userId);
      if (user != null) {
        state = state.copyWith(user: user);
        notifyListeners();
      } else {
        state = state.copyWith(error: 'Usuario no encontrado');
      }
    } catch (e) {
      state = state.copyWith(error: 'Error loading user: $e');
      print('Error loading user: $e');
    }
  }

  // Modificar usuario
  Future<bool> updateUser(User updatedUser) async {
    try {
      state = state.copyWith(isLoading: true);

      final result = await _userService.updateUser(updatedUser);
      if (result != null) {
        state =
            state.copyWith(user: result, isLoading: false, isEditing: false);
        notifyListeners();
        return true;
      }

      state = state.copyWith(isLoading: false, error: 'Error updating user');
      return false;
    } catch (e) {
      state =
          state.copyWith(isLoading: false, error: 'Error updating user: $e');
      return false;
    }
  }

  // Eliminar usuario
  Future<bool> deleteUser() async {
    try {
      if (state.user == null) return false;

      state = state.copyWith(isLoading: true);
      final success = await _userService.deleteUser(state.user!.id!);
      state = state.copyWith(isLoading: false);

      return success;
    } catch (e) {
      state =
          state.copyWith(isLoading: false, error: 'Error deleting user: $e');
      return false;
    }
  }

  // Crear dirección
  Future<bool> addAddress(Address address) async {
    try {
      if (state.user == null) return false;

      final updatedUser =
          await _userService.addAddressToUser(state.user!.id!, address);
      if (updatedUser != null) {
        state = state.copyWith(user: updatedUser);
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      state = state.copyWith(error: 'Error adding address: $e');
      return false;
    }
  }

  // Editar dirección
  Future<bool> updateAddress(int addressIndex, Address updatedAddress) async {
    try {
      if (state.user == null) return false;

      final addresses = List<Address>.from(state.user!.addresses ?? []);
      if (addressIndex >= 0 && addressIndex < addresses.length) {
        addresses[addressIndex] = updatedAddress;
        final updatedUser = state.user!.copyWith(addresses: addresses);
        return await updateUser(updatedUser);
      }
      return false;
    } catch (e) {
      state = state.copyWith(error: 'Error updating address: $e');
      return false;
    }
  }

  // Eliminar dirección
  Future<bool> deleteAddress(int addressIndex) async {
    try {
      if (state.user == null) return false;

      final addresses = List<Address>.from(state.user!.addresses ?? []);
      if (addressIndex >= 0 && addressIndex < addresses.length) {
        addresses.removeAt(addressIndex);
        final updatedUser = state.user!.copyWith(addresses: addresses);
        return await updateUser(updatedUser);
      }
      return false;
    } catch (e) {
      state = state.copyWith(error: 'Error deleting address: $e');
      return false;
    }
  }

  // Métodos de UI
  void setCurrentTab(int index) {
    state = state.copyWith(currentTabIndex: index);
    notifyListeners();
  }

  void setEditing(bool editing) {
    state = state.copyWith(isEditing: editing);
    notifyListeners();
  }

  // Refresh user data
  Future<void> refreshUser() async {
    await _loadUser();
  }
}