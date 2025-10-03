import 'package:double_v_partners/app/domain/models/address/address.dart';
import 'package:flutter/material.dart';

class AddressFormDialog extends StatefulWidget {
  final Address? initialAddress;
  final Function(Address) onSave;
  final int? index;

  const AddressFormDialog({
    super.key,
    this.initialAddress,
    required this.onSave,
    this.index,
  });

  @override
  State<AddressFormDialog> createState() => _AddressFormDialogState();
}

class _AddressFormDialogState extends State<AddressFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _countryController = TextEditingController();
  final _stateController = TextEditingController();
  final _cityController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.initialAddress != null) {
      _countryController.text = widget.initialAddress!.country ?? '';
      _stateController.text = widget.initialAddress!.state ?? '';
      _cityController.text = widget.initialAddress!.city ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.initialAddress == null
            ? 'Agregar Dirección'
            : 'Editar Dirección',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.blue[800],
        ),
      ),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildTextField(
                controller: _countryController,
                label: 'País',
                icon: Icons.flag,
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Ingresa el país' : null,
              ),
              SizedBox(height: 16),
              _buildTextField(
                controller: _stateController,
                label: 'Estado/Provincia',
                icon: Icons.map,
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Ingresa el estado' : null,
              ),
              SizedBox(height: 16),
              _buildTextField(
                controller: _cityController,
                label: 'Ciudad',
                icon: Icons.location_city,
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Ingresa la ciudad' : null,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('Cancelar', style: TextStyle(color: Colors.grey[600])),
        ),
        ElevatedButton(
          onPressed: _saveAddress,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue[600],
          ),
          child: Text('Guardar'),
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
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[400]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.blue[600]!, width: 2),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      validator: validator,
    );
  }

  void _saveAddress() {
    if (_formKey.currentState!.validate()) {
      final address = Address(
        id: widget.initialAddress?.id ??
            DateTime.now().millisecondsSinceEpoch.toString(),
        country: _countryController.text,
        state: _stateController.text,
        city: _cityController.text,
      );
      widget.onSave(address);
      Navigator.of(context).pop();
    }
  }

  @override
  void dispose() {
    _countryController.dispose();
    _stateController.dispose();
    _cityController.dispose();
    super.dispose();
  }
}

class CreateAddressCard extends StatelessWidget {
  final Address address;
  final int index;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const CreateAddressCard({
    super.key,
    required this.address,
    required this.index,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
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
              Text('${address.state}'),
              Text('${address.country}'),
            ],
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: Icon(Icons.edit, color: Colors.blue[600], size: 20),
                onPressed: onEdit,
              ),
              IconButton(
                icon: Icon(Icons.delete, color: Colors.red[400], size: 20),
                onPressed: onDelete,
              ),
            ],
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),
    );
  }
}
