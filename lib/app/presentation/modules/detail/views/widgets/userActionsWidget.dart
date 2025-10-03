// lib/app/presentation/modules/detail/views/widgets/user_actions_widget.dart
import 'package:flutter/material.dart';

class UserActionsWidget extends StatelessWidget {
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onContact;
  final bool isCompact;

  const UserActionsWidget({
    super.key,
    required this.onEdit,
    required this.onDelete,
    required this.onContact,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isCompact) {
      return Row(
        children: [
          Expanded(
            child: _buildActionButton(
              icon: Icons.edit,
              label: 'Editar',
              color: Colors.orange,
              onPressed: onEdit,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _buildActionButton(
              icon: Icons.email,
              label: 'Contactar',
              color: Colors.green,
              onPressed: onContact,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _buildActionButton(
              icon: Icons.delete,
              label: 'Eliminar',
              color: Colors.red,
              onPressed: onDelete,
            ),
          ),
        ],
      );
    }

    return Wrap(
      spacing: 12,
      runSpacing: 8,
      children: [
        _buildActionButton(
          icon: Icons.edit,
          label: 'Editar Usuario',
          color: Colors.orange[600]!,
          onPressed: onEdit,
        ),
        _buildActionButton(
          icon: Icons.email,
          label: 'Contactar',
          color: Colors.green[600]!,
          onPressed: onContact,
        ),
        _buildActionButton(
          icon: Icons.delete,
          label: 'Eliminar Usuario',
          color: Colors.red[600]!,
          onPressed: onDelete,
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onPressed,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
