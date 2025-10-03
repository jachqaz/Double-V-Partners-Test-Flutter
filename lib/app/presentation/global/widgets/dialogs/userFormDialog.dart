// lib/app/presentation/modules/detail/views/widgets/user_form_dialog.dart
import 'package:double_v_partners/app/domain/models/user/user.dart';
import 'package:flutter/material.dart';

class UserFormDialog extends StatefulWidget {
  final User user;
  final Function(User) onSave;

  const UserFormDialog({
    super.key,
    required this.user,
    required this.onSave,
  });

  @override
  State<UserFormDialog> createState() => _UserFormDialogState();
}

class _UserFormDialogState extends State<UserFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _lastnameController = TextEditingController();
  final _birthDateController = TextEditingController();
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.user.name ?? '';
    _lastnameController.text = widget.user.lastname ?? '';
    _birthDateController.text = _formatDate(widget.user.birthDate);
    _selectedDate = widget.user.birthDate;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        'Editar Usuario',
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
                controller: _nameController,
                label: 'Nombre',
                icon: Icons.person,
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Ingresa el nombre' : null,
              ),
              const SizedBox(height: 16),
              _buildTextField(
                controller: _lastnameController,
                label: 'Apellido',
                icon: Icons.person_outline,
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Ingresa el apellido' : null,
              ),
              const SizedBox(height: 16),
              _buildDateField(),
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
          onPressed: _saveUser,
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

  Widget _buildDateField() {
    return TextFormField(
      controller: _birthDateController,
      readOnly: true,
      decoration: InputDecoration(
        labelText: 'Fecha de Nacimiento',
        prefixIcon: Icon(Icons.calendar_today, color: Colors.blue[600]),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.grey[50],
        suffixIcon: IconButton(
          icon: Icon(Icons.date_range, color: Colors.blue[600]),
          onPressed: _selectDate,
        ),
      ),
      validator: (value) =>
          value?.isEmpty ?? true ? 'Selecciona la fecha' : null,
    );
  }

  void _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _birthDateController.text = _formatDate(picked);
      });
    }
  }

  void _saveUser() {
    if (_formKey.currentState!.validate()) {
      final updatedUser = widget.user.copyWith(
        name: _nameController.text,
        lastname: _lastnameController.text,
        birthDate: _selectedDate,
      );
      widget.onSave(updatedUser);
    }
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '';
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _lastnameController.dispose();
    _birthDateController.dispose();
    super.dispose();
  }
}
