// lib/app/presentation/modules/create/views/widgets/address_form_dialog.dart
import 'package:double_v_partners/app/domain/models/address/address.dart';
import 'package:flutter/material.dart';

class AddressFormDialog extends StatefulWidget {
  final Address? initialAddress;
  final Function(Address) onSave;

  const AddressFormDialog({
    super.key,
    this.initialAddress,
    required this.onSave,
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
              const SizedBox(height: 16),
              _buildTextField(
                controller: _stateController,
                label: 'Estado/Provincia',
                icon: Icons.map,
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Ingresa el estado' : null,
              ),
              const SizedBox(height: 16),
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
          child: const Text('Cancelar', style: TextStyle(color: Colors.grey)),
        ),
        ElevatedButton(
          onPressed: _saveAddress,
          style: ElevatedButton.styleFrom(backgroundColor: Colors.blue[600]),
          child: const Text('Guardar'),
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