// lib/app/presentation/modules/home/views/widgets/home_floating_action_button.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../config/router/routes.dart';

class HomeFloatingActionButton extends StatelessWidget {
  const HomeFloatingActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        // ✅ NAVEGACIÓN CON GoRouter AL MÓDULO CREATE
        GoRouter.of(context).pushNamed(Routes.create);
      },
      backgroundColor: Colors.blue[600],
      foregroundColor: Colors.white,
      elevation: 4,
      child: const Icon(Icons.person_add, size: 28),
    );
  }
}
