// lib/app/presentation/modules/detail/views/detailViewDesk.dart
import 'package:double_v_partners/app/presentation/modules/detail/views/widgets/AddressesTab.dart';
import 'package:double_v_partners/app/presentation/modules/detail/views/widgets/detailHeaderWidget.dart';
import 'package:double_v_partners/app/presentation/modules/detail/views/widgets/detailTabsWidget.dart';
import 'package:double_v_partners/app/presentation/modules/detail/views/widgets/userActionsWidget.dart';
import 'package:double_v_partners/app/presentation/modules/detail/views/widgets/userInfoTab.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../config/router/routes.dart';
import '../../../../domain/models/address/address.dart';
import '../../../../domain/models/user/user.dart';
import '../../../global/widgets/dialogs/addressFormDialog.dart';
import '../../../global/widgets/dialogs/userFormDialog.dart';
import '../controller/detailController.dart';

class DetailViewDesk extends StatefulWidget {
  final String userId;

  const DetailViewDesk({super.key, required this.userId});

  @override
  State<DetailViewDesk> createState() => _DetailViewDeskState();
}

class _DetailViewDeskState extends State<DetailViewDesk> {
  @override
  void initState() {
    super.initState();
    // ✅ ACTUALIZAR userId EN EL CONTROLLER CUANDO LLEGA UNO NUEVO
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final controller = Provider.of<DetailController>(context, listen: false);
      controller.updateUserId(widget.userId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<DetailController>();
    final user = controller.state.user;

    if (controller.state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (user == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error, size: 64, color: Colors.red[400]),
            const SizedBox(height: 16),
            const Text(
              'Usuario no encontrado',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => GoRouter.of(context).goNamed(Routes.home),
              child: const Text('Volver al Inicio'),
            ),
          ],
        ),
      );
    }

    return DefaultTabController(
      length: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 20),
        child: Column(
          children: [
            DetailHeaderWidget(
              title: 'Detalles del Usuario',
              actions: [
                UserActionsWidget(
                  onEdit: () => _showEditUserDialog(context, controller, user),
                  onDelete: () => _showDeleteUserDialog(context, controller),
                  onContact: () => _contactUser(user),
                ),
              ],
            ),
            DetailTabsWidget(
              currentIndex: controller.state.currentTabIndex,
              onTabChanged: controller.setCurrentTab,
              addressCount: user.addressCount,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: TabBarView(
                children: [
                  UserInfoTab(user: user),
                  AddressesTab(
                    user: user,
                    onAddAddress: () =>
                        _showAddAddressDialog(context, controller),
                    onEditAddress: (address, index) => _showEditAddressDialog(
                        context, controller, address, index),
                    onDeleteAddress: (index) =>
                        _showDeleteAddressDialog(context, controller, index),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditUserDialog(
      BuildContext context, DetailController controller, User user) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => UserFormDialog(
        user: user,
        onSave: (updatedUser) async {
          final success = await controller.updateUser(updatedUser);
          if (success) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                    'Usuario ${updatedUser.name} actualizado exitosamente'),
                backgroundColor: Colors.green[600],
              ),
            );
          }
          Navigator.of(context).pop();
        },
      ),
    );
  }

  // MODIFICAR el método _showDeleteUserDialog en DetailViewWeb, DetailViewMobile y CreateViewDesk
  void _showDeleteUserDialog(
      BuildContext context, DetailController controller) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.warning, color: Colors.orange),
            SizedBox(width: 12),
            Text('Eliminar Usuario'),
          ],
        ),
        content: const Text(
            '¿Estás seguro de que quieres eliminar este usuario? Esta acción no se puede deshacer.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () async {
              final success = await controller.deleteUser();
              Navigator.of(context).pop();
              if (success) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Usuario eliminado exitosamente'),
                    backgroundColor: Colors.green,
                  ),
                );

                // ✅ ESPERAR UN POCO PARA QUE LA NOTIFICACIÓN SE PROCESE
                await Future.delayed(const Duration(milliseconds: 300));

                GoRouter.of(context).goNamed(Routes.home);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Error al eliminar el usuario'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  void _contactUser(User user) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Contactando a ${user.name} ${user.lastname}...'),
        backgroundColor: Colors.blue[600],
      ),
    );
  }

  void _showAddAddressDialog(
      BuildContext context, DetailController controller) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AddressFormDialog(
        onSave: (address) async {
          final success = await controller.addAddress(address);
          if (success) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Dirección agregada exitosamente'),
                backgroundColor: Colors.green[600],
              ),
            );
          }
          Navigator.of(context).pop();
        },
      ),
    );
  }

  void _showEditAddressDialog(BuildContext context, DetailController controller,
      Address address, int index) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AddressFormDialog(
        initialAddress: address,
        onSave: (updatedAddress) async {
          final success = await controller.updateAddress(index, updatedAddress);
          if (success) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Dirección actualizada exitosamente'),
                backgroundColor: Colors.green[600],
              ),
            );
          }
          Navigator.of(context).pop();
        },
      ),
    );
  }

  void _showDeleteAddressDialog(
      BuildContext context, DetailController controller, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.warning, color: Colors.orange),
            SizedBox(width: 12),
            Text('Eliminar Dirección'),
          ],
        ),
        content:
            const Text('¿Estás seguro de que quieres eliminar esta dirección?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () async {
              final success = await controller.deleteAddress(index);
              Navigator.of(context).pop();
              if (success) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Dirección eliminada exitosamente'),
                    backgroundColor: Colors.green,
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Error al eliminar la dirección'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }
}
