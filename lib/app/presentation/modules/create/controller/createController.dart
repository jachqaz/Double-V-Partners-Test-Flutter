// lib/app/presentation/modules/create/controller/createController.dart
import 'package:double_v_partners/app/domain/models/address/address.dart';
import 'package:double_v_partners/app/domain/models/user/user.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';

import '../../../../data/localStorageService.dart';
import '../../../../domain/useCase/notificationService.dart';
import '../../../../domain/useCase/userService.dart';
import '../../../global/state_notifier.dart';
import '../state/createState.dart';

class CreateController extends StateNotifier<CreateState> {
  CreateController(super.state);

  late UserService _userService;
  final NotificationService _notificationService = NotificationService();

  // Controladores de texto
  final TextEditingController nameController = TextEditingController();
  final TextEditingController lastnameController = TextEditingController();
  final TextEditingController birthDateController = TextEditingController();

  @override
  Future<void> init() async {
    try {
      final storage = await LocalStorageService.getInstance();
      _userService = UserService(storage);
    } catch (e) {
      state = state.copyWith(error: 'Error initializing controller: $e');
      print('Error initializing CreateController: $e');
    }
  }

  // Validación del formulario
  void validateForm() {
    final isValid = nameController.text.isNotEmpty &&
        lastnameController.text.isNotEmpty &&
        state.birthDate != null &&
        state.addresses.isNotEmpty;

    state = state.copyWith(isFormValid: isValid);
    notifyListeners();
  }

  // Manejo de fecha de nacimiento
  void setBirthDate(DateTime date) {
    state = state.copyWith(birthDate: date);
    birthDateController.text = _formatDate(date);
    validateForm();
    notifyListeners();
  }

  // Agregar direcciones
  void addAddress(Address address) {
    final newAddresses = List<Address>.from(state.addresses)..add(address);
    state = state.copyWith(addresses: newAddresses);
    validateForm();
    notifyListeners();
  }

  // Editar dirección
  void updateAddress(int index, Address address) {
    final newAddresses = List<Address>.from(state.addresses);
    if (index >= 0 && index < newAddresses.length) {
      newAddresses[index] = address;
      state = state.copyWith(addresses: newAddresses);
      notifyListeners();
    }
  }

  // Eliminar dirección
  void removeAddress(int index) {
    final newAddresses = List<Address>.from(state.addresses);
    if (index >= 0 && index < newAddresses.length) {
      newAddresses.removeAt(index);
      state = state.copyWith(addresses: newAddresses);
      validateForm();
      notifyListeners();
    }
  }

  // Crear usuario
  Future<User?> createUser() async {
    try {
      if (!state.isFormValid) return null;

      state = state.copyWith(isLoading: true);

      final user = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: nameController.text.trim(),
        lastname: lastnameController.text.trim(),
        birthDate: state.birthDate,
        addresses: List<Address>.from(state.addresses),
      );

      final createdUser = await _userService.createUser(user);

      state = state.copyWith(isLoading: false);

      // ✅ NOTIFICAR QUE SE CREÓ UN USUARIO
      if (createdUser != null) {
        _notificationService.notifyUserCreated();
        if (kDebugMode) {
          print('✅ CreateController: User created and notification sent');
        }
      }

      return createdUser;
    } catch (e) {
      state =
          state.copyWith(isLoading: false, error: 'Error creating user: $e');
      return null;
    }
  }

  // Limpiar formulario
  void clearForm() {
    nameController.clear();
    lastnameController.clear();
    birthDateController.clear();
    state = state.copyWith(
      addresses: [],
      birthDate: null,
      isFormValid: false,
      error: null,
    );
    notifyListeners();
  }

  // Validar si una dirección ya existe
  bool addressExists(Address newAddress) {
    return state.addresses.any((address) =>
        address.country == newAddress.country &&
        address.state == newAddress.state &&
        address.city == newAddress.city);
  }

  // Helper para formatear fecha
  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  void dispose() {
    nameController.dispose();
    lastnameController.dispose();
    birthDateController.dispose();
    super.dispose();
  }
}