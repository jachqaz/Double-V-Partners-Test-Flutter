// lib/app/presentation/modules/create/views/createViewWeb.dart
import 'package:double_v_partners/app/presentation/modules/create/views/widgets/AddressesSection.dart';
import 'package:double_v_partners/app/presentation/modules/create/views/widgets/createButtonWidget.dart';
import 'package:double_v_partners/app/presentation/modules/create/views/widgets/createHeaderWidget.dart';
import 'package:double_v_partners/app/presentation/modules/create/views/widgets/personalInfoSection.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../config/router/routes.dart';
import '../../../../domain/models/address/address.dart';
import '../../../global/widgets/dialogs/addressFormDialog.dart';
import '../controller/createController.dart';

class CreateViewWeb extends StatefulWidget {
  const CreateViewWeb({super.key});

  @override
  State<CreateViewWeb> createState() => _CreateViewWebState();
}

class _CreateViewWebState extends State<CreateViewWeb> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<CreateController>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 120, vertical: 20),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            const CreateHeaderWidget(),
            const SizedBox(height: 20),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: PersonalInfoSection(
                      nameController: controller.nameController,
                      lastnameController: controller.lastnameController,
                      birthDateController: controller.birthDateController,
                      onSelectDate: () => _selectDate(context, controller),
                      onValidateForm: controller.validateForm,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: AddressesSection(
                      addresses: controller.state.addresses,
                      onAddAddress: () =>
                          _showAddAddressDialog(context, controller),
                      onEditAddress: (address, index) => _showEditAddressDialog(
                          context, controller, address, index),
                      onDeleteAddress: (index) =>
                          _showDeleteAddressDialog(context, controller, index),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            CreateButtonWidget(
              isFormValid: controller.state.isFormValid,
              isLoading: controller.state.isLoading,
              onCreate: () => _createUser(context, controller),
            ),
          ],
        ),
      ),
    );
  }

  void _selectDate(BuildContext context, CreateController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: controller.state.birthDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      controller.setBirthDate(picked);
    }
  }

  void _showAddAddressDialog(
      BuildContext context, CreateController controller) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AddressFormDialog(
        onSave: (address) {
          if (!controller.addressExists(address)) {
            controller.addAddress(address);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Esta dirección ya existe'),
                backgroundColor: Colors.orange,
              ),
            );
          }
        },
      ),
    );
  }

  void _showEditAddressDialog(BuildContext context, CreateController controller,
      Address address, int index) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AddressFormDialog(
        initialAddress: address,
        onSave: (updatedAddress) {
          controller.updateAddress(index, updatedAddress);
        },
      ),
    );
  }

  void _showDeleteAddressDialog(
      BuildContext context, CreateController controller, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar Dirección'),
        content:
            const Text('¿Estás seguro de que quieres eliminar esta dirección?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              controller.removeAddress(index);
              Navigator.of(context).pop();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  Future<void> _createUser(
      BuildContext context, CreateController controller) async {
    if (_formKey.currentState!.validate() && controller.state.isFormValid) {
      final user = await controller.createUser();
      if (user != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Usuario ${user.name} creado exitosamente'),
            backgroundColor: Colors.green[600],
            duration: const Duration(seconds: 2),
          ),
        );

        // ✅ ESPERAR UN POCO PARA QUE LA NOTIFICACIÓN SE PROCESE
        await Future.delayed(const Duration(milliseconds: 300));

        // ✅ NAVEGAR AL HOME (se recargará automáticamente)
        GoRouter.of(context).goNamed(Routes.home);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Error al crear el usuario'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _navigateToHome(BuildContext context) {
    // Navegar al home y forzar refresh
    GoRouter.of(context).goNamed(Routes.home);

    // Opcional: Podrías usar un callback para refresh específico
    // si necesitas más control sobre el refresh del home
  }
}