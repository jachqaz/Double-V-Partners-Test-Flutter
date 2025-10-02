import 'package:double_v_partners/app/domain/models/user/user.dart';
import 'package:flutter/material.dart';

import '../../../../../domain/models/address/address.dart';

// Widgets compartidos para todas las vistas de detalle

class UserProfileCardWidget extends StatelessWidget {
  final User user;
  final bool isCompact;

  const UserProfileCardWidget({
    super.key,
    required this.user,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(isCompact ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Avatar
            Container(
              width: isCompact ? 80 : 100,
              height: isCompact ? 80 : 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.blue[400]!, Colors.blue[700]!],
                ),
              ),
              child: Center(
                child: Text(
                  _getInitials(user),
                  style: TextStyle(
                    fontSize: isCompact ? 24 : 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(height: isCompact ? 12 : 20),

            // Nombre completo
            Text(
              '${user.name} ${user.lastname}',
              style: TextStyle(
                fontSize: isCompact ? 18 : 22,
                fontWeight: FontWeight.bold,
                color: Colors.blue[800],
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: isCompact ? 4 : 8),

            if (!isCompact) ..._buildDetailedInfo(user),
            if (isCompact) ..._buildCompactInfo(user),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildDetailedInfo(User user) {
    return [
      _buildInfoItem('ID Usuario', user.id ?? 'N/A'),
      _buildInfoItem('Fecha de Nacimiento', _formatDate(user.birthDate)),
      _buildInfoItem('Edad', '${_calculateAge(user.birthDate)} años'),
      _buildInfoItem('Total Direcciones', '${user.addressCount}'),

      SizedBox(height: 20),
      Divider(),
      SizedBox(height: 16),

      // Estadísticas
      Text(
        'Estadísticas',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.blue[700],
        ),
      ),
      SizedBox(height: 12),
      _buildStatItem(
          'Direcciones únicas', '${_getUniqueCities(user).length} ciudades'),
      _buildStatItem('País principal', _getMainCountry(user)),
    ];
  }

  List<Widget> _buildCompactInfo(User user) {
    return [
      Text(
        '${user.addressCount} direcciones • ${_calculateAge(user.birthDate)} años',
        style: TextStyle(
          color: Colors.grey[600],
        ),
      ),
    ];
  }

  Widget _buildInfoItem(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              '$label:',
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.grey[700],
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.w400,
                color: Colors.grey[800],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: Colors.blue[400],
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(color: Colors.grey[700]),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.blue[700],
            ),
          ),
        ],
      ),
    );
  }

  String _getInitials(User user) {
    return '${user.name?.substring(0, 1) ?? ''}${user.lastname?.substring(0, 1) ?? ''}';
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

  List<String> _getUniqueCities(User user) {
    if (user.addresses == null) return [];
    return user.addresses!
        .map((addr) => addr.city ?? '')
        .where((city) => city.isNotEmpty)
        .toSet()
        .toList();
  }

  String _getMainCountry(User user) {
    if (user.addresses == null || user.addresses!.isEmpty) return 'N/A';
    final countries = user.addresses!
        .map((addr) => addr.country ?? '')
        .where((country) => country.isNotEmpty);
    return countries.isNotEmpty ? countries.first : 'N/A';
  }
}

class AddressListCard extends StatelessWidget {
  final User user;
  final VoidCallback onAddAddress;
  final Function(Address) onEditAddress;
  final Function(Address) onDeleteAddress;
  final bool showAddButton;

  const AddressListCard({
    super.key,
    required this.user,
    required this.onAddAddress,
    required this.onEditAddress,
    required this.onDeleteAddress,
    this.showAddButton = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header de direcciones
          Padding(
            padding: EdgeInsets.all(24),
            child: Row(
              children: [
                Icon(Icons.location_on, color: Colors.blue[700], size: 24),
                SizedBox(width: 12),
                Text(
                  'Direcciones (${user.addressCount})',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[800],
                  ),
                ),
                Spacer(),
                if (showAddButton) _buildAddAddressButton(),
              ],
            ),
          ),

          // Lista de direcciones
          Expanded(
            child: user.addresses?.isEmpty ?? true
                ? _buildEmptyAddresses()
                : ListView.separated(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    itemCount: user.addresses!.length,
                    separatorBuilder: (context, index) => Divider(height: 1),
                    itemBuilder: (context, index) {
                      return _buildAddressItem(user.addresses![index], index);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddressItem(Address address, int index) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.blue[100],
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '${index + 1}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.blue[700],
              ),
            ),
          ),
        ),
        title: Text(
          '${address.city}, ${address.state}',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.blue[800],
          ),
        ),
        subtitle: Text(
          address.country ?? 'País no especificado',
          style: TextStyle(color: Colors.grey[600]),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(Icons.edit, color: Colors.blue[600], size: 20),
              onPressed: () => onEditAddress(address),
            ),
            IconButton(
              icon: Icon(Icons.delete, color: Colors.red[400], size: 20),
              onPressed: () => onDeleteAddress(address),
            ),
          ],
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }

  Widget _buildAddAddressButton() {
    return ElevatedButton.icon(
      onPressed: onAddAddress,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue[600],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
      icon: Icon(Icons.add, size: 20, color: Colors.white),
      label: Text(
        'Agregar Dirección',
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _buildEmptyAddresses() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.location_off, size: 64, color: Colors.grey[400]),
          SizedBox(height: 16),
          Text(
            'No hay direcciones',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Agrega la primera dirección para este usuario',
            style: TextStyle(color: Colors.grey[500]),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: onAddAddress,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue[600],
            ),
            child: Text('Agregar Dirección'),
          ),
        ],
      ),
    );
  }
}

class DetailActionButtons extends StatelessWidget {
  final VoidCallback onEditUser;
  final VoidCallback onContactUser;
  final VoidCallback onDeleteUser;
  final bool isCompact;

  const DetailActionButtons({
    super.key,
    required this.onEditUser,
    required this.onContactUser,
    required this.onDeleteUser,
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
              color: Colors.orange[600]!,
              onPressed: onEditUser,
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: _buildActionButton(
              icon: Icons.email,
              label: 'Contactar',
              color: Colors.green[600]!,
              onPressed: onContactUser,
            ),
          ),
        ],
      );
    }

    return Row(
      children: [
        _buildActionButton(
          icon: Icons.edit,
          label: 'Editar',
          color: Colors.orange[600]!,
          onPressed: onEditUser,
        ),
        SizedBox(width: 12),
        _buildActionButton(
          icon: Icons.email,
          label: 'Contactar',
          color: Colors.green[600]!,
          onPressed: onContactUser,
        ),
        SizedBox(width: 12),
        _buildActionButton(
          icon: Icons.delete,
          label: 'Eliminar',
          color: Colors.red[600]!,
          onPressed: onDeleteUser,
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
        borderRadius: BorderRadius.circular(8),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: onPressed,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: color, size: 20),
                SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w500,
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
