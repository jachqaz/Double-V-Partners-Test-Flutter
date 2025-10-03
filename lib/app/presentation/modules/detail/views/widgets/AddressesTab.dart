// lib/app/presentation/modules/detail/views/widgets/addresses_tab.dart
import 'package:double_v_partners/app/domain/models/address/address.dart';
import 'package:double_v_partners/app/domain/models/user/user.dart';
import 'package:flutter/material.dart';

class AddressesTab extends StatelessWidget {
  final User user;
  final VoidCallback onAddAddress;
  final Function(Address, int) onEditAddress;
  final Function(int) onDeleteAddress;
  final bool showAddButton;

  const AddressesTab({
    super.key,
    required this.user,
    required this.onAddAddress,
    required this.onEditAddress,
    required this.onDeleteAddress,
    this.showAddButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final addresses = user.addresses ?? [];

    return Column(
      children: [
        if (showAddButton) _buildHeader(),
        if (showAddButton) const SizedBox(height: 16),
        Expanded(
          child: addresses.isEmpty
              ? _buildEmptyAddresses()
              : _buildAddressesList(addresses),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(Icons.location_on, color: Colors.blue[700], size: 24),
          const SizedBox(width: 12),
          Text(
            'Direcciones (${user.addressCount})',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blue[800],
            ),
          ),
          const Spacer(),
          ElevatedButton.icon(
            onPressed: onAddAddress,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue[600],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            ),
            icon: const Icon(Icons.add, size: 18, color: Colors.white),
            label: const Text(
              'Agregar',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyAddresses() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.location_off, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'No hay direcciones',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Agrega la primera dirección para este usuario',
              style: TextStyle(color: Colors.grey[500]),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: onAddAddress,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[600],
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              child: const Text('Agregar Dirección'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddressesList(List<Address> addresses) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: addresses.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _buildAddressCard(addresses[index], index),
        );
      },
    );
  }

  Widget _buildAddressCard(Address address, int index) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.green[50]!, Colors.white],
          ),
        ),
        child: ListTile(
          leading: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.green[100],
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '${index + 1}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green[700],
                ),
              ),
            ),
          ),
          title: Text(
            address.city ?? 'Ciudad no especificada',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.green[800],
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${address.state ?? 'Estado no especificado'}'),
              Text('${address.country ?? 'País no especificado'}'),
            ],
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: Icon(Icons.edit, color: Colors.blue[600], size: 20),
                onPressed: () => onEditAddress(address, index),
              ),
              IconButton(
                icon: Icon(Icons.delete, color: Colors.red[400], size: 20),
                onPressed: () => onDeleteAddress(index),
              ),
            ],
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),
    );
  }
}
