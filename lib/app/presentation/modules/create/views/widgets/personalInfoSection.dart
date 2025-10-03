import 'package:double_v_partners/app/domain/models/address/address.dart';
import 'package:flutter/material.dart';

class PersonalInfoSection extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController lastnameController;
  final TextEditingController birthDateController;
  final Function() onSelectDate;

  const PersonalInfoSection({
    super.key,
    required this.nameController,
    required this.lastnameController,
    required this.birthDateController,
    required this.onSelectDate,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.blue[50]!, Colors.white],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionHeader(Icons.person, 'Información Personal'),
              SizedBox(height: 20),
              _buildTextField(
                controller: nameController,
                label: 'Nombre',
                icon: Icons.person_outline,
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Ingresa el nombre' : null,
              ),
              SizedBox(height: 16),
              _buildTextField(
                controller: lastnameController,
                label: 'Apellido',
                icon: Icons.person_outline,
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Ingresa el apellido' : null,
              ),
              SizedBox(height: 16),
              _buildDateField(birthDateController, onSelectDate),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: Colors.blue[700], size: 24),
        SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.blue[800],
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.blue[600]),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.white,
      ),
      validator: validator,
    );
  }

  Widget _buildDateField(
      TextEditingController controller, Function() onSelectDate) {
    return TextFormField(
      controller: controller,
      readOnly: true,
      decoration: InputDecoration(
        labelText: 'Fecha de Nacimiento',
        prefixIcon: Icon(Icons.calendar_today, color: Colors.blue[600]),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.white,
        suffixIcon: IconButton(
          icon: Icon(Icons.date_range, color: Colors.blue[600]),
          onPressed: onSelectDate,
        ),
      ),
      validator: (value) =>
          value?.isEmpty ?? true ? 'Selecciona la fecha' : null,
    );
  }
}

class AddressesSection extends StatelessWidget {
  final List<Address> addresses;
  final Function() onAddAddress;
  final Function(Address, int) onEditAddress;
  final Function(int) onDeleteAddress;

  const AddressesSection({
    super.key,
    required this.addresses,
    required this.onAddAddress,
    required this.onEditAddress,
    required this.onDeleteAddress,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.green[50]!, Colors.white],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionHeader(),
              SizedBox(height: 20),
              if (addresses.isEmpty) _buildEmptyAddresses(),
              if (addresses.isNotEmpty) _buildAddressesList(),
              SizedBox(height: 20),
              _buildAddAddressButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader() {
    return Row(
      children: [
        Icon(Icons.location_on, color: Colors.green[700], size: 24),
        SizedBox(width: 8),
        Text(
          'Direcciones',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.green[800],
          ),
        ),
        Spacer(),
        Text(
          '${addresses.length}',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.green[700],
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyAddresses() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        children: [
          Icon(Icons.location_off, size: 48, color: Colors.grey[400]),
          SizedBox(height: 12),
          Text(
            'No hay direcciones agregadas',
            style:
                TextStyle(color: Colors.grey[600], fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildAddressesList() {
    return Center();
    // return Column(
    //   children: addresses.asMap().entries.map((entry) {
    //     final index = entry.key;
    //     final address = entry.value;
    //     return Padding(
    //       padding: EdgeInsets.only(bottom: 12),
    //       child: CreateAddressCard(
    //         address: address,
    //         index: index,
    //         onEdit: () => onEditAddress(address, index),
    //         onDelete: () => onDeleteAddress(index),
    //       ),
    //     );
    //   }).toList(),
    // );
  }

  Widget _buildAddAddressButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onAddAddress,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green[600],
          padding: EdgeInsets.symmetric(vertical: 16),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        icon: Icon(Icons.add_location_alt, color: Colors.white),
        label: Text('Agregar Dirección', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}

class CreateButton extends StatelessWidget {
  final bool isFormValid;
  final Function() onCreate;

  const CreateButton({
    super.key,
    required this.isFormValid,
    required this.onCreate,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isFormValid ? onCreate : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: isFormValid ? Colors.blue[600] : Colors.grey[400],
          padding: EdgeInsets.symmetric(vertical: 18),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Text('Crear Usuario',
            style: TextStyle(fontSize: 18, color: Colors.white)),
      ),
    );
  }
}
