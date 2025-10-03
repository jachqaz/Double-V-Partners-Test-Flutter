import 'package:flutter/cupertino.dart';

import '../../../../domain/models/address/address.dart';
import '../../../../domain/models/user/user.dart';
import '../../../global/state_notifier.dart';
import '../state/createState.dart';

class CreateController extends StateNotifier<CreateState> {
  CreateController(
    super.state,
  );

  Future<void> init() async {}

  // Controladores de texto
  final TextEditingController nameController = TextEditingController();
  final TextEditingController lastnameController = TextEditingController();
  final TextEditingController birthDateController = TextEditingController();

  // Estado
  DateTime? _birthDate;
  final List<Address> _addresses = [];

  // Getters
  DateTime? get birthDate => _birthDate;

  List<Address> get addresses => _addresses;

  // Validación del formulario
  bool get isFormValid {
    return nameController.text.isNotEmpty &&
        lastnameController.text.isNotEmpty &&
        _birthDate != null &&
        _addresses.isNotEmpty;
  }

  // Manejo de fecha de nacimiento
  void setBirthDate(DateTime date) {
    _birthDate = date;
    birthDateController.text = _formatDate(date);
    notifyListeners();
  }

  // Manejo de direcciones
  void addAddress(Address address) {
    _addresses.add(address);
    notifyListeners();
  }

  void updateAddress(int index, Address address) {
    if (index >= 0 && index < _addresses.length) {
      _addresses[index] = address;
      notifyListeners();
    }
  }

  void removeAddress(int index) {
    if (index >= 0 && index < _addresses.length) {
      _addresses.removeAt(index);
      notifyListeners();
    }
  }

  // Limpiar formulario
  void clearForm() {
    nameController.clear();
    lastnameController.clear();
    birthDateController.clear();
    _birthDate = null;
    _addresses.clear();
    notifyListeners();
  }

  // Crear usuario
  User createUser() {
    return User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: nameController.text.trim(),
      lastname: lastnameController.text.trim(),
      birthDate: _birthDate,
      addresses: List<Address>.from(_addresses),
    );
  }

  // Validar si una dirección ya existe
  bool addressExists(Address newAddress) {
    return _addresses.any((address) =>
        address.country == newAddress.country &&
        address.state == newAddress.state &&
        address.city == newAddress.city);
  }

  // Obtener estadísticas
  Map<String, dynamic> getStats() {
    final uniqueCountries =
        _addresses.map((a) => a.country).where((c) => c != null).toSet();
    final uniqueCities =
        _addresses.map((a) => a.city).where((c) => c != null).toSet();

    return {
      'totalAddresses': _addresses.length,
      'uniqueCountries': uniqueCountries.length,
      'uniqueCities': uniqueCities.length,
    };
  }

  // Helper para formatear fecha
  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  // Dispose de recursos
  @override
  void dispose() {
    nameController.dispose();
    lastnameController.dispose();
    birthDateController.dispose();
    super.dispose();
  }
}
