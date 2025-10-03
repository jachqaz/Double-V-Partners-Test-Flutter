// lib/app/presentation/modules/detail/views/widgets/user_info_tab.dart
import 'package:double_v_partners/app/domain/models/user/user.dart';
import 'package:flutter/material.dart';

class UserInfoTab extends StatelessWidget {
  final User user;
  final bool isCompact;

  const UserInfoTab({
    super.key,
    required this.user,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: isCompact ? const EdgeInsets.all(16) : const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isCompact) ...[
            _buildSectionTitle('Información Personal'),
            const SizedBox(height: 20),
          ],
          _buildInfoCard(),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.blue[800],
      ),
    );
  }

  Widget _buildInfoCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.blue[50]!, Colors.white],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              _buildInfoRow('ID Usuario', user.id ?? 'N/A'),
              _buildInfoRow('Nombre', user.name ?? 'N/A'),
              _buildInfoRow('Apellido', user.lastname ?? 'N/A'),
              _buildInfoRow('Fecha de Nacimiento', _formatDate(user.birthDate)),
              _buildInfoRow('Edad', '${_calculateAge(user.birthDate)} años'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              '$label:',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.blue[700],
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(
                color: Colors.grey[800],
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'No especificada';
    return '${date.day}/${date.month}/${date.year}';
  }

  int _calculateAge(DateTime? birthDate) {
    if (birthDate == null) return 0;
    final now = DateTime.now();
    return now.difference(birthDate).inDays ~/ 365;
  }
}
