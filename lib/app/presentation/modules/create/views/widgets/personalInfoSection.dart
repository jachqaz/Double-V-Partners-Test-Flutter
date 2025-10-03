// lib/app/presentation/modules/create/views/widgets/personal_info_section.dart
import 'package:flutter/material.dart';

class PersonalInfoSection extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController lastnameController;
  final TextEditingController birthDateController;
  final Function() onSelectDate;
  final Function() onValidateForm;

  const PersonalInfoSection({
    super.key,
    required this.nameController,
    required this.lastnameController,
    required this.birthDateController,
    required this.onSelectDate,
    required this.onValidateForm,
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
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionHeader(Icons.person, 'Información Personal'),
              const SizedBox(height: 20),
              _buildTextField(
                controller: nameController,
                label: 'Nombre',
                icon: Icons.person_outline,
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Ingresa el nombre' : null,
                onChanged: onValidateForm,
              ),
              const SizedBox(height: 16),
              _buildTextField(
                controller: lastnameController,
                label: 'Apellido',
                icon: Icons.person_outline,
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Ingresa el apellido' : null,
                onChanged: onValidateForm,
              ),
              const SizedBox(height: 16),
              _buildDateField(),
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
        const SizedBox(width: 8),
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
    required Function() onChanged,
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
      onChanged: (value) => onChanged(),
    );
  }

  Widget _buildDateField() {
    return TextFormField(
      controller: birthDateController,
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
      onTap: onSelectDate,
    );
  }
}