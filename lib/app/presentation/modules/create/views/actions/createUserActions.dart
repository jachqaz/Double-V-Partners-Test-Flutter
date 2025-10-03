import 'package:double_v_partners/app/domain/models/address/address.dart';
import 'package:flutter/material.dart';

import '../../../../global/widgets/dialogs/addressFormDialog.dart';

class CreateUserActions {
  // Seleccionar fecha de nacimiento
  static Future<void> selectDate({
    required BuildContext context,
    required Function(DateTime) onDateSelected,
    DateTime? initialDate,
  }) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: Colors.blue[600]!,
              onPrimary: Colors.white,
            ),
            dialogBackgroundColor: Colors.white,
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != initialDate) {
      onDateSelected(picked);
    }
  }

  // Mostrar formulario de dirección
  static Future<void> showAddressForm({
    required BuildContext context,
    Address? initialAddress,
    required Function(Address) onSave,
    bool checkDuplicate = false,
    Function(String)? onDuplicateFound,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AddressFormDialog(
        initialAddress: initialAddress,
        onSave: onSave,
      ),
    );
  }

  // Confirmar eliminación de dirección
  static Future<void> confirmDeleteAddress({
    required BuildContext context,
    required Function() onConfirm,
    String addressInfo = 'esta dirección',
  }) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.warning, color: Colors.orange[600]),
            SizedBox(width: 12),
            Text('Eliminar Dirección'),
          ],
        ),
        content: Text(
            '¿Estás seguro de que quieres eliminar $addressInfo? Esta acción no se puede deshacer.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Cancelar', style: TextStyle(color: Colors.grey[600])),
          ),
          ElevatedButton(
            onPressed: () {
              onConfirm();
              Navigator.of(context).pop();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red[600],
            ),
            child: Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  // Mostrar diálogo de éxito
  static void showSuccessSnackBar({
    required BuildContext context,
    String message = 'Usuario creado exitosamente',
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 8),
            Text(message),
          ],
        ),
        backgroundColor: Colors.green[600],
        duration: Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  // Mostrar diálogo de error
  static void showErrorSnackBar({
    required BuildContext context,
    required String message,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.error, color: Colors.white),
            SizedBox(width: 8),
            Text(message),
          ],
        ),
        backgroundColor: Colors.red[600],
        duration: Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  // Validar formulario
  static bool validateForm({
    required GlobalKey<FormState> formKey,
    required bool hasAddresses,
    required BuildContext context,
  }) {
    if (!formKey.currentState!.validate()) {
      showErrorSnackBar(
          context: context,
          message: 'Por favor, completa todos los campos requeridos');
      return false;
    }

    if (!hasAddresses) {
      showErrorSnackBar(
          context: context, message: 'Debes agregar al menos una dirección');
      return false;
    }

    return true;
  }

  // Navegar de regreso con resultado
  static void navigateBackWithResult<T>({
    required BuildContext context,
    T? result,
  }) {
    Navigator.of(context).pop(result);
  }

  // Confirmar salida sin guardar
  static Future<bool> confirmExitWithoutSaving({
    required BuildContext context,
    bool hasUnsavedChanges = true,
  }) async {
    if (!hasUnsavedChanges) return true;

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Cambios sin guardar'),
        content: Text(
            'Tienes cambios sin guardar. ¿Estás seguro de que quieres salir?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text('Salir', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    return result ?? false;
  }
}
