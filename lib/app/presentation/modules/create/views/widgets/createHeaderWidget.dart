// lib/app/presentation/modules/create/views/widgets/create_header_widget.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../config/router/routes.dart';
import '../../../../global/platformUtils.dart';

class CreateHeaderWidget extends StatelessWidget {
  final bool showBackButton;

  const CreateHeaderWidget({
    super.key,
    this.showBackButton = true,
  });

  @override
  Widget build(BuildContext context) {
    if (PlatformUtils.isWeb) {
      return _buildWebHeader(context);
    } else if (PlatformUtils.isDesktop) {
      return _buildDesktopHeader(context);
    } else {
      return _buildMobileHeader(context);
    }
  }

  Widget _buildWebHeader(BuildContext context) {
    return Card(
      elevation: 4,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [Colors.blue[50]!, Colors.white],
          ),
        ),
        child: Row(
          children: [
            Icon(Icons.person_add, size: 32, color: Colors.blue[700]),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Crear Nuevo Usuario',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue[800],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Completa la información del usuario y sus direcciones',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            if (showBackButton)
              IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.blue[700]),
                onPressed: () => GoRouter.of(context).goNamed(Routes.home),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopHeader(BuildContext context) {
    return Card(
      elevation: 4,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [Colors.blue[50]!, Colors.white],
          ),
        ),
        child: Row(
          children: [
            Icon(Icons.person_add, size: 28, color: Colors.blue[700]),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Crear Nuevo Usuario',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[800],
                ),
              ),
            ),
            if (showBackButton)
              IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.blue[700]),
                onPressed: () => GoRouter.of(context).goNamed(Routes.home),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileHeader(BuildContext context) {
    return AppBar(
      leading: showBackButton
          ? IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => GoRouter.of(context).goNamed(Routes.home),
            )
          : null,
      title: const Text(
        'Crear Usuario',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: Colors.blue[700],
      elevation: 0,
    );
  }
}
